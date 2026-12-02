/// 以账本和证券主账户为边界管理老虎账户，只在前台解锁期间自动更新。
library;

import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../logging/app_logger.dart';
import '../platform_bridge.dart';
import '../../local_storage/local_storage.dart';
import 'tiger_account.dart';
import 'tiger_client.dart';

/// 一个本机绑定；多个币种子账户共享同一授权、调度及最近成功快照。
class TigerBinding {
  /// [account]、[grant] 和 [snapshot] 对应同一资金账号，[automatic] 是该主体独立的刷新开关。
  const TigerBinding(
    this.account,
    this.grant,
    this.snapshot, {
    this.automatic = false,
  });
  final TigerAccount account;
  final TigerGrant? grant;
  final TigerSnapshot snapshot;
  final bool automatic;

  /// 将已保存的授权和快照一起恢复，过期绑定仍可离线查看。
  factory TigerBinding.fromJson(TigerJson m) => TigerBinding(
    TigerAccount.fromJson(m['account'] as TigerJson),
    m['grant'] == null ? null : TigerGrant.fromJson(m['grant'] as TigerJson),
    TigerSnapshot.fromJson(m['snapshot'] as TigerJson),
    automatic: m['automatic'] == true,
  );

  /// 生成单次原子提交的密库记录；此对象不属于账本导出模型。
  TigerJson toJson() => {
    'account': account.toJson(),
    'grant': grant?.toJson(),
    'snapshot': snapshot.toJson(),
    'automatic': automatic,
  };
}

/// 网络、时间及设备密库可注入；生产通过原生 AES-GCM 保存，构造不联网。
class TigerBrokerSync extends ChangeNotifier {
  /// [read]、[write] 和 [wipe] 提供设备密库读写及清理。[devicePreferences] 只保存清理标记，
  /// [clock] 用于判定刷新到期时刻，[client] 负责官方只读请求，[logger] 记录脱敏错误。
  TigerBrokerSync({
    TigerClient? client,
    this.read = AppSecurityBridge.readTigerVault,
    this.write = AppSecurityBridge.writeTigerVault,
    this.wipe,
    this.devicePreferences,
    this.clock = DateTime.now,
    this.logger,
  }) : client = client ?? TigerClient();
  final TigerClient client;
  final Future<String?> Function() read;
  final Future<void> Function(String) write;
  final Future<void> Function()? wipe;
  final LocalKeyValueStore? devicePreferences;
  static const _pendingClearKey = 'verifin.tiger.clear_pending.v1';
  final DateTime Function() clock;
  final AppLogger? logger;
  static const interval = Duration(minutes: 5);
  Map<String, TigerBinding> _bindings = {};
  Set<String> _valid = {}, _active = {};
  final _busy = <String>{},
      _errors = <String, TigerFailure>{},
      _attempts = <String, DateTime>{};
  Future<void> _queue = Future.value();
  Timer? _timer;
  bool _disposed = false, storageFailed = false;
  int _epoch = 0;
  int _resetGeneration = 0;

  /// 初始化或恢复后增加，原页面的待授权结果即使碰到同名同 ID 的账户也不能再绑定。
  int get resetGeneration => _resetGeneration;

  /// 合成无歧义的设备键；同一主账户编号在不同账本中也严格隔离。
  static String owner(String book, String parent) => jsonEncode([book, parent]);

  /// 仅返回仍存在的证券主账户连接，删除的主体立即不可读。
  TigerBinding? binding(String key) =>
      _valid.contains(key) ? _bindings[key] : null;

  /// 指示当前主账户是否正在查询，手动与自动共用同一个占用状态。
  bool busy(String key) => _busy.contains(key);

  /// 读取最近一次查询的可恢复错误，密库故障优先显示。
  TigerFailure? error(String key) =>
      storageFailed ? TigerFailure.storage : _errors[key];

  /// 查找同一账本已绑定的券商账号，避免重复开户或把相同金额计入两次。
  String? boundOwner(String book, String remote) => _bindings.entries
      .where(
        (e) =>
            _valid.contains(e.key) &&
            (jsonDecode(e.key) as List).first == book &&
            e.value.account.id == remote,
      )
      .firstOrNull
      ?.key;

