/// 老虎个人 OpenAPI 客户端，仅实现账户查询。固定服务地址，不跟随 HTTP 重定向。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:crypto/crypto.dart';

import '../platform_bridge.dart';
import 'tiger_account.dart';

/// 用户可恢复的错误类型；响应正文、请求参数及凭证不得进入日志。
enum TigerFailure {
  authorize,
  scope,
  expired,
  network,
  data,
  storage,
  duplicate,
  changed,
}

/// OAuth2 公共客户端的授权结果，只允许写入设备加密区。
class TigerGrant {
  /// [client] 对应已注册的公共客户端，[access] 用于账户查询，[refresh] 用于续期。
  /// [until] 是访问令牌的到期时刻，用于判断是否需要提前续期。
  const TigerGrant(this.client, this.access, this.refresh, this.until);
  final String client, access;
  final String? refresh;
  final DateTime until;

  /// 交换令牌后验证实际授权范围，只接受账户读取，拒绝额外授权。
  factory TigerGrant.fromToken(
    String client,
    TigerJson m, {
    TigerGrant? previous,
  }) {
    // 注册与授权请求均写死账户只读。RFC 6749 §5.1 允许响应在范围相同时省略 scope，
    // 若返回了该字段就逐项核验，拒绝包含交易能力、空范围或格式错误的响应。
    final value = m.containsKey('scope') ? m['scope'] : TigerClient.scope;
    if (value is! String) throw TigerFailure.scope;
    final scopes = value.trim().split(RegExp(r'\s+')).toSet();
    if (scopes.length != 1 || !scopes.contains(TigerClient.scope)) {
      throw TigerFailure.scope;
    }
    final access = m['access_token'], seconds = m['expires_in'];
    if (access is! String ||
        access.isEmpty ||
        seconds is! num ||
        seconds <= 0 ||
        (m['token_type'] as String?)?.toLowerCase() != 'bearer') {
      throw TigerFailure.authorize;
    }
    return TigerGrant(
      client,
      access,
      m['refresh_token'] as String? ?? previous?.refresh,
      DateTime.now().add(Duration(seconds: seconds.toInt())),
    );
  }

  /// 只恢复本应用已经核验过权限并加密保存的令牌。
  factory TigerGrant.fromJson(TigerJson m) => TigerGrant(
    m['client'] as String,
    m['access'] as String,
    m['refresh'] as String?,
    DateTime.parse(m['until'] as String),
  );

  /// 供设备密文存储使用；不要传给账本导出器或诊断日志。
  TigerJson toJson() => {
    'client': client,
    'access': access,
    'refresh': refresh,
    'until': until.toIso8601String(),
  };
}

/// 访问官方授权、综合/环球资产、股票和期权接口，不持有任何交易命令。
class TigerClient {
  /// 生产直接访问固定 HTTPS 服务；测试可替换传输及系统浏览器来核验真实 PKCE 回调。
  TigerClient({
    this.transport,
    this.openBrowser = AppSecurityBridge.openTigerAuthorization,
  });
  final Future<TigerJson> Function(
    Uri url,
    TigerJson body, {
    String? bearer,
    bool form,
  })?
  transport;
  final Future<void> Function(Uri) openBrowser;
  static const scope = 'api.account:read';
  static const _issuer = 'openapi-oauth2.tigerfintech.com';
  static final _gateway = Uri.https('openapi.tigerfintech.com', '/gateway');
  final _random = Random.secure();

  /// 为 PKCE 校验值和防串线 state 生成独立的随机字节，使用 URL 安全编码。
  String _nonce() => base64Url
      .encode(List<int>.generate(32, (_) => _random.nextInt(256)))
      .replaceAll('=', '');

