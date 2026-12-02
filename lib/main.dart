import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'app/app_theme.dart';
import 'app/backup/backup_coordinator.dart';
import 'app/feedback.dart';
import 'app/home_widget_service.dart';
import 'app/investments/production_market_quotes.dart';
import 'app/investments/tiger_sync.dart';
import 'app/l10n_outside_context.dart';
import 'app/logging/app_logger.dart';
import 'app/models.dart';
import 'app/platform_bridge.dart';
import 'app/reminder/notification_scheduler.dart';
import 'app/reminder/account_entry_reminder.dart';
import 'app/reminder/workday_calendar_sync.dart';
import 'app/reminder/reminder_settings.dart';
import 'app/veri_fin_controller.dart';
import 'app/veri_fin_scope.dart';
import 'data/app_database.dart';
import 'data/ledger_repository.dart';
import 'l10n/app_localizations.dart';
import 'local_storage/local_storage.dart';
import 'pages/app_lock_gate.dart';
import 'pages/market_quote_session_gate.dart';
import 'pages/privacy_consent_gate.dart';
import 'pages/onboarding_page.dart';
import 'pages/shell.dart';

/// 初始化正式 Android 页面入口，无参数；返回初始化调度完成的 Future。
///
/// 先载入设备偏好、日志及 SQLite，再创建统一控制器并注入当前构建允许的行情来源。
/// 行情装配不发请求；用户开启联网和自动刷新后，由已解锁前台会话检查到期账户。未捕获错误继续交给
/// 根级日志处理，初始化失败保留原数据库，不通过清数据掩盖问题。
Future<void> main() async {
  // 应用运行的顶层 zone，故意不 await（fire-and-forget）；未捕获错误交给下方 onError。
  unawaited(
    runZonedGuarded(
      () async {
        WidgetsFlutterBinding.ensureInitialized();
        final store = await LocalKeyValueStore.create();
        final logger = AppLogger(store);
        // 未捕获的框架错误与异步错误都记入软件日志，便于用户反馈时提供诊断线索。
        final previousOnError = FlutterError.onError;
        FlutterError.onError = (details) {
          logger.error(
            details.exceptionAsString(),
            source: 'flutter',
            error: details.exception,
          );
          previousOnError?.call(details);
        };
        final VeriFinController controller;
        try {
          final database = await AppDatabase.open();
          controller = await VeriFinController.create(
            store,
            repository: SqliteLedgerRepository(database),
            logger: logger,
            // 固定接入已支持的公开来源；构造不联网，仍须在参考行情页主动开启。
            marketQuoteClient: buildProductionMarketQuoteClient(),
            tigerBroker: TigerBrokerSync(
              logger: logger,
              devicePreferences: store,
              wipe: AppSecurityBridge.clearTigerVault,
            ),
            // 语言偏好为「跟随系统」时，首启动播种的默认数据（账本/分类/简介）按系统语言选文案。
            systemIsEnglish:
                PlatformDispatcher.instance.locale.languageCode.toLowerCase() !=
                'zh',
          );
        } catch (error) {
          // 数据库损坏或版本降级（用户安装了更旧 APK）时打开会抛异常。不做破坏性
          // 处理（绝不删库），而是展示可诊断的错误页，明确告知用户数据很可能仍在、
          // 不要清除应用数据，避免「白屏 → 误以为数据丢了 → 清数据 → 真丢」。
          logger.error(
            'Database open failed: $error',
            source: 'startup',
            error: error,
          );
          runApp(DatabaseErrorApp(detail: '$error'));
          return;
        }
        // 打开应用时补记到期的周期交易。
        await controller.applyDueRecurring(DateTime.now());
        runApp(VeriFinApp(controller: controller));
      },
      (error, stack) {
        // runZonedGuarded 兜底：此时 logger 可能尚未创建（极早期崩溃），仅调试打印。
        debugPrint('Uncaught zone error: $error');
      },
    ),
  );
}

/// 数据库无法打开时的兜底错误页。用最小依赖自绘（不依赖 controller），
/// 语言跟随系统。核心目的：把「白屏」换成明确「数据很可能还在、别清数据」的提示。
class DatabaseErrorApp extends StatelessWidget {
  const DatabaseErrorApp({super.key, required this.detail});