  /// 启动时仅恢复有效主体的设备缓存；密库损坏时保留原文件，用户仍可使用普通账本。
  Future<void> restore(Set<String> owners) async {
    _valid = owners;
    try {
      if (devicePreferences?.read(_pendingClearKey) == '1') await _erase();
      final raw = await read();
      if (raw != null) {
        final map = jsonDecode(raw) as TigerJson;
        _bindings = {
          for (final entry in map.entries)
            if (owners.contains(entry.key))
              entry.key: TigerBinding.fromJson(entry.value as TigerJson),
        };
        if (map.length != _bindings.length) {
          await write(
            jsonEncode(_bindings.map((k, v) => MapEntry(k, v.toJson()))),
          );
        }
      } else {
        _bindings = {};
      }
      storageFailed = false;
    } catch (_) {
      storageFailed = true;
      logger?.warning('读取老虎账户密库失败', source: 'tiger-account');
    }
    _publish();
  }

  /// 所有修改排队重新读取最新内存，防止同一密库内不同账户互相覆盖。
  Future<void> _change(void Function(Map<String, TigerBinding>) edit) {
    final generation = _resetGeneration;
    final task = _queue.then((_) async {
      if (generation != _resetGeneration) throw TigerFailure.changed;
      if (_disposed || storageFailed) throw TigerFailure.storage;
      final next = Map.of(_bindings);
      edit(next);
      try {
        await write(jsonEncode(next.map((k, v) => MapEntry(k, v.toJson()))));
      } catch (_) {
        throw TigerFailure.storage;
      }
      if (generation != _resetGeneration) throw TigerFailure.changed;
      _bindings = next;
      _publish();
    });
    _queue = task.then<void>(
      (_) {},
      onError: (Object _) {},
    ); // 原操作将错误交给调用者，后续写入仍可继续。
    return task;
  }

  /// SQLite 权威账户有变化时清理最后一个子账户已删除的绑定，回包须重新核对所有者。
  void updateOwners(Set<String> owners) {
    if (setEquals(_valid, owners)) return;
    _valid = owners;
    final removed = _bindings.keys
        .where((key) => !owners.contains(key))
        .toSet();
    if (removed.isNotEmpty) {
      _epoch++;
      unawaited(
        _change((m) => m.removeWhere((k, _) => removed.contains(k))).catchError(
          (Object e) {
            logger?.warning('清理已删除账户的券商连接失败', source: 'tiger-account');
          },
        ),
      );
    }
  }

  /// 初始化或真正恢复备份时立即撤销旧账目的设备关联，即使导入的是相同 ID。
  void clear() {
    _epoch++;
    _resetGeneration++;
    devicePreferences?.write(_pendingClearKey, '1');
    _active = {};
    _bindings = {};
    _attempts.clear();
    _errors.clear();
    _timer?.cancel();
    // 与写入使用同一队列。即使旧密钥无法读取，也可直接删除原生文件和密钥。
    _queue = _queue
        .then((_) => _erase())
        .then<void>(
          (_) {
            storageFailed = false;
            _publish();
          },
          onError: (Object e) {
            storageFailed = true;
            logger?.warning('清理老虎账户密库失败', source: 'tiger-account');
            _publish();
          },
        );
  }

  /// 删除设备端密库；处理完才清理跨进程重试标记，避免重启时重新关联旧资金账号。
  Future<void> _erase() async {
    if (wipe case final erase?) {
      await erase();
    } else {
      await write('{}');
    }
    await devicePreferences?.deleteAndFlush(_pendingClearKey);
  }

  /// 新授权在成功抓取后由页面显式绑定；[book] 和 [key] 必须仍对应原账本主体。
  Future<void> bind(
    String book,
    String key,
    TigerAccount account,
    TigerGrant grant,
    TigerSnapshot snapshot,
  ) => _change((map) {
    if (!_valid.contains(key) || (jsonDecode(key) as List).first != book) {
      throw TigerFailure.changed;
    }
    final prior = map[key], other = boundOwner(book, account.id);
    if ((other != null && other != key) ||
        (prior != null && prior.account.id != account.id)) {
      throw TigerFailure.duplicate;
    }
    map[key] = TigerBinding(
      account,
      grant,
      snapshot,
      automatic: prior?.automatic ?? false,
    );
    _errors.remove(key);
  });

  /// 保存当前主账户的自动开关，断开连接或授权过期期间不会发起自动请求。
  Future<void> automatic(String key, bool enabled) => _change((m) {
    final b = m[key];
    if (b == null || !_valid.contains(key)) throw TigerFailure.changed;
    m[key] = TigerBinding(b.account, b.grant, b.snapshot, automatic: enabled);
  });

  /// 主动断开后同时清除本机授权、持仓缓存及最近错误，不修改 SQLite 账目。
  Future<void> disconnect(String key) => _change((m) {
    _epoch++;
    m.remove(key);
    _errors.remove(key);
    _attempts.remove(key);
  });