  /// 向固定 HTTPS 服务发送 JSON 或表单，限制总时长和解压后的字节数，错误只保留类型。
  Future<TigerJson> _post(
    Uri url,
    TigerJson data, {
    String? bearer,
    bool form = false,
  }) async {
    if (transport case final sender?) {
      return sender(url, data, bearer: bearer, form: form);
    }
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    // 按调用方指定的表单或 JSON 格式发送一次请求，外层统一控制总时长。
    Future<TigerJson> send() async {
      final req = await client.postUrl(url);
      req.followRedirects = false;
      req.headers.contentType = form
          ? ContentType(
              'application',
              'x-www-form-urlencoded',
              charset: 'utf-8',
            )
          : ContentType.json;
      req.headers.set(HttpHeaders.acceptHeader, 'application/json');
      if (bearer != null) {
        req.headers.set(HttpHeaders.authorizationHeader, 'Bearer $bearer');
      }
      req.add(
        utf8.encode(
          form
              ? Uri(queryParameters: data.cast<String, String>()).query
              : jsonEncode(data),
        ),
      );
      final response = await req.close();
      if (response.statusCode == 401) throw TigerFailure.expired;
      if (response.statusCode == 403) throw TigerFailure.scope;
      final bytes = <int>[];
      await for (final chunk in response) {
        if (bytes.length + chunk.length > 4 * 1024 * 1024) {
          throw TigerFailure.data;
        }
        bytes.addAll(chunk);
      }
      if (response.statusCode == 400 && form) {
        final error = jsonDecode(utf8.decode(bytes));
        if (error is TigerJson &&
            ['invalid_grant', 'invalid_client'].contains(error['error'])) {
          throw TigerFailure.expired;
        }
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw TigerFailure.network;
      }
      return jsonDecode(utf8.decode(bytes)) as TigerJson;
    }

    try {
      return await send().timeout(const Duration(seconds: 18));
    } on TigerFailure {
      rethrow;
    } on FormatException {
      throw TigerFailure.data;
    } on TypeError {
      throw TigerFailure.data;
    } on Exception {
      throw TigerFailure.network;
    } finally {
      client.close(force: true);
    }
  }

  /// 用户点连接后才打开系统浏览器。回调仅监听本机，核对 state、路径和 PKCE，
  /// [returnText] 是浏览器成功后返回应用的本地化提示；取消页面会关闭本次监听。
  Future<TigerGrant> authorize(
    String returnText, {
    String? clientId,
    required Future<void> cancelled,
  }) async {
    var abandoned = false;
    unawaited(
      cancelled.then<void>((_) {
        abandoned = true;
      }),
    );
    final client =
        clientId ??
        (await _post(Uri.https(_issuer, '/oauth2/register'), {
              'client_name': 'Veri Fin',
              'redirect_uris': ['http://127.0.0.1/callback'],
              'grant_types': ['authorization_code', 'refresh_token'],
              'response_types': ['code'],
              'token_endpoint_auth_method': 'none',
              'scope': scope,
            }))['client_id']
            as String;
    if (abandoned) throw TigerFailure.changed;
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final redirect = Uri.http('127.0.0.1:${server.port}', '/callback');
    final verifier = _nonce(), state = _nonce();
    final result = Completer<String>();
    final stopped = cancelled.then<String>((_) => throw TigerFailure.changed);
    // 先挂接取消处理器，再打开系统浏览器，避免返回/销毁与异步打开相撞。
    final codeFuture = Future.any([result.future, stopped]).timeout(
      const Duration(minutes: 5),
      onTimeout: () => throw TigerFailure.authorize,
    );
    unawaited(
      codeFuture.then<void>((_) {}, onError: (Object _) {}),
    ); // await 位于打开浏览器之后，错误在主流程反馈。
    final subscription = server.listen((request) async {
      final valid =
          request.method == 'GET' &&
          request.headers.value(HttpHeaders.hostHeader) == redirect.authority &&
          request.uri.path == redirect.path &&
          request.uri.queryParameters['state'] == state;
      request.response.headers.set(HttpHeaders.cacheControlHeader, 'no-store');
      request.response.headers.contentType = ContentType.text;
      if (!valid) {
        request.response.statusCode = HttpStatus.notFound;
      } else {
        request.response.write(returnText);
        if (!result.isCompleted) {
          final code = request.uri.queryParameters['code'];
          if (code == null || code.isEmpty) {
            result.completeError(TigerFailure.authorize);
          } else {
            result.complete(code);
          }
        }
      }
      try {
        await request.response.close();
      } on IOException {
        /* 浏览器已关闭；已核验的回调仍交给主流程。 */
      }
    });
    try {
      final uri = Uri.https(_issuer, '/oauth2/authorize', {
        'client_id': client,
        'response_type': 'code',
        'redirect_uri': redirect.toString(),
        'scope': scope,
        'state': state,
        'code_challenge': base64Url
            .encode(sha256.convert(ascii.encode(verifier)).bytes)
            .replaceAll('=', ''),
        'code_challenge_method': 'S256',
      });
      if (abandoned) throw TigerFailure.changed;
      await openBrowser(uri);
      final code = await codeFuture;
      final token = await _post(Uri.https(_issuer, '/oauth2/token'), {
        'grant_type': 'authorization_code',
        'client_id': client,
        'redirect_uri': redirect.toString(),
        'code_verifier': verifier,
        'code': code,
      }, form: true);
      return TigerGrant.fromToken(client, token);
    } finally {
      if (!result.isCompleted) result.completeError(TigerFailure.authorize);
      await subscription.cancel();
      await server.close(force: true);
    }
  }