  final String detail;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: buildVeriFinTheme(Brightness.light),
      darkTheme: buildVeriFinTheme(Brightness.dark),
      home: Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context);
          final scheme = Theme.of(context).colorScheme;
          return Scaffold(
            body: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Icon(
                        Icons.storage_rounded,
                        size: 56,
                        color: scheme.error,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        l10n.dbErrorTitle,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.dbErrorBody,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.dbErrorHint,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          l10n.dbErrorDetail,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: SelectableText(
                          detail,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class VeriFinApp extends StatefulWidget {
  const VeriFinApp({super.key, required this.controller});

  /// 预先构建好的控制器（账目类数据已从 SQLite 载入，含软件日志入口）。
  final VeriFinController controller;

  @override
  State<VeriFinApp> createState() => _VeriFinAppState();
}

class _VeriFinAppState extends State<VeriFinApp> with WidgetsBindingObserver {
  late final VeriFinController _controller = widget.controller;
  final NotificationScheduler _notifications = NotificationScheduler();
  final VeriFeedbackController _feedbackController = VeriFeedbackController();
  Timer? _widgetRefreshTimer;
  Timer? _billingDateTimer;
  bool _notificationSyncing = false;
  bool _notificationSyncQueued = false;
  // 同一次应用会话内按年份、缺失策略和语言去重，不在每次通知同步时反复弹提示。
  String? _accountCalendarWarningKey;
  String _workdayCalendarSnapshot = '';
  bool _autoCaptureDraining = false;
  bool _autoCaptureDrainQueued = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scheduleBillingDateRefresh();
    unawaited(_controller.syncExchangeRates(force: false));
    // 记账后自动备份挂钩；应用打开时按配置尝试一次自动备份。
    _controller.onEntryAdded = _handleEntryAdded;
    _controller.onWidgetProjectionInvalidated = _scheduleWidgetRefresh;
    // 落库失败时弹出「保存失败」提示，避免用户以为已保存。
    _controller.onPersistError = _handlePersistError;
    // 应用锁开关变化时同步 FLAG_SECURE；开屏按当前状态对齐一次。
    _controller.onAppLockChanged = _handleAppLockChanged;
    AppSecurityBridge.setSecureFlag(_controller.appLockEnabled);
    // 记账提醒：配置变化时重排本地通知，开屏按当前配置对齐一次。
    _controller.onReminderChanged = _handleReminderChanged;
    _controller.accountEntryRemindersListenable.addListener(
      _handleAccountRemindersChanged,
    );
    _workdayCalendarSnapshot = jsonEncode(_controller.workdayCalendar.toJson());
    _controller.workdayCalendarListenable.addListener(
      _handleWorkdayCalendarChanged,
    );
    unawaited(_refreshWorkdayCalendar());
    unawaited(_syncNotifications());
    BackupCoordinator.maybeBackupOnOpen(_controller);
    // 自动采集原生层只保存原文；Flutter 启动/回前台后先同步开关，再把队列写入
    // CaptureEvent 并解析。引擎存活时收到新事件也走同一 drain，避免两套处理路径。
    _controller.onAutoCaptureSettingsChanged =
        _handleAutoCaptureSettingsChanged;
    setAutoCaptureAvailableHandler(_drainAutoCaptureQueue);
    unawaited(
      AppAutoCaptureBridge.syncConfig(
        _controller.autoCaptureSettings,
      ).then<void>((_) {}),
    );
    unawaited(_drainAutoCaptureQueue());
    // 打开应用时刷新桌面小组件「今日支出」。
    pushWidgetData(_controller);
  }

  void _handleEntryAdded() {
    BackupCoordinator.maybeBackupAfterEntry(_controller);
  }

  /// 前台跨过午夜切换账期并同步提醒；跨年时主动说明年度日历缺失。
  /// 每次回前台重新对齐本地日期和时区，后台正式提醒仍由 Android 独立排程。
  void _scheduleBillingDateRefresh() {
    _billingDateTimer?.cancel();
    final now = DateTime.now();
    final midnight = DateTime(now.year, now.month, now.day + 1);
    _billingDateTimer = Timer(midnight.difference(now), () {
      if (!mounted) return;
      _controller.refreshCreditBillingDate();
      unawaited(_refreshWorkdayCalendar());
      unawaited(_syncNotifications());
      _scheduleBillingDateRefresh();
    });
  }

  /// 用户修改开关或清空全部数据时，立即把最新配置同步给 Android；
  /// 这样重置后不会继续在后台采集通知或短信。
  void _handleAutoCaptureSettingsChanged(AutoCaptureSettings settings) {
    unawaited(AppAutoCaptureBridge.syncConfig(settings).then<void>((_) {}));
  }

  void _scheduleWidgetRefresh() {
    _widgetRefreshTimer?.cancel();
    _widgetRefreshTimer = Timer(const Duration(milliseconds: 250), () {
      unawaited(pushWidgetData(_controller));
      // 交易编辑、退款、汇率、账单和信用主体设置都会改变财务提醒投影；复用同一
      // Controller 失效回调并去抖，避免只监听“新增交易”而漏掉其他变化。
      unawaited(_syncNotifications());
    });
  }

  void _handlePersistError(Object _) {
    final l10n = l10nForPreference(_controller.localePreference);
    unawaited(
      _feedbackController.showMessage(
        message: l10n.saveFailed,
        tone: VeriFeedbackTone.error,
        duration: VeriFeedbackDuration.long,
        priority: VeriFeedbackPriority.high,
        dedupeKey: 'persist-error',
      ),
    );
  }

  void _handleAppLockChanged(bool appLockEnabled) {
    AppSecurityBridge.setSecureFlag(appLockEnabled);
  }

  void _handleReminderChanged(ReminderSettings settings) {
    unawaited(_syncNotifications());
  }

  /// 账户提醒独立偏好变化时重排全部账本；不会随当前浏览账本缩小通知范围。
  void _handleAccountRemindersChanged() {
    unawaited(_syncNotifications());
  }

  /// 只在有效离线日期变化时重排提醒；开关、加载进度和检查时间变化不重复操作闹钟。
  void _handleWorkdayCalendarChanged() {
    final snapshot = jsonEncode(_controller.workdayCalendar.toJson());
    if (snapshot == _workdayCalendarSnapshot) return;
    _workdayCalendarSnapshot = snapshot;
    unawaited(_syncNotifications());
  }

  /// 启动、回前台和前台跨日时尝试受每日节流约束的日历检查；关闭开关时不会联网。
  /// 后台没有常驻下载服务，失败保留已有缓存并给前台用户明确反馈。
  Future<void> _refreshWorkdayCalendar() async {
    final result = await _controller.syncWorkdayCalendar();
    if (!mounted) return;
    final l10n = l10nForPreference(_controller.localePreference);
    _warnMissingAccountReminderCalendars(l10n);
    if (result == WorkdayCalendarSyncResult.failed ||
        result == WorkdayCalendarSyncResult.partial) {
      unawaited(
        _feedbackController.showMessage(
          message: result == WorkdayCalendarSyncResult.partial
              ? l10n.workdayCalendarPartial
              : l10n.workdayCalendarFailed,
          tone: VeriFeedbackTone.warning,
          duration: VeriFeedbackDuration.long,
          dedupeKey: 'workday-calendar-auto-check',
        ),
      );
    }
  }

  /// 把每日提醒、账单日期提醒和预算跨档通知同步到系统。
  ///
  /// 调度期间若又发生状态变化，只登记一次补跑；这样不会并发执行多个“先取消、再重建”
  /// 流程而互相删掉排程。预算档位只有在系统通知 API 返回成功后才写入去重状态。
  Future<void> _syncNotifications() async {
    if (_notificationSyncing) {
      _notificationSyncQueued = true;
      return;
    }
    _notificationSyncing = true;
    try {
      do {
        _notificationSyncQueued = false;
        final l10n = l10nForPreference(_controller.localePreference);
        final snapshots = _controller.creditReminderSnapshots();
        await _notifications.apply(
          _controller.reminderSettings,
          l10n: l10n,
          financialReminders: snapshots,
        );
        try {
          await AppAccountReminderBridge.sync(
            _controller.accountEntryReminderNotifications(l10n),
          );
          _warnMissingAccountReminderCalendars(l10n);
        } catch (error) {
          _controller.logger?.error(
            '账户记账提醒排程失败',
            source: 'account-reminder',
            error: error.runtimeType,
          );
          unawaited(
            _feedbackController.showMessage(
              message: l10n.accountEntryReminderScheduleFailed,
              tone: VeriFeedbackTone.error,
              dedupeKey: 'account-reminder-schedule',
            ),
          );
        }
        for (final reminder in _controller.pendingBudgetReminderSnapshots()) {
          final shown = await _notifications.showBudgetAlert(
            reminder,
            l10n: l10n,
          );
          if (shown) {
            await _controller.markBudgetReminderDelivered(reminder);
          }
        }
      } while (_notificationSyncQueued);
    } finally {
      _notificationSyncing = false;
    }
  }

  /// 按当前年度检查所有已启用的工作日提醒；[l10n] 提供暂停/降级的本地化说明。
  /// 启动、回前台和前台跨年都检查；状态变化后重新提示，不把未知日历当作排程成功。
  void _warnMissingAccountReminderCalendars(AppLocalizations l10n) {
    // 先等待本轮前台检查，避免元旦首次打开时刚提示“暂停”又立即下载到可用日历。
    if (_controller.workdayCalendarListenable.value.updating) return;
    final now = DateTime.now();
    final affected = _controller.accountEntryRemindersListenable.value.where(
      (rule) =>
          rule.enabled &&
          rule.hasMissingCalendar(now, calendar: _controller.workdayCalendar),
    );
    final paused = affected.any(
      (rule) =>
          rule.missingCalendarPolicy == MissingWorkdayCalendarPolicy.pause,
    );
    final fallback = affected.any(
      (rule) =>
          rule.missingCalendarPolicy == MissingWorkdayCalendarPolicy.weekdays,
    );
    if (!paused && !fallback) {
      _accountCalendarWarningKey = null;
      return;
    }
    final key = '${now.year}:$paused:$fallback:${_controller.localePreference}';
    if (key == _accountCalendarWarningKey) return;
    _accountCalendarWarningKey = key;
    final messages = {
      if (paused)
        'pause': l10n.accountEntryReminderCalendarMissingPause(now.year),
      if (fallback)
        'weekdays': l10n.accountEntryReminderCalendarMissingWeekdays(now.year),
    };
    for (final entry in messages.entries) {
      unawaited(
        _feedbackController.showMessage(
          message: entry.value,
          tone: VeriFeedbackTone.warning,
          duration: VeriFeedbackDuration.long,
          dedupeKey: 'account-reminder-calendar-${entry.key}',
        ),
      );
    }
  }

  /// 恢复尚未解析的本地事件，再拉取原生持久队列交给 Controller。
  ///
  /// 原文先落 SQLite 后解析；若进程恰好在两步之间退出，冷启动时原生队列可能
  /// 已确认删除，所以每次进入本流程都补跑本地原始事件。补跑只刷新候选，不自动
  /// 入账。并发通知只登记一次下一轮拉取，避免两轮解析覆盖彼此的内存快照。
  /// 原生队列仍须确认 SQLite 已保存后才回执删除，保留现有幂等保障。
  Future<void> _drainAutoCaptureQueue() async {
    if (_autoCaptureDraining) {
      _autoCaptureDrainQueued = true;
      return;
    }
    _autoCaptureDraining = true;
    try {
      do {
        _autoCaptureDrainQueued = false;
        await _controller.processPendingCaptureEvents(
          allowAutomaticActions: false,
        );
        await AppAutoCaptureBridge.drainQueue(
          ingest: (inputs) async {
            await _controller.ingestCaptureInputs(inputs);
          },
          isStored: _controller.captureInputIsStored,
        );
      } while (_autoCaptureDrainQueued);
    } finally {
      _autoCaptureDraining = false;
    }
  }

  Future<void> _postDueRecurringAndRefresh() async {
    await _controller.applyDueRecurring(DateTime.now());
    await BackupCoordinator.maybeBackupOnOpen(_controller);
    await pushWidgetData(_controller);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_refreshWorkdayCalendar());
      unawaited(_controller.syncExchangeRates(force: false));
      _controller.refreshCreditBillingDate();
      _scheduleBillingDateRefresh();
      // 顺序约束：先补记到期的周期交易，再备份 / 推送小组件——顺序颠倒会把
      // 补记前的旧数据备份出去、推到桌面小组件上。
      unawaited(_postDueRecurringAndRefresh());
      // 每次回前台都重排提醒：每日提醒底层是「触发时自排下一天」的精确闹钟链，
      // 一旦某次因 Doze / force-stop / 重启 / 时区变化断掉，就再不会自愈。只在
      // 冷启动重排会漏掉「常驻后台、只热恢复」的用户；apply 幂等（先 cancel 再排），
      // 每次回前台对齐一次能把断掉的链重新排上。
      unawaited(_syncNotifications());
      unawaited(
        AppAutoCaptureBridge.syncConfig(
          _controller.autoCaptureSettings,
        ).then<void>((_) {}),
      );
      unawaited(_drainAutoCaptureQueue());
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _billingDateTimer?.cancel();
      // 切后台时把挂起写入刷盘（KV 偏好 + SQLite 账目），缩小「刚改完设置 /
      // 刚记完账就被系统回收 → 丢失」的窗口。
      unawaited(_controller.flushPendingWrites());
    }
  }

  @override
  void dispose() {
    _controller.workdayCalendarListenable.removeListener(
      _handleWorkdayCalendarChanged,
    );
    _controller.accountEntryRemindersListenable.removeListener(
      _handleAccountRemindersChanged,
    );
    _widgetRefreshTimer?.cancel();
    _billingDateTimer?.cancel();
    _controller.onWidgetProjectionInvalidated = null;
    WidgetsBinding.instance.removeObserver(this);
    if (_controller.onEntryAdded == _handleEntryAdded) {
      _controller.onEntryAdded = null;
    }
    if (_controller.onPersistError == _handlePersistError) {
      _controller.onPersistError = null;
    }
    if (_controller.onAppLockChanged == _handleAppLockChanged) {
      _controller.onAppLockChanged = null;
    }
    if (_controller.onReminderChanged == _handleReminderChanged) {
      _controller.onReminderChanged = null;
    }
    if (_controller.onAutoCaptureSettingsChanged ==
        _handleAutoCaptureSettingsChanged) {
      _controller.onAutoCaptureSettingsChanged = null;
    }
    setAutoCaptureAvailableHandler(null);
    _feedbackController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VeriFinScope(
      controller: _controller,
      child: ValueListenableBuilder<ThemePreference>(
        valueListenable: _controller.themePreferenceListenable,
        builder: (context, themePreference, _) {
          return ValueListenableBuilder<LocalePreference>(
            valueListenable: _controller.localePreferenceListenable,
            builder: (context, localePreference, _) {
              return MaterialApp(
                onGenerateTitle: (context) =>
                    AppLocalizations.of(context).appTitle,
                debugShowCheckedModeBanner: false,
                // null 表示跟随系统语言（按 supportedLocales 解析，找不到回落中文）。
                locale: localePreference.locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                themeMode: themePreference.themeMode,
                theme: buildVeriFinTheme(Brightness.light),
                darkTheme: buildVeriFinTheme(Brightness.dark),
                builder: (context, child) => PrivacyConsentGate(
                  child: AppLockGate(
                    child: OnboardingGate(
                      child: MarketQuoteSessionGate(
                        child: VeriFeedbackHost(
                          controller: _feedbackController,
                          child: child ?? const SizedBox.shrink(),
                        ),
                      ),
                    ),
                  ),
                ),
                home: const VeriFinShell(),
              );
            },
          );
        },
      ),
    );
  }
}