  /// 由根页面传入当前前台且已解锁账本内的主体；切换、锁屏和后台使在途快照失效。
  void foreground(Set<String> owners) {
    if (setEquals(_active, owners)) return;
    _epoch++;
    _active = Set.of(owners);
    _schedule();
  }

  /// 通知账户页后重新计算下一次刷新到期时间，不在初始化或回到后台时启动定时器。
  void _publish() {
    if (!_disposed) {
      notifyListeners();
      _schedule();
    }
  }

  /// 选择最早到期的已绑定账户。成功和失败均有间隔，手动刷新可以立即重试。
  void _schedule() {
    _timer?.cancel();
    if (_disposed || storageFailed) return;
    DateTime? next;
    for (final key in _active) {
      final b = binding(key);
      if (b == null || !b.automatic || b.grant == null || busy(key)) continue;
      final due = (_attempts[key] ?? b.snapshot.at).add(interval);
      if (next == null || due.isBefore(next)) next = due;
    }
    if (next == null) return;
    final wait = next.difference(clock());
    _timer = Timer(wait.isNegative ? Duration.zero : wait, () {
      for (final key in _active) {
        final b = binding(key);
        if (b != null &&
            b.automatic &&
            b.grant != null &&
            !busy(key) &&
            !(_attempts[key] ?? b.snapshot.at).add(interval).isAfter(clock())) {
          unawaited(refresh(key, automatic: true));
        }
      }
    });
  }

  /// 刷新 [key] 的全部只读数据；续期轮换先持久化，断网或授权失败保留最近成功快照。
  Future<void> refresh(String key, {bool automatic = false}) async {
    final initial = binding(key), epoch = _epoch;
    if (storageFailed ||
        initial == null ||
        initial.grant == null ||
        !_active.contains(key) ||
        !_busy.add(key)) {
      return;
    }
    _attempts[key] = clock();
    _errors.remove(key);
    _publish();
    var grant = initial.grant!;
    // 网络回包时核对此轮会话、账本和授权，后台或换账本前发起的结果不能覆盖快照。
    bool current() =>
        !_disposed &&
        _epoch == epoch &&
        _active.contains(key) &&
        binding(key)?.account.id == initial.account.id &&
        (!automatic || (binding(key)?.automatic ?? false));
    // 券商可能轮换刷新令牌。先把新令牌与原快照一起落盘，再用它获取新数据。
    Future<void> rotate() async {
      final fresh = await client.renew(grant);
      await _change((map) {
        final b = map[key];
        if (b == null || !identical(b.grant, grant) || !_valid.contains(key)) {
          throw TigerFailure.changed;
        }
        map[key] = TigerBinding(
          b.account,
          fresh,
          b.snapshot,
          automatic: b.automatic,
        );
      });
      grant = fresh;
    }

    try {
      if (!grant.until.isAfter(clock().add(const Duration(seconds: 45)))) {
        await rotate();
      }
      if (!current()) return;
      TigerSnapshot result;
      try {
        result = await client.snapshot(grant, initial.account);
      } on TigerFailure catch (e) {
        if (e != TigerFailure.expired || !current()) rethrow;
        await rotate();
        if (!current()) return;
        result = await client.snapshot(grant, initial.account);
      }
      await _change((map) {
        final b = map[key];
        if (!current() || b == null || !identical(b.grant, grant)) {
          throw TigerFailure.changed;
        }
        map[key] = TigerBinding(
          b.account,
          grant,
          result,
          automatic: b.automatic,
        );
      });
    } catch (e) {
      if (current()) {
        final failure = e is TigerFailure ? e : TigerFailure.data;
        _errors[key] = failure;
        logger?.warning(
          '老虎账户只读刷新失败，类别：${failure.name}',
          source: 'tiger-account',
        );
        if (failure == TigerFailure.expired || failure == TigerFailure.scope) {
          try {
            await _change((map) {
              final b = map[key];
              if (b != null && identical(b.grant, grant)) {
                map[key] = TigerBinding(
                  b.account,
                  null,
                  b.snapshot,
                  automatic: b.automatic,
                );
              }
            });
          } catch (_) {
            _errors[key] = TigerFailure.storage;
          }
        }
      }
    } finally {
      _busy.remove(key);
      _publish();
    }
  }

  /// 停止计时并使未完成的网络结果失效，保留已经加密保存的离线快照。
  @override
  void dispose() {
    _disposed = true;
    _epoch++;
    _timer?.cancel();
    super.dispose();
  }
}