  /// 续期只使用同一公共客户端；授权已失效时返回重连状态，绝不自动打开浏览器。
  Future<TigerGrant> renew(TigerGrant old) async {
    if (old.refresh == null) throw TigerFailure.expired;
    return TigerGrant.fromToken(
      old.client,
      await _post(Uri.https(_issuer, '/oauth2/token'), {
        'client_id': old.client,
        'grant_type': 'refresh_token',
        'refresh_token': old.refresh,
      }, form: true),
      previous: old,
    );
  }

  /// 按官方 gateway 的 JSON 信封读取账户数据；业务参数是序列化后的 biz_content。
  Future<TigerJson> _read(
    TigerGrant grant,
    String method,
    TigerJson business,
  ) async {
    final now = DateTime.now()
        .toIso8601String()
        .substring(0, 19)
        .replaceFirst('T', ' ');
    final json = await _post(_gateway, {
      'method': method,
      'version': '2.0',
      'charset': 'UTF-8',
      'timestamp': now,
      'device_id': sha256
          .convert(utf8.encode(grant.client))
          .toString()
          .substring(0, 32),
      'biz_content': jsonEncode(business),
    }, bearer: grant.access);
    if (json['code'] != 0) throw TigerFailure.data;
    final data = json['data'];
    return (data is String ? jsonDecode(data) : data) as TigerJson;
  }

  /// 返回本次授权允许查询的账号；选择由用户完成，不取列表第一项作为默认绑定。
  Future<List<TigerAccount>> accounts(TigerGrant grant) async {
    final data = await _read(grant, 'accounts', {});
    return (data['items'] as List)
        .cast<TigerJson>()
        .map(TigerAccount.fromJson)
        .toList();
  }

  /// 同时请求证券资产、股票及期权；每次请求显式传入已选账号，任一失败都保留旧结果。
  Future<TigerSnapshot> snapshot(TigerGrant grant, TigerAccount account) async {
    final args = {'account': account.id};
    final pages = await Future.wait([
      _read(grant, account.global ? 'assets' : 'prime_assets', {
        ...args,
        if (account.global) 'market_value': true,
        if (!account.global) 'consolidated': true,
      }),
      for (final type in ['STK', 'OPT'])
        _read(grant, 'positions', {
          ...args,
          'sec_type': type,
          'currency': 'ALL',
          'market': 'ALL',
        }),
    ]);
    return TigerSnapshot.fromResponses(
      account,
      pages.first,
      pages.sublist(1),
      DateTime.now(),
    );
  }
}
