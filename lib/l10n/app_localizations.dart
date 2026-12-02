import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh'),
  ];

  /// No description provided for @tigerTitle.
  ///
  /// In zh, this message translates to:
  /// **'老虎证券'**
  String get tigerTitle;

  /// No description provided for @tigerConnect.
  ///
  /// In zh, this message translates to:
  /// **'连接老虎证券'**
  String get tigerConnect;

  /// No description provided for @tigerLinkExisting.
  ///
  /// In zh, this message translates to:
  /// **'绑定已有证券账户'**
  String get tigerLinkExisting;

  /// No description provided for @tigerNew.
  ///
  /// In zh, this message translates to:
  /// **'新建老虎证券账户'**
  String get tigerNew;

  /// No description provided for @tigerAuthorization.
  ///
  /// In zh, this message translates to:
  /// **'账户授权'**
  String get tigerAuthorization;

  /// No description provided for @tigerConsent.
  ///
  /// In zh, this message translates to:
  /// **'在老虎官方页面选择资金账号，只授予账户查询权限。授权和账户快照加密保存在本机，最长 15 天后需要重新授权。'**
  String get tigerConsent;

  /// No description provided for @tigerBrowserDone.
  ///
  /// In zh, this message translates to:
  /// **'请返回 Veri Fin 继续。'**
  String get tigerBrowserDone;

  /// No description provided for @tigerSelect.
  ///
  /// In zh, this message translates to:
  /// **'选择资金账号'**
  String get tigerSelect;

  /// No description provided for @tigerEmptyAccounts.
  ///
  /// In zh, this message translates to:
  /// **'本次授权中没有可查询的资金账号。'**
  String get tigerEmptyAccounts;

  /// No description provided for @tigerReadOnly.
  ///
  /// In zh, this message translates to:
  /// **'只读连接'**
  String get tigerReadOnly;

  /// No description provided for @tigerOffline.
  ///
  /// In zh, this message translates to:
  /// **'最近成功获取'**
  String get tigerOffline;

  /// No description provided for @tigerRefresh.
  ///
  /// In zh, this message translates to:
  /// **'立即刷新'**
  String get tigerRefresh;

  /// No description provided for @tigerReconnect.
  ///
  /// In zh, this message translates to:
  /// **'重新授权'**
  String get tigerReconnect;

  /// No description provided for @tigerDisconnect.
  ///
  /// In zh, this message translates to:
  /// **'断开连接'**
  String get tigerDisconnect;

  /// No description provided for @tigerDisconnectHint.
  ///
  /// In zh, this message translates to:
  /// **'删除此主账户在本机的授权和券商快照。已确认的期初和本地交易会保留。你也可以在老虎开发者中心撤销授权。'**
  String get tigerDisconnectHint;

  /// No description provided for @tigerAssets.
  ///
  /// In zh, this message translates to:
  /// **'证券账户资产'**
  String get tigerAssets;

  /// No description provided for @tigerNet.
  ///
  /// In zh, this message translates to:
  /// **'净清算值'**
  String get tigerNet;

  /// No description provided for @tigerPositions.
  ///
  /// In zh, this message translates to:
  /// **'股票与期权对账'**
  String get tigerPositions;

  /// No description provided for @tigerBrokerQty.
  ///
  /// In zh, this message translates to:
  /// **'券商数量'**
  String get tigerBrokerQty;

  /// No description provided for @tigerLocalQty.
  ///
  /// In zh, this message translates to:
  /// **'账本数量'**
  String get tigerLocalQty;

  /// No description provided for @tigerDifference.
  ///
  /// In zh, this message translates to:
  /// **'数量差额'**
  String get tigerDifference;

  /// No description provided for @tigerAverage.
  ///
  /// In zh, this message translates to:
  /// **'券商平均成本'**
  String get tigerAverage;

  /// No description provided for @tigerValue.
  ///
  /// In zh, this message translates to:
  /// **'券商市值'**
  String get tigerValue;

  /// No description provided for @tigerPnl.
  ///
  /// In zh, this message translates to:
  /// **'未实现盈亏'**
  String get tigerPnl;

  /// No description provided for @tigerNoPositions.
  ///
  /// In zh, this message translates to:
  /// **'本次查询没有股票或期权持仓。'**
  String get tigerNoPositions;

  /// No description provided for @tigerNoData.
  ///
  /// In zh, this message translates to:
  /// **'未提供'**
  String get tigerNoData;

  /// No description provided for @tigerOpening.
  ///
  /// In zh, this message translates to:
  /// **'确认建立期初'**
  String get tigerOpening;

  /// No description provided for @tigerOpeningTitle.
  ///
  /// In zh, this message translates to:
  /// **'预览期初'**
  String get tigerOpeningTitle;

  /// No description provided for @tigerOpeningIntro.
  ///
  /// In zh, this message translates to:
  /// **'确认后，将此币种的现金和持仓记入账户期初。'**
  String get tigerOpeningIntro;

  /// No description provided for @tigerOpeningBlocked.
  ///
  /// In zh, this message translates to:
  /// **'这个币种缺少可用现金、价格或合约资料，无法完整建立期初。你仍可绑定现有账户对账。'**
  String get tigerOpeningBlocked;

  /// No description provided for @tigerNeedsParent.
  ///
  /// In zh, this message translates to:
  /// **'请先为已有证券账户启用多币种主账户，再为其他币种建立期初。'**
  String get tigerNeedsParent;

  /// No description provided for @tigerOpeningConfirm.
  ///
  /// In zh, this message translates to:
  /// **'将当前显示的现金及持仓写入新账户？之后的刷新只用于对账。'**
  String get tigerOpeningConfirm;

  /// No description provided for @tigerChooseCurrency.
  ///
  /// In zh, this message translates to:
  /// **'查看币种'**
  String get tigerChooseCurrency;

  /// No description provided for @tigerLocalCash.
  ///
  /// In zh, this message translates to:
  /// **'账本现金'**
  String get tigerLocalCash;

  /// No description provided for @tigerBrokerCash.
  ///
  /// In zh, this message translates to:
  /// **'券商现金'**
  String get tigerBrokerCash;

  /// No description provided for @tigerCashDifference.
  ///
  /// In zh, this message translates to:
  /// **'现金差额'**
  String get tigerCashDifference;

  /// No description provided for @tigerFailed.
  ///
  /// In zh, this message translates to:
  /// **'暂时无法取得券商数据，请稍后重试。最近成功的结果仍可查看。'**
  String get tigerFailed;

  /// No description provided for @tigerAuthError.
  ///
  /// In zh, this message translates to:
  /// **'授权未完成，请返回应用后重新连接。'**
  String get tigerAuthError;

  /// No description provided for @tigerScopeError.
  ///
  /// In zh, this message translates to:
  /// **'请重新授权，仅选择账户查询权限。'**
  String get tigerScopeError;

  /// No description provided for @tigerExpired.
  ///
  /// In zh, this message translates to:
  /// **'授权已到期或已撤销，请重新授权。'**
  String get tigerExpired;

  /// No description provided for @tigerStoreError.
  ///
  /// In zh, this message translates to:
  /// **'无法读写本机加密存储，请重试。'**
  String get tigerStoreError;

  /// No description provided for @tigerDuplicate.
  ///
  /// In zh, this message translates to:
  /// **'这个资金账号已绑定到其他证券主账户，或与原绑定不一致。'**
  String get tigerDuplicate;

  /// No description provided for @tigerStage.
  ///
  /// In zh, this message translates to:
  /// **'期初预览'**
  String get tigerStage;

  /// No description provided for @tigerLocalOnly.
  ///
  /// In zh, this message translates to:
  /// **'仅账本有记录'**
  String get tigerLocalOnly;

  /// No description provided for @tigerLedgerHint.
  ///
  /// In zh, this message translates to:
  /// **'刷新只更新券商快照。数量差额按券商减账本计算。'**
  String get tigerLedgerHint;

  /// No description provided for @tigerWaiting.
  ///
  /// In zh, this message translates to:
  /// **'正在等待授权或查询账户…'**
  String get tigerWaiting;

  /// No description provided for @tigerSelectLocal.
  ///
  /// In zh, this message translates to:
  /// **'选择要绑定的本地证券账户'**
  String get tigerSelectLocal;

  /// No description provided for @tigerStorageRetry.
  ///
  /// In zh, this message translates to:
  /// **'重试读取密库'**
  String get tigerStorageRetry;

  /// No description provided for @tigerOpeningSaved.
  ///
  /// In zh, this message translates to:
  /// **'期初已保存'**
  String get tigerOpeningSaved;

  /// No description provided for @accountEntryReminderTitle.
  ///
  /// In zh, this message translates to:
  /// **'账户记账提醒'**
  String get accountEntryReminderTitle;

  /// No description provided for @accountEntryReminderEnabled.
  ///
  /// In zh, this message translates to:
  /// **'启用记账提醒'**
  String get accountEntryReminderEnabled;

  /// No description provided for @accountEntryReminderDescription.
  ///
  /// In zh, this message translates to:
  /// **'提醒固定关联此账户，切换账本仍会提醒。确认才记账，取消或不处理都不记账。'**
  String get accountEntryReminderDescription;

  /// No description provided for @accountEntryReminderName.
  ///
  /// In zh, this message translates to:
  /// **'提醒名称'**
  String get accountEntryReminderName;

  /// No description provided for @accountEntryReminderAmount.
  ///
  /// In zh, this message translates to:
  /// **'预设金额'**
  String get accountEntryReminderAmount;

  /// No description provided for @accountEntryReminderTime.
  ///
  /// In zh, this message translates to:
  /// **'提醒时间'**
  String get accountEntryReminderTime;

  /// No description provided for @accountEntryReminderRepeat.
  ///
  /// In zh, this message translates to:
  /// **'重复星期'**
  String get accountEntryReminderRepeat;

  /// No description provided for @accountEntryReminderRepeatMode.
  ///
  /// In zh, this message translates to:
  /// **'重复日期'**
  String get accountEntryReminderRepeatMode;

  /// No description provided for @accountEntryReminderCustomWeekdays.
  ///
  /// In zh, this message translates to:
  /// **'自定义星期'**
  String get accountEntryReminderCustomWeekdays;

  /// No description provided for @accountEntryReminderChinaWorkdays.
  ///
  /// In zh, this message translates to:
  /// **'中国大陆工作日（含调休）'**
  String get accountEntryReminderChinaWorkdays;

  /// No description provided for @accountEntryReminderCalendarPolicy.
  ///
  /// In zh, this message translates to:
  /// **'缺少年度日历时'**
  String get accountEntryReminderCalendarPolicy;

  /// No description provided for @accountEntryReminderCalendarPause.
  ///
  /// In zh, this message translates to:
  /// **'暂停提醒（默认）'**
  String get accountEntryReminderCalendarPause;

  /// No description provided for @accountEntryReminderCalendarWeekdays.
  ///
  /// In zh, this message translates to:
  /// **'按周一至周五提醒'**
  String get accountEntryReminderCalendarWeekdays;

  /// 工作日日历已经核对的年份列表，不代表其他年份自动可用。
  ///
  /// In zh, this message translates to:
  /// **'本机已有 {years} 年全国放假与调休日历，离线可用。'**
  String accountEntryReminderCalendarCoverage(String years);

  /// No description provided for @accountEntryReminderWorkdayHint.
  ///
  /// In zh, this message translates to:
  /// **'放假日跳过，周末补班日照常提醒，不受自定义星期影响。按手机本地日期和时间判断，不包含单位排班或个人请假；可在「工作日日历」主动开启联网更新。缺少日历时默认暂停，也可明确选择按周一至周五提醒（不含调休）。'**
  String get accountEntryReminderWorkdayHint;

  /// 当前年度缺少日历且用户选择暂停时的提示。
  ///
  /// In zh, this message translates to:
  /// **'缺少 {year} 年调休日历，工作日提醒已暂停。请在「工作日日历」检查更新，或更改缺失处理方式。'**
  String accountEntryReminderCalendarMissingPause(int year);

  /// 用户明确选择缺失时按普通工作周提醒的降级提示。
  ///
  /// In zh, this message translates to:
  /// **'缺少 {year} 年调休日历，暂按周一至周五提醒，无法跳过假期或包含补班。可在「工作日日历」检查更新。'**
  String accountEntryReminderCalendarMissingWeekdays(int year);

  /// No description provided for @accountEntryReminderConfirmation.
  ///
  /// In zh, this message translates to:
  /// **'确认方式'**
  String get accountEntryReminderConfirmation;

  /// No description provided for @accountEntryReminderConfirmLabel.
  ///
  /// In zh, this message translates to:
  /// **'确认按钮文字'**
  String get accountEntryReminderConfirmLabel;

  /// No description provided for @accountEntryReminderCancelLabel.
  ///
  /// In zh, this message translates to:
  /// **'取消按钮文字'**
  String get accountEntryReminderCancelLabel;

  /// No description provided for @accountEntryReminderConfirmDefault.
  ///
  /// In zh, this message translates to:
  /// **'确定'**
  String get accountEntryReminderConfirmDefault;

  /// No description provided for @accountEntryReminderButtonHint.
  ///
  /// In zh, this message translates to:
  /// **'按钮文字可自定义，留空使用默认文字，最多 12 个字符。确认按钮始终记账，取消按钮只跳过本次。'**
  String get accountEntryReminderButtonHint;

  /// No description provided for @accountEntryReminderValidation.
  ///
  /// In zh, this message translates to:
  /// **'自定义星期须至少选择一天；启用时须填写大于零的金额并选择分类。按钮文字最多 12 个字符。'**
  String get accountEntryReminderValidation;

  /// No description provided for @accountEntryReminderOn.
  ///
  /// In zh, this message translates to:
  /// **'已启用'**
  String get accountEntryReminderOn;

  /// No description provided for @accountEntryReminderOff.
  ///
  /// In zh, this message translates to:
  /// **'未启用'**
  String get accountEntryReminderOff;

  /// No description provided for @accountEntryReminderRecorded.
  ///
  /// In zh, this message translates to:
  /// **'已记入提醒对应的账户和账本。'**
  String get accountEntryReminderRecorded;

  /// No description provided for @accountEntryReminderCancelled.
  ///
  /// In zh, this message translates to:
  /// **'已跳过本次提醒，未记账。'**
  String get accountEntryReminderCancelled;

  /// No description provided for @accountEntryReminderAlreadyHandled.
  ///
  /// In zh, this message translates to:
  /// **'今天的这条提醒已处理，无需重复记账。'**
  String get accountEntryReminderAlreadyHandled;

  /// No description provided for @accountEntryReminderExpired.
  ///
  /// In zh, this message translates to:
  /// **'提醒已过期或配置已更改，未记账。'**
  String get accountEntryReminderExpired;

  /// No description provided for @accountEntryReminderMissingRate.
  ///
  /// In zh, this message translates to:
  /// **'缺少提醒日期的本位币汇率，尚未记账。请补充汇率后重试。'**
  String get accountEntryReminderMissingRate;

  /// No description provided for @accountEntryReminderScheduleFailed.
  ///
  /// In zh, this message translates to:
  /// **'账户提醒已保存，但系统排程失败。请重新打开应用重试。'**
  String get accountEntryReminderScheduleFailed;

  /// No description provided for @accountEntryReminderActionFailed.
  ///
  /// In zh, this message translates to:
  /// **'账户提醒操作处理失败，操作已保留，请重新打开应用重试。'**
  String get accountEntryReminderActionFailed;

  /// No description provided for @accountEntryReminderTestButton.
  ///
  /// In zh, this message translates to:
  /// **'1 分钟后测试提醒'**
  String get accountEntryReminderTestButton;

  /// No description provided for @workdayCalendarTitle.
  ///
  /// In zh, this message translates to:
  /// **'工作日日历'**
  String get workdayCalendarTitle;

  /// No description provided for @workdayCalendarManage.
  ///
  /// In zh, this message translates to:
  /// **'联网更新与缓存'**
  String get workdayCalendarManage;

  /// No description provided for @workdayCalendarAutoUpdate.
  ///
  /// In zh, this message translates to:
  /// **'联网更新节假日日历'**
  String get workdayCalendarAutoUpdate;

  /// No description provided for @workdayCalendarAutoUpdateHint.
  ///
  /// In zh, this message translates to:
  /// **'默认关闭。开启后，打开应用或回到前台时每天检查一次当前及下一年度，跨年重新检查。'**
  String get workdayCalendarAutoUpdateHint;

  /// No description provided for @workdayCalendarPrivacy.
  ///
  /// In zh, this message translates to:
  /// **'所有账户共用，开关即时保存。仅向 GitHub / jsDelivr 请求公共年份文件，不发送账目、账户或设备标识；服务方可见 IP 等常规连接信息。关闭后停止后续请求，已缓存日历仍可离线使用。'**
  String get workdayCalendarPrivacy;

  /// No description provided for @workdayCalendarNeverChecked.
  ///
  /// In zh, this message translates to:
  /// **'尚未联网检查，仍可使用已有离线日历。'**
  String get workdayCalendarNeverChecked;

  /// 本地化的完整日期与时间。
  ///
  /// In zh, this message translates to:
  /// **'上次检查：{date} {time}'**
  String workdayCalendarCheckedAt(String date, String time);

  /// 源文件未公布、为空占位或返回 404 的年份。
  ///
  /// In zh, this message translates to:
  /// **'这些年度尚无完整可用数据：{years}。已有缓存保留，缺失年度按账户设置处理。'**
  String workdayCalendarPendingYears(String years);

  /// 下载或校验失败的年份。
  ///
  /// In zh, this message translates to:
  /// **'这些年度检查失败：{years}。可能是网络不可用或数据校验未通过，原日历已保留，可稍后重试。'**
  String workdayCalendarFailedYears(String years);

  /// No description provided for @workdayCalendarCheckNow.
  ///
  /// In zh, this message translates to:
  /// **'立即检查'**
  String get workdayCalendarCheckNow;

  /// No description provided for @workdayCalendarChecking.
  ///
  /// In zh, this message translates to:
  /// **'正在检查日历…'**
  String get workdayCalendarChecking;

  /// No description provided for @workdayCalendarUpdated.
  ///
  /// In zh, this message translates to:
  /// **'已检查并保存可用日历。'**
  String get workdayCalendarUpdated;

  /// No description provided for @workdayCalendarPending.
  ///
  /// In zh, this message translates to:
  /// **'部分年度尚无完整数据，已有日历已保留。'**
  String get workdayCalendarPending;

  /// No description provided for @workdayCalendarPartial.
  ///
  /// In zh, this message translates to:
  /// **'部分年度更新失败，原日历已保留。详情见「工作日日历」。'**
  String get workdayCalendarPartial;

  /// No description provided for @workdayCalendarFailed.
  ///
  /// In zh, this message translates to:
  /// **'日历更新失败，已有日历已保留。请稍后重试。'**
  String get workdayCalendarFailed;

  /// No description provided for @workdayCalendarOfflineHint.
  ///
  /// In zh, this message translates to:
  /// **'提前缓存后，跨年无需再次更新应用。没有后台常驻下载；断网、未公布或无效数据不会覆盖已有日历。'**
  String get workdayCalendarOfflineHint;

  /// No description provided for @workdayCalendarSource.
  ///
  /// In zh, this message translates to:
  /// **'数据来源：NateScarlet/holiday-cn，经 GitHub / jsDelivr 获取；该项目整理国务院公告，并非官方在线接口。第三方可能延迟更新或停止服务。'**
  String get workdayCalendarSource;

  /// No description provided for @accountEntryReminderTestHint.
  ///
  /// In zh, this message translates to:
  /// **'无需保存或启用提醒，测试不会记账。先检查上方运行条件，再返回桌面或锁屏等待。系统重新唤起应用时会恢复有效期内的测试；强行停止期间无法提醒，划掉应用也可能触发系统清理。'**
  String get accountEntryReminderTestHint;

  /// No description provided for @accountReminderDeliveryTitle.
  ///
  /// In zh, this message translates to:
  /// **'提醒运行检查'**
  String get accountReminderDeliveryTitle;

  /// No description provided for @accountReminderNotifications.
  ///
  /// In zh, this message translates to:
  /// **'通知与提醒类别'**
  String get accountReminderNotifications;

  /// No description provided for @accountReminderExact.
  ///
  /// In zh, this message translates to:
  /// **'准时提醒权限'**
  String get accountReminderExact;

  /// No description provided for @accountReminderBackground.
  ///
  /// In zh, this message translates to:
  /// **'后台耗电管理'**
  String get accountReminderBackground;

  /// No description provided for @accountReminderAllowed.
  ///
  /// In zh, this message translates to:
  /// **'已允许'**
  String get accountReminderAllowed;

  /// No description provided for @accountReminderNeedsAttention.
  ///
  /// In zh, this message translates to:
  /// **'需要开启'**
  String get accountReminderNeedsAttention;

  /// No description provided for @accountReminderStatusUnknown.
  ///
  /// In zh, this message translates to:
  /// **'未能读取，点击重试或检查设置'**
  String get accountReminderStatusUnknown;

  /// No description provided for @accountReminderBatteryExempt.
  ///
  /// In zh, this message translates to:
  /// **'已获省电豁免'**
  String get accountReminderBatteryExempt;

  /// No description provided for @accountReminderBatteryManaged.
  ///
  /// In zh, this message translates to:
  /// **'仍受省电管理'**
  String get accountReminderBatteryManaged;

  /// No description provided for @accountReminderBackgroundRestricted.
  ///
  /// In zh, this message translates to:
  /// **'后台运行受限'**
  String get accountReminderBackgroundRestricted;

  /// No description provided for @accountReminderBackgroundHint.
  ///
  /// In zh, this message translates to:
  /// **'请允许后台耗电，并按手机要求开启自启动或锁定最近任务。即使已获省电豁免，部分手机划掉应用仍会清除提醒；请在通知设置中另行检查锁屏显示、声音与振动。'**
  String get accountReminderBackgroundHint;

  /// No description provided for @accountReminderLastTest.
  ///
  /// In zh, this message translates to:
  /// **'最近测试（点击刷新）'**
  String get accountReminderLastTest;

  /// No description provided for @accountReminderTestNone.
  ///
  /// In zh, this message translates to:
  /// **'尚未测试'**
  String get accountReminderTestNone;

  /// No description provided for @accountReminderTestPending.
  ///
  /// In zh, this message translates to:
  /// **'等待系统触发'**
  String get accountReminderTestPending;

  /// No description provided for @accountReminderTestPosted.
  ///
  /// In zh, this message translates to:
  /// **'系统已发布通知'**
  String get accountReminderTestPosted;

  /// No description provided for @accountReminderTestExpired.
  ///
  /// In zh, this message translates to:
  /// **'测试已过期，未再补发'**
  String get accountReminderTestExpired;

  /// No description provided for @accountReminderTestFailed.
  ///
  /// In zh, this message translates to:
  /// **'安排失败，请重新测试'**
  String get accountReminderTestFailed;

  /// No description provided for @accountReminderTestBlocked.
  ///
  /// In zh, this message translates to:
  /// **'发送时通知被关闭'**
  String get accountReminderTestBlocked;

  /// No description provided for @accountReminderSettingsFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法打开系统设置，请从手机设置中找到本应用检查。'**
  String get accountReminderSettingsFailed;

  /// 一次性账户提醒测试的标题；name 为草稿提醒名，留空时使用账户名。
  ///
  /// In zh, this message translates to:
  /// **'{name} · 测试提醒'**
  String accountEntryReminderTestTitle(String name);

  /// No description provided for @accountEntryReminderTestBody.
  ///
  /// In zh, this message translates to:
  /// **'这是一条账户记账提醒测试通知，不会记账。如晚于预约时间收到，可能是系统延迟或恢复后补发。'**
  String get accountEntryReminderTestBody;

  /// No description provided for @accountEntryReminderTestScheduled.
  ///
  /// In zh, this message translates to:
  /// **'系统已接受 1 分钟后的测试，请确认后台设置后返回桌面或锁屏等待。'**
  String get accountEntryReminderTestScheduled;

  /// No description provided for @accountEntryReminderTestInexact.
  ///
  /// In zh, this message translates to:
  /// **'已安排测试提醒，未获精确闹钟权限，系统可能延迟发送。'**
  String get accountEntryReminderTestInexact;

  /// No description provided for @accountEntryReminderTestFailed.
  ///
  /// In zh, this message translates to:
  /// **'测试提醒安排失败，请检查系统通知权限及「账户记账提醒」通知类别后重试。'**
  String get accountEntryReminderTestFailed;

  /// 固定到账户及其所属账本的交易确认通知
  ///
  /// In zh, this message translates to:
  /// **'{book} · {account}\n是否记录一笔{type} {amount}？'**
  String accountEntryReminderNotification(
    String book,
    String account,
    String type,
    String amount,
  );

  /// 应用名称
  ///
  /// In zh, this message translates to:
  /// **'Veri Fin'**
  String get appTitle;

  /// No description provided for @statRangeLabel.
  ///
  /// In zh, this message translates to:
  /// **'统计区间'**
  String get statRangeLabel;

  /// 导入的备份文件格式无效/为空时的提示
  ///
  /// In zh, this message translates to:
  /// **'备份文件无效或已损坏'**
  String get backupInvalidFile;

  /// 所选文件为空时的提示
  ///
  /// In zh, this message translates to:
  /// **'文件为空'**
  String get fileEmptyError;

  /// 数据库打开失败错误页标题
  ///
  /// In zh, this message translates to:
  /// **'无法打开数据'**
  String get dbErrorTitle;

  /// 数据库打开失败错误页正文
  ///
  /// In zh, this message translates to:
  /// **'你的账目数据很可能仍完好保存在本机，请不要清除应用数据或卸载应用。'**
  String get dbErrorBody;

  /// 数据库打开失败错误页提示
  ///
  /// In zh, this message translates to:
  /// **'如果你刚刚降级了应用版本，请重新安装最新版本后再打开。若问题持续，可截图此页面反馈。'**
  String get dbErrorHint;

  /// 数据库打开失败错误页技术详情标题
  ///
  /// In zh, this message translates to:
  /// **'错误详情'**
  String get dbErrorDetail;

  /// 底部导航:首页
  ///
  /// In zh, this message translates to:
  /// **'首页'**
  String get tabHome;

  /// 底部导航:资产
  ///
  /// In zh, this message translates to:
  /// **'资产'**
  String get tabAssets;

  /// 底部导航:看板
  ///
  /// In zh, this message translates to:
  /// **'看板'**
  String get tabReports;

  /// 底部导航:我的
  ///
  /// In zh, this message translates to:
  /// **'我的'**
  String get tabProfile;

  /// 快速记账入口(FAB 提示与数字键盘标题)
  ///
  /// In zh, this message translates to:
  /// **'快速记账'**
  String get quickEntry;

  /// 首页按返回键时的退出提示
  ///
  /// In zh, this message translates to:
  /// **'再次返回退出程序'**
  String get pressBackAgainToExit;

  /// 设置页:语言入口标题
  ///
  /// In zh, this message translates to:
  /// **'语言'**
  String get settingsLanguage;

  /// 语言选择弹窗标题
  ///
  /// In zh, this message translates to:
  /// **'选择语言'**
  String get languagePickerTitle;

  /// 语言选项:跟随系统语言
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get localeFollowSystem;

  /// No description provided for @commonCancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get commonCancel;

  /// No description provided for @commonConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确认'**
  String get commonConfirm;

  /// No description provided for @commonEdit.
  ///
  /// In zh, this message translates to:
  /// **'编辑'**
  String get commonEdit;

  /// No description provided for @commonDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get commonDelete;

  /// 页头返回按钮 tooltip
  ///
  /// In zh, this message translates to:
  /// **'返回'**
  String get commonBack;

  /// 耗时任务加载对话框默认文案
  ///
  /// In zh, this message translates to:
  /// **'正在处理…'**
  String get commonProcessing;

  /// 交易行徽标:退款/报销的钱已经到账
  ///
  /// In zh, this message translates to:
  /// **'已到账'**
  String get badgeRefunded;

  /// 交易行徽标:标记待报销
  ///
  /// In zh, this message translates to:
  /// **'待报销'**
  String get badgeReimbursable;

  /// No description provided for @reimbursementFilterName.
  ///
  /// In zh, this message translates to:
  /// **'报销'**
  String get reimbursementFilterName;

  /// No description provided for @reimbursementFilterTitle.
  ///
  /// In zh, this message translates to:
  /// **'报销状态'**
  String get reimbursementFilterTitle;

  /// No description provided for @reimbursementStatusAll.
  ///
  /// In zh, this message translates to:
  /// **'全部'**
  String get reimbursementStatusAll;

  /// No description provided for @reimbursementNotReimbursable.
  ///
  /// In zh, this message translates to:
  /// **'无需报销'**
  String get reimbursementNotReimbursable;

  /// No description provided for @reimbursementReimbursed.
  ///
  /// In zh, this message translates to:
  /// **'已到账'**
  String get reimbursementReimbursed;

  /// No description provided for @calendarTitle.
  ///
  /// In zh, this message translates to:
  /// **'日历'**
  String get calendarTitle;

  /// No description provided for @calendarPrevMonth.
  ///
  /// In zh, this message translates to:
  /// **'上个月'**
  String get calendarPrevMonth;

  /// No description provided for @calendarNextMonth.
  ///
  /// In zh, this message translates to:
  /// **'下个月'**
  String get calendarNextMonth;

  /// 日历星期表头(短)
  ///
  /// In zh, this message translates to:
  /// **'一'**
  String get weekdayMon;

  /// No description provided for @weekdayTue.
  ///
  /// In zh, this message translates to:
  /// **'二'**
  String get weekdayTue;

  /// No description provided for @weekdayWed.
  ///
  /// In zh, this message translates to:
  /// **'三'**
  String get weekdayWed;

  /// No description provided for @weekdayThu.
  ///
  /// In zh, this message translates to:
  /// **'四'**
  String get weekdayThu;

  /// No description provided for @weekdayFri.
  ///
  /// In zh, this message translates to:
  /// **'五'**
  String get weekdayFri;

  /// No description provided for @weekdaySat.
  ///
  /// In zh, this message translates to:
  /// **'六'**
  String get weekdaySat;

  /// No description provided for @weekdaySun.
  ///
  /// In zh, this message translates to:
  /// **'日'**
  String get weekdaySun;

  /// 记账表单标签行为空时的占位提示
  ///
  /// In zh, this message translates to:
  /// **'添加标签'**
  String get entryAddTags;

  /// 账户图标选择弹窗:内置图标分组名
  ///
  /// In zh, this message translates to:
  /// **'通用图标'**
  String get iconGroupGeneric;

  /// No description provided for @accountIconPickerTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择账户图标'**
  String get accountIconPickerTitle;

  /// No description provided for @accountIconSearchHint.
  ///
  /// In zh, this message translates to:
  /// **'搜索图标、银行或支付平台'**
  String get accountIconSearchHint;

  /// No description provided for @accountIconSearchEmpty.
  ///
  /// In zh, this message translates to:
  /// **'没有找到图标'**
  String get accountIconSearchEmpty;

  /// No description provided for @accountIconSearchEmptyDesc.
  ///
  /// In zh, this message translates to:
  /// **'试试银行全称、简称或英文缩写。'**
  String get accountIconSearchEmptyDesc;

  /// No description provided for @accountHandleTitle.
  ///
  /// In zh, this message translates to:
  /// **'处理此账户？'**
  String get accountHandleTitle;

  /// 删除有交易的账户时的确认说明
  ///
  /// In zh, this message translates to:
  /// **'账户「{name}」已有 {count} 笔相关交易。你可以隐藏账户，或删除账户并同步删除这些交易记录。'**
  String accountHandleMessage(String name, int count);

  /// No description provided for @accountHide.
  ///
  /// In zh, this message translates to:
  /// **'隐藏账户'**
  String get accountHide;

  /// No description provided for @accountDeleteWithEntries.
  ///
  /// In zh, this message translates to:
  /// **'删除账户和交易'**
  String get accountDeleteWithEntries;

  /// No description provided for @accountDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除此账户？'**
  String get accountDeleteTitle;

  /// No description provided for @accountDeleteMessage.
  ///
  /// In zh, this message translates to:
  /// **'账户「{name}」删除后无法恢复。'**
  String accountDeleteMessage(String name);

  /// No description provided for @accountRecurringRulesDisabled.
  ///
  /// In zh, this message translates to:
  /// **'已停用 {count} 条引用该账户的周期记账并清空其账户，请前往复查'**
  String accountRecurringRulesDisabled(int count);

  /// No description provided for @tagCreateTitle.
  ///
  /// In zh, this message translates to:
  /// **'新建标签'**
  String get tagCreateTitle;

  /// No description provided for @tagNameLabel.
  ///
  /// In zh, this message translates to:
  /// **'标签名称'**
  String get tagNameLabel;

  /// No description provided for @entryTypeExpense.
  ///
  /// In zh, this message translates to:
  /// **'支出'**
  String get entryTypeExpense;

  /// No description provided for @entryTypeIncome.
  ///
  /// In zh, this message translates to:
  /// **'收入'**
  String get entryTypeIncome;

  /// No description provided for @entryTypeTransfer.
  ///
  /// In zh, this message translates to:
  /// **'转账'**
  String get entryTypeTransfer;

  /// No description provided for @entryTypeRefund.
  ///
  /// In zh, this message translates to:
  /// **'退款'**
  String get entryTypeRefund;

  /// No description provided for @themeSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In zh, this message translates to:
  /// **'浅色'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In zh, this message translates to:
  /// **'深色'**
  String get themeDark;

  /// No description provided for @accountTypeOnlinePayment.
  ///
  /// In zh, this message translates to:
  /// **'网络支付'**
  String get accountTypeOnlinePayment;

  /// No description provided for @accountTypeCreditAccount.
  ///
  /// In zh, this message translates to:
  /// **'信用账户'**
  String get accountTypeCreditAccount;

  /// No description provided for @accountTypeCreditCard.
  ///
  /// In zh, this message translates to:
  /// **'信用卡'**
  String get accountTypeCreditCard;

  /// No description provided for @accountTypeDebitCard.
  ///
  /// In zh, this message translates to:
  /// **'储蓄卡'**
  String get accountTypeDebitCard;

  /// No description provided for @accountTypeInvestment.
  ///
  /// In zh, this message translates to:
  /// **'投资账户'**
  String get accountTypeInvestment;

  /// No description provided for @accountTypeCash.
  ///
  /// In zh, this message translates to:
  /// **'现金'**
  String get accountTypeCash;

  /// No description provided for @accountTypeBasicHint.
  ///
  /// In zh, this message translates to:
  /// **'基础余额账户'**
  String get accountTypeBasicHint;

  /// No description provided for @accountTypeCardHint.
  ///
  /// In zh, this message translates to:
  /// **'支持卡号与后四位'**
  String get accountTypeCardHint;

  /// No description provided for @accountTypeCreditHint.
  ///
  /// In zh, this message translates to:
  /// **'支持额度、账单日与还款'**
  String get accountTypeCreditHint;

  /// No description provided for @accountTypeCardCreditHint.
  ///
  /// In zh, this message translates to:
  /// **'支持卡号、额度、账单日与还款'**
  String get accountTypeCardCreditHint;

  /// No description provided for @assetViewGroup.
  ///
  /// In zh, this message translates to:
  /// **'分类视图'**
  String get assetViewGroup;

  /// No description provided for @assetViewType.
  ///
  /// In zh, this message translates to:
  /// **'类型视图'**
  String get assetViewType;

  /// No description provided for @assetViewToggleToType.
  ///
  /// In zh, this message translates to:
  /// **'切换为类型视图'**
  String get assetViewToggleToType;

  /// No description provided for @assetViewToggleToGroup.
  ///
  /// In zh, this message translates to:
  /// **'切换为分类视图'**
  String get assetViewToggleToGroup;

  /// No description provided for @recurringDaily.
  ///
  /// In zh, this message translates to:
  /// **'每天'**
  String get recurringDaily;

  /// No description provided for @recurringWeekly.
  ///
  /// In zh, this message translates to:
  /// **'每周'**
  String get recurringWeekly;

  /// No description provided for @recurringMonthly.
  ///
  /// In zh, this message translates to:
  /// **'每月'**
  String get recurringMonthly;

  /// No description provided for @recurringYearly.
  ///
  /// In zh, this message translates to:
  /// **'每年'**
  String get recurringYearly;

  /// No description provided for @genderUnset.
  ///
  /// In zh, this message translates to:
  /// **'不设置'**
  String get genderUnset;

  /// No description provided for @genderMale.
  ///
  /// In zh, this message translates to:
  /// **'男'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In zh, this message translates to:
  /// **'女'**
  String get genderFemale;

  /// No description provided for @panelTrendLabel.
  ///
  /// In zh, this message translates to:
  /// **'支出走势'**
  String get panelTrendLabel;

  /// No description provided for @panelTrendDesc.
  ///
  /// In zh, this message translates to:
  /// **'可自定义展示的数据与走势曲线'**
  String get panelTrendDesc;

  /// No description provided for @trendCustomizeTitle.
  ///
  /// In zh, this message translates to:
  /// **'自定义走势卡片'**
  String get trendCustomizeTitle;

  /// No description provided for @trendCustomizeEntry.
  ///
  /// In zh, this message translates to:
  /// **'自定义'**
  String get trendCustomizeEntry;

  /// No description provided for @trendCustomizeDisplayData.
  ///
  /// In zh, this message translates to:
  /// **'展示数据'**
  String get trendCustomizeDisplayData;

  /// No description provided for @trendCustomizeChart.
  ///
  /// In zh, this message translates to:
  /// **'曲线'**
  String get trendCustomizeChart;

  /// No description provided for @trendCustomizeTitleField.
  ///
  /// In zh, this message translates to:
  /// **'卡片标题'**
  String get trendCustomizeTitleField;

  /// No description provided for @trendCustomizeTitleHint.
  ///
  /// In zh, this message translates to:
  /// **'留空则显示「概览」'**
  String get trendCustomizeTitleHint;

  /// No description provided for @trendDefaultTitle.
  ///
  /// In zh, this message translates to:
  /// **'概览'**
  String get trendDefaultTitle;

  /// No description provided for @trendSlotBig.
  ///
  /// In zh, this message translates to:
  /// **'大数字'**
  String get trendSlotBig;

  /// No description provided for @trendSlotPill.
  ///
  /// In zh, this message translates to:
  /// **'结余位'**
  String get trendSlotPill;

  /// No description provided for @trendSlotCard1.
  ///
  /// In zh, this message translates to:
  /// **'小卡片 1'**
  String get trendSlotCard1;

  /// No description provided for @trendSlotCard2.
  ///
  /// In zh, this message translates to:
  /// **'小卡片 2'**
  String get trendSlotCard2;

  /// No description provided for @trendSlotCard3.
  ///
  /// In zh, this message translates to:
  /// **'小卡片 3'**
  String get trendSlotCard3;

  /// No description provided for @trendSlotChart.
  ///
  /// In zh, this message translates to:
  /// **'曲线数据'**
  String get trendSlotChart;

  /// No description provided for @trendResetTitle.
  ///
  /// In zh, this message translates to:
  /// **'恢复默认走势卡片？'**
  String get trendResetTitle;

  /// No description provided for @trendResetMessage.
  ///
  /// In zh, this message translates to:
  /// **'会把卡片标题与各处展示的数据恢复为默认。'**
  String get trendResetMessage;

  /// No description provided for @trendResetConfirm.
  ///
  /// In zh, this message translates to:
  /// **'恢复默认'**
  String get trendResetConfirm;

  /// No description provided for @pickMetricTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择展示数据'**
  String get pickMetricTitle;

  /// No description provided for @pickChartSeriesTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择曲线数据'**
  String get pickChartSeriesTitle;

  /// No description provided for @metricSeriesNet.
  ///
  /// In zh, this message translates to:
  /// **'结余'**
  String get metricSeriesNet;

  /// No description provided for @metricGroupMonth.
  ///
  /// In zh, this message translates to:
  /// **'本月'**
  String get metricGroupMonth;

  /// No description provided for @metricGroupToday.
  ///
  /// In zh, this message translates to:
  /// **'今日'**
  String get metricGroupToday;

  /// No description provided for @metricGroupWeek.
  ///
  /// In zh, this message translates to:
  /// **'本周'**
  String get metricGroupWeek;

  /// No description provided for @metricGroupYear.
  ///
  /// In zh, this message translates to:
  /// **'本年'**
  String get metricGroupYear;

  /// No description provided for @metricGroupTotal.
  ///
  /// In zh, this message translates to:
  /// **'总额'**
  String get metricGroupTotal;

  /// No description provided for @metricGroupAssets.
  ///
  /// In zh, this message translates to:
  /// **'资产'**
  String get metricGroupAssets;

  /// No description provided for @metricGroupReimburse.
  ///
  /// In zh, this message translates to:
  /// **'报销'**
  String get metricGroupReimburse;

  /// No description provided for @metricMonthExpense.
  ///
  /// In zh, this message translates to:
  /// **'本月支出'**
  String get metricMonthExpense;

  /// No description provided for @metricMonthIncome.
  ///
  /// In zh, this message translates to:
  /// **'本月收入'**
  String get metricMonthIncome;

  /// No description provided for @metricMonthNet.
  ///
  /// In zh, this message translates to:
  /// **'本月结余'**
  String get metricMonthNet;

  /// No description provided for @metricDailyAvgExpense.
  ///
  /// In zh, this message translates to:
  /// **'日均消费'**
  String get metricDailyAvgExpense;

  /// No description provided for @metricDailyAvgIncome.
  ///
  /// In zh, this message translates to:
  /// **'日均收入'**
  String get metricDailyAvgIncome;

  /// No description provided for @metricTodayExpense.
  ///
  /// In zh, this message translates to:
  /// **'今日支出'**
  String get metricTodayExpense;

  /// No description provided for @metricTodayIncome.
  ///
  /// In zh, this message translates to:
  /// **'今日收入'**
  String get metricTodayIncome;

  /// No description provided for @metricTodayNet.
  ///
  /// In zh, this message translates to:
  /// **'今日结余'**
  String get metricTodayNet;

  /// No description provided for @metricWeekExpense.
  ///
  /// In zh, this message translates to:
  /// **'本周支出'**
  String get metricWeekExpense;

  /// No description provided for @metricWeekIncome.
  ///
  /// In zh, this message translates to:
  /// **'本周收入'**
  String get metricWeekIncome;

  /// No description provided for @metricWeekNet.
  ///
  /// In zh, this message translates to:
  /// **'本周结余'**
  String get metricWeekNet;

  /// No description provided for @metricYearExpense.
  ///
  /// In zh, this message translates to:
  /// **'本年支出'**
  String get metricYearExpense;

  /// No description provided for @metricYearIncome.
  ///
  /// In zh, this message translates to:
  /// **'本年收入'**
  String get metricYearIncome;

  /// No description provided for @metricTotalExpense.
  ///
  /// In zh, this message translates to:
  /// **'总支出'**
  String get metricTotalExpense;

  /// No description provided for @metricTotalIncome.
  ///
  /// In zh, this message translates to:
  /// **'总收入'**
  String get metricTotalIncome;

  /// No description provided for @metricTotalNet.
  ///
  /// In zh, this message translates to:
  /// **'总结余'**
  String get metricTotalNet;

  /// No description provided for @metricTotalAssets.
  ///
  /// In zh, this message translates to:
  /// **'总资产'**
  String get metricTotalAssets;

  /// No description provided for @metricTotalLiabilities.
  ///
  /// In zh, this message translates to:
  /// **'负债'**
  String get metricTotalLiabilities;

  /// No description provided for @metricNetAssets.
  ///
  /// In zh, this message translates to:
  /// **'净资产'**
  String get metricNetAssets;

  /// No description provided for @metricReimbursablePending.
  ///
  /// In zh, this message translates to:
  /// **'待报销'**
  String get metricReimbursablePending;

  /// No description provided for @metricReimbursed.
  ///
  /// In zh, this message translates to:
  /// **'已到账'**
  String get metricReimbursed;

  /// No description provided for @panelRecentLabel.
  ///
  /// In zh, this message translates to:
  /// **'最近交易'**
  String get panelRecentLabel;

  /// No description provided for @panelRecentDesc.
  ///
  /// In zh, this message translates to:
  /// **'展示最近 5 条交易记录'**
  String get panelRecentDesc;

  /// No description provided for @panelBudgetLabel.
  ///
  /// In zh, this message translates to:
  /// **'月度预算'**
  String get panelBudgetLabel;

  /// No description provided for @panelBudgetDesc.
  ///
  /// In zh, this message translates to:
  /// **'本月预算进度与分类超支提醒'**
  String get panelBudgetDesc;

  /// No description provided for @panelCalendarDesc.
  ///
  /// In zh, this message translates to:
  /// **'按日历查看每天的收支情况'**
  String get panelCalendarDesc;

  /// No description provided for @panelBudgetExecutionLabel.
  ///
  /// In zh, this message translates to:
  /// **'预算执行'**
  String get panelBudgetExecutionLabel;

  /// No description provided for @panelBudgetExecutionDesc.
  ///
  /// In zh, this message translates to:
  /// **'本月预算、支出与分类预算执行情况'**
  String get panelBudgetExecutionDesc;

  /// No description provided for @panelCategoryRingLabel.
  ///
  /// In zh, this message translates to:
  /// **'分类统计'**
  String get panelCategoryRingLabel;

  /// No description provided for @panelCategoryRingDesc.
  ///
  /// In zh, this message translates to:
  /// **'本月支出分类占比环形图'**
  String get panelCategoryRingDesc;

  /// No description provided for @panelCategoryRankLabel.
  ///
  /// In zh, this message translates to:
  /// **'分类明细'**
  String get panelCategoryRankLabel;

  /// No description provided for @panelCategoryRankDesc.
  ///
  /// In zh, this message translates to:
  /// **'本月支出分类排行与占比'**
  String get panelCategoryRankDesc;

  /// No description provided for @panelTagStatsLabel.
  ///
  /// In zh, this message translates to:
  /// **'标签统计'**
  String get panelTagStatsLabel;

  /// No description provided for @panelTagStatsDesc.
  ///
  /// In zh, this message translates to:
  /// **'本月各标签的支出金额与占比'**
  String get panelTagStatsDesc;

  /// No description provided for @panelDailyTrendLabel.
  ///
  /// In zh, this message translates to:
  /// **'日趋势'**
  String get panelDailyTrendLabel;

  /// No description provided for @panelDailyTrendDesc.
  ///
  /// In zh, this message translates to:
  /// **'近 7 天每日支出趋势'**
  String get panelDailyTrendDesc;

  /// No description provided for @panelMonthlyStructureDesc.
  ///
  /// In zh, this message translates to:
  /// **'今年每月支出结构柱状图'**
  String get panelMonthlyStructureDesc;

  /// 面板管理入口:开启数量
  ///
  /// In zh, this message translates to:
  /// **'{count}个{page}面板'**
  String panelCountLabel(int count, String page);

  /// No description provided for @panelPageTitle.
  ///
  /// In zh, this message translates to:
  /// **'{page}面板'**
  String panelPageTitle(String page);

  /// No description provided for @panelSortHint.
  ///
  /// In zh, this message translates to:
  /// **'拖动手柄调整顺序'**
  String get panelSortHint;

  /// No description provided for @panelToggleHint.
  ///
  /// In zh, this message translates to:
  /// **'开关与排序'**
  String get panelToggleHint;

  /// No description provided for @panelSortDone.
  ///
  /// In zh, this message translates to:
  /// **'完成排序'**
  String get panelSortDone;

  /// No description provided for @panelSortStart.
  ///
  /// In zh, this message translates to:
  /// **'排序面板'**
  String get panelSortStart;

  /// No description provided for @panelResetTitle.
  ///
  /// In zh, this message translates to:
  /// **'恢复默认{page}面板？'**
  String panelResetTitle(String page);

  /// No description provided for @panelResetMessage.
  ///
  /// In zh, this message translates to:
  /// **'将恢复默认顺序并开启全部面板。'**
  String get panelResetMessage;

  /// No description provided for @panelResetConfirm.
  ///
  /// In zh, this message translates to:
  /// **'恢复默认'**
  String get panelResetConfirm;

  /// No description provided for @panelKeepOneMessage.
  ///
  /// In zh, this message translates to:
  /// **'至少保留一个开启的{page}面板'**
  String panelKeepOneMessage(String page);

  /// No description provided for @iconLabelCategory.
  ///
  /// In zh, this message translates to:
  /// **'分类'**
  String get iconLabelCategory;

  /// No description provided for @iconLabelDining.
  ///
  /// In zh, this message translates to:
  /// **'餐饮'**
  String get iconLabelDining;

  /// No description provided for @iconLabelTransport.
  ///
  /// In zh, this message translates to:
  /// **'交通'**
  String get iconLabelTransport;

  /// No description provided for @iconLabelShopping.
  ///
  /// In zh, this message translates to:
  /// **'购物'**
  String get iconLabelShopping;

  /// No description provided for @iconLabelHousing.
  ///
  /// In zh, this message translates to:
  /// **'居住'**
  String get iconLabelHousing;

  /// No description provided for @iconLabelEntertainment.
  ///
  /// In zh, this message translates to:
  /// **'娱乐'**
  String get iconLabelEntertainment;

  /// No description provided for @iconLabelMedical.
  ///
  /// In zh, this message translates to:
  /// **'医疗'**
  String get iconLabelMedical;

  /// No description provided for @iconLabelSalary.
  ///
  /// In zh, this message translates to:
  /// **'收入'**
  String get iconLabelSalary;

  /// No description provided for @iconLabelInterest.
  ///
  /// In zh, this message translates to:
  /// **'利息'**
  String get iconLabelInterest;

  /// No description provided for @iconLabelBonus.
  ///
  /// In zh, this message translates to:
  /// **'奖励'**
  String get iconLabelBonus;

  /// No description provided for @iconLabelWork.
  ///
  /// In zh, this message translates to:
  /// **'工作'**
  String get iconLabelWork;

  /// No description provided for @iconLabelTransferOut.
  ///
  /// In zh, this message translates to:
  /// **'转出'**
  String get iconLabelTransferOut;

  /// No description provided for @iconLabelTransferIn.
  ///
  /// In zh, this message translates to:
  /// **'转入'**
  String get iconLabelTransferIn;

  /// No description provided for @iconLabelRepayment.
  ///
  /// In zh, this message translates to:
  /// **'还款'**
  String get iconLabelRepayment;

  /// No description provided for @iconLabelAdjust.
  ///
  /// In zh, this message translates to:
  /// **'调整'**
  String get iconLabelAdjust;

  /// No description provided for @iconLabelCredit.
  ///
  /// In zh, this message translates to:
  /// **'信用'**
  String get iconLabelCredit;

  /// No description provided for @iconLabelBank.
  ///
  /// In zh, this message translates to:
  /// **'银行'**
  String get iconLabelBank;

  /// No description provided for @iconLabelCash.
  ///
  /// In zh, this message translates to:
  /// **'现金'**
  String get iconLabelCash;

  /// No description provided for @iconLabelInvestment.
  ///
  /// In zh, this message translates to:
  /// **'投资'**
  String get iconLabelInvestment;

  /// No description provided for @iconLabelSavings.
  ///
  /// In zh, this message translates to:
  /// **'储蓄'**
  String get iconLabelSavings;

  /// No description provided for @iconLabelCard.
  ///
  /// In zh, this message translates to:
  /// **'卡片'**
  String get iconLabelCard;

  /// No description provided for @iconLabelWallet.
  ///
  /// In zh, this message translates to:
  /// **'钱包'**
  String get iconLabelWallet;

  /// No description provided for @iconGroupCredit.
  ///
  /// In zh, this message translates to:
  /// **'信用账户'**
  String get iconGroupCredit;

  /// No description provided for @iconGroupPayment.
  ///
  /// In zh, this message translates to:
  /// **'支付平台'**
  String get iconGroupPayment;

  /// No description provided for @iconGroupInvestment.
  ///
  /// In zh, this message translates to:
  /// **'投资理财'**
  String get iconGroupInvestment;

  /// No description provided for @iconGroupCard.
  ///
  /// In zh, this message translates to:
  /// **'卡组织'**
  String get iconGroupCard;

  /// No description provided for @iconGroupDigital.
  ///
  /// In zh, this message translates to:
  /// **'跨境与数字账户'**
  String get iconGroupDigital;

  /// No description provided for @iconGroupBank.
  ///
  /// In zh, this message translates to:
  /// **'银行'**
  String get iconGroupBank;

  /// 调整余额时自动生成交易的备注
  ///
  /// In zh, this message translates to:
  /// **'余额调整'**
  String get balanceAdjustNote;

  /// No description provided for @commonNone.
  ///
  /// In zh, this message translates to:
  /// **'暂无'**
  String get commonNone;

  /// No description provided for @commonDone.
  ///
  /// In zh, this message translates to:
  /// **'完成'**
  String get commonDone;

  /// No description provided for @homeNoEntriesTitle.
  ///
  /// In zh, this message translates to:
  /// **'还没有交易'**
  String get homeNoEntriesTitle;

  /// No description provided for @homeNoEntriesDesc.
  ///
  /// In zh, this message translates to:
  /// **'点击右下角加号开始第一笔记账。'**
  String get homeNoEntriesDesc;

  /// No description provided for @trendNet.
  ///
  /// In zh, this message translates to:
  /// **'结余 {amount}'**
  String trendNet(String amount);

  /// No description provided for @homeDaysTracked.
  ///
  /// In zh, this message translates to:
  /// **'记账日'**
  String get homeDaysTracked;

  /// No description provided for @daysCount.
  ///
  /// In zh, this message translates to:
  /// **'{count}天'**
  String daysCount(int count);

  /// No description provided for @homeDailyAvgExpense.
  ///
  /// In zh, this message translates to:
  /// **'日均支出'**
  String get homeDailyAvgExpense;

  /// 图表气泡等处的「几月几日」短日期
  ///
  /// In zh, this message translates to:
  /// **'{date}'**
  String dateMonthDay(DateTime date);

  /// 首页预算卡标题(某月预算)
  ///
  /// In zh, this message translates to:
  /// **'{month}预算'**
  String monthBudgetTitle(DateTime month);

  /// No description provided for @budgetRemaining.
  ///
  /// In zh, this message translates to:
  /// **'剩余'**
  String get budgetRemaining;

  /// No description provided for @budgetDailyRemaining.
  ///
  /// In zh, this message translates to:
  /// **'剩余日均'**
  String get budgetDailyRemaining;

  /// No description provided for @budgetTotalLabel.
  ///
  /// In zh, this message translates to:
  /// **'预算 {amount}'**
  String budgetTotalLabel(String amount);

  /// No description provided for @incomeExpenseTitle.
  ///
  /// In zh, this message translates to:
  /// **'收支统计'**
  String get incomeExpenseTitle;

  /// No description provided for @homeNoStatsTitle.
  ///
  /// In zh, this message translates to:
  /// **'暂无统计'**
  String get homeNoStatsTitle;

  /// No description provided for @homeNoStatsDesc.
  ///
  /// In zh, this message translates to:
  /// **'当前月份没有对应记录。'**
  String get homeNoStatsDesc;

  /// No description provided for @statTypeTitle.
  ///
  /// In zh, this message translates to:
  /// **'统计类型'**
  String get statTypeTitle;

  /// No description provided for @statPeriodWeek.
  ///
  /// In zh, this message translates to:
  /// **'周'**
  String get statPeriodWeek;

  /// No description provided for @statPeriodMonth.
  ///
  /// In zh, this message translates to:
  /// **'月'**
  String get statPeriodMonth;

  /// No description provided for @statPeriodQuarter.
  ///
  /// In zh, this message translates to:
  /// **'季'**
  String get statPeriodQuarter;

  /// No description provided for @statPeriodYear.
  ///
  /// In zh, this message translates to:
  /// **'年'**
  String get statPeriodYear;

  /// No description provided for @statQuarterRange.
  ///
  /// In zh, this message translates to:
  /// **'{year}年第{quarter}季度'**
  String statQuarterRange(int year, int quarter);

  /// No description provided for @budgetCatOver.
  ///
  /// In zh, this message translates to:
  /// **'{category}超出 {amount}'**
  String budgetCatOver(String category, String amount);

  /// No description provided for @budgetCatUsed.
  ///
  /// In zh, this message translates to:
  /// **'{category}已用 {percent}%'**
  String budgetCatUsed(String category, String percent);

  /// No description provided for @entriesCount.
  ///
  /// In zh, this message translates to:
  /// **'{count}笔'**
  String entriesCount(int count);

  /// No description provided for @categoryAll.
  ///
  /// In zh, this message translates to:
  /// **'全部分类'**
  String get categoryAll;

  /// No description provided for @tagPickerTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择标签'**
  String get tagPickerTitle;

  /// No description provided for @coverBlueCity.
  ///
  /// In zh, this message translates to:
  /// **'蓝色城市'**
  String get coverBlueCity;

  /// No description provided for @coverAurora.
  ///
  /// In zh, this message translates to:
  /// **'极光夜色'**
  String get coverAurora;

  /// No description provided for @coverFinanceOffice.
  ///
  /// In zh, this message translates to:
  /// **'金融办公'**
  String get coverFinanceOffice;

  /// No description provided for @coverDeepBlue.
  ///
  /// In zh, this message translates to:
  /// **'深蓝渐层'**
  String get coverDeepBlue;

  /// No description provided for @assetsUngrouped.
  ///
  /// In zh, this message translates to:
  /// **'未分组'**
  String get assetsUngrouped;

  /// No description provided for @netAssets.
  ///
  /// In zh, this message translates to:
  /// **'净资产'**
  String get netAssets;

  /// No description provided for @assetsActions.
  ///
  /// In zh, this message translates to:
  /// **'资产操作'**
  String get assetsActions;

  /// No description provided for @assetsChangeCover.
  ///
  /// In zh, this message translates to:
  /// **'更换资产卡片背景'**
  String get assetsChangeCover;

  /// No description provided for @assetsAmount.
  ///
  /// In zh, this message translates to:
  /// **'总资产 {amount}'**
  String assetsAmount(String amount);

  /// No description provided for @liabilitiesAmount.
  ///
  /// In zh, this message translates to:
  /// **'负债 {amount}'**
  String liabilitiesAmount(String amount);

  /// No description provided for @netAssetsAmount.
  ///
  /// In zh, this message translates to:
  /// **'净资产 {amount}'**
  String netAssetsAmount(String amount);

  /// 按月份序号的短月份标签(图表气泡/坐标)
  ///
  /// In zh, this message translates to:
  /// **'{month}月'**
  String monthNumber(int month);

  /// No description provided for @assetsEmptyTitle.
  ///
  /// In zh, this message translates to:
  /// **'还没有资产账户'**
  String get assetsEmptyTitle;

  /// No description provided for @assetsEmptyDesc.
  ///
  /// In zh, this message translates to:
  /// **'请先点击右上角添加资产，之后可以在这里按类型或分组查看资产。'**
  String get assetsEmptyDesc;

  /// No description provided for @assetsEmptyAddAction.
  ///
  /// In zh, this message translates to:
  /// **'添加第一个账户'**
  String get assetsEmptyAddAction;

  /// No description provided for @assetsSortHint.
  ///
  /// In zh, this message translates to:
  /// **'拖动右侧手柄调整分组顺序'**
  String get assetsSortHint;

  /// No description provided for @hiddenAccountsCount.
  ///
  /// In zh, this message translates to:
  /// **'{count}个隐藏账户'**
  String hiddenAccountsCount(int count);

  /// No description provided for @assetsCoverTitle.
  ///
  /// In zh, this message translates to:
  /// **'资产卡片背景'**
  String get assetsCoverTitle;

  /// No description provided for @assetDisplaySettingsTitle.
  ///
  /// In zh, this message translates to:
  /// **'资产显示设置'**
  String get assetDisplaySettingsTitle;

  /// No description provided for @assetViewModeLabel.
  ///
  /// In zh, this message translates to:
  /// **'账户分区方式'**
  String get assetViewModeLabel;

  /// No description provided for @assetOrderHint.
  ///
  /// In zh, this message translates to:
  /// **'拖动分区手柄或长按账户调整顺序'**
  String get assetOrderHint;

  /// No description provided for @coverUseOnline.
  ///
  /// In zh, this message translates to:
  /// **'使用线上图片'**
  String get coverUseOnline;

  /// No description provided for @coverEnterUrl.
  ///
  /// In zh, this message translates to:
  /// **'输入图片链接'**
  String get coverEnterUrl;

  /// No description provided for @coverPickLocal.
  ///
  /// In zh, this message translates to:
  /// **'选择本地图片'**
  String get coverPickLocal;

  /// No description provided for @coverClear.
  ///
  /// In zh, this message translates to:
  /// **'清除背景图片'**
  String get coverClear;

  /// No description provided for @coverPickOnlineTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择线上图片'**
  String get coverPickOnlineTitle;

  /// No description provided for @coverCustomTitle.
  ///
  /// In zh, this message translates to:
  /// **'自定义图片'**
  String get coverCustomTitle;

  /// No description provided for @coverUrlLabel.
  ///
  /// In zh, this message translates to:
  /// **'图片链接'**
  String get coverUrlLabel;

  /// No description provided for @coverCropTitle.
  ///
  /// In zh, this message translates to:
  /// **'裁剪资产背景'**
  String get coverCropTitle;

  /// No description provided for @coverGenerating.
  ///
  /// In zh, this message translates to:
  /// **'正在生成背景图…'**
  String get coverGenerating;

  /// No description provided for @accountAdd.
  ///
  /// In zh, this message translates to:
  /// **'添加账户'**
  String get accountAdd;

  /// No description provided for @groupManage.
  ///
  /// In zh, this message translates to:
  /// **'管理分组'**
  String get groupManage;

  /// No description provided for @sectionSort.
  ///
  /// In zh, this message translates to:
  /// **'排序分组'**
  String get sectionSort;

  /// No description provided for @sectionSortNeedTwo.
  ///
  /// In zh, this message translates to:
  /// **'至少有 2 个分组才能排序'**
  String get sectionSortNeedTwo;

  /// No description provided for @sortLabel.
  ///
  /// In zh, this message translates to:
  /// **'排序'**
  String get sortLabel;

  /// No description provided for @hiddenAccountsTitle.
  ///
  /// In zh, this message translates to:
  /// **'隐藏账户'**
  String get hiddenAccountsTitle;

  /// No description provided for @hiddenAccountsEmptyTitle.
  ///
  /// In zh, this message translates to:
  /// **'暂无隐藏账户'**
  String get hiddenAccountsEmptyTitle;

  /// No description provided for @hiddenAccountsEmptyDesc.
  ///
  /// In zh, this message translates to:
  /// **'隐藏账户会在这里集中展示。'**
  String get hiddenAccountsEmptyDesc;

  /// No description provided for @accountGroupsTitle.
  ///
  /// In zh, this message translates to:
  /// **'账户分组'**
  String get accountGroupsTitle;

  /// No description provided for @groupAdd.
  ///
  /// In zh, this message translates to:
  /// **'新增分组'**
  String get groupAdd;

  /// No description provided for @groupsEmptyTitle.
  ///
  /// In zh, this message translates to:
  /// **'还没有账户分组'**
  String get groupsEmptyTitle;

  /// No description provided for @groupsEmptyDesc.
  ///
  /// In zh, this message translates to:
  /// **'点击右上角加号创建分组，用来整理不同账户。'**
  String get groupsEmptyDesc;

  /// No description provided for @accountsCount.
  ///
  /// In zh, this message translates to:
  /// **'{count}个账户'**
  String accountsCount(int count);

  /// No description provided for @commonRename.
  ///
  /// In zh, this message translates to:
  /// **'重命名'**
  String get commonRename;

  /// No description provided for @commonIcon.
  ///
  /// In zh, this message translates to:
  /// **'图标'**
  String get commonIcon;

  /// No description provided for @groupRenameTitle.
  ///
  /// In zh, this message translates to:
  /// **'重命名分组'**
  String get groupRenameTitle;

  /// No description provided for @groupNameLabel.
  ///
  /// In zh, this message translates to:
  /// **'分组名称'**
  String get groupNameLabel;

  /// No description provided for @groupDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除分组'**
  String get groupDeleteTitle;

  /// No description provided for @groupDeleteMessage.
  ///
  /// In zh, this message translates to:
  /// **'确定删除“{name}”分组吗？'**
  String groupDeleteMessage(String name);

  /// No description provided for @groupDeleteInUseMessage.
  ///
  /// In zh, this message translates to:
  /// **'删除“{name}”分组后，其中 {count} 个账户将移到“未分组”。账户和交易不会被删除。'**
  String groupDeleteInUseMessage(String name, int count);

  /// No description provided for @accountIconLabel.
  ///
  /// In zh, this message translates to:
  /// **'账户图标'**
  String get accountIconLabel;

  /// No description provided for @accountSaveTooltip.
  ///
  /// In zh, this message translates to:
  /// **'保存账户'**
  String get accountSaveTooltip;

  /// No description provided for @accountTypeLabel.
  ///
  /// In zh, this message translates to:
  /// **'账户类型'**
  String get accountTypeLabel;

  /// No description provided for @accountNameLabel.
  ///
  /// In zh, this message translates to:
  /// **'账户名称'**
  String get accountNameLabel;

  /// No description provided for @accountNameRequired.
  ///
  /// In zh, this message translates to:
  /// **'账户名称必填'**
  String get accountNameRequired;

  /// No description provided for @cardLast4Label.
  ///
  /// In zh, this message translates to:
  /// **'卡号后四位'**
  String get cardLast4Label;

  /// No description provided for @cardLast4Invalid.
  ///
  /// In zh, this message translates to:
  /// **'请输入 1-4 位数字'**
  String get cardLast4Invalid;

  /// No description provided for @cardLabel.
  ///
  /// In zh, this message translates to:
  /// **'卡号'**
  String get cardLabel;

  /// No description provided for @cardNumberLabel.
  ///
  /// In zh, this message translates to:
  /// **'完整卡号（选填）'**
  String get cardNumberLabel;

  /// No description provided for @cardNumberTitle.
  ///
  /// In zh, this message translates to:
  /// **'完整卡号'**
  String get cardNumberTitle;

  /// No description provided for @cardLast4Follow.
  ///
  /// In zh, this message translates to:
  /// **'跟随卡号'**
  String get cardLast4Follow;

  /// No description provided for @cardCopyTooltip.
  ///
  /// In zh, this message translates to:
  /// **'复制卡号'**
  String get cardCopyTooltip;

  /// No description provided for @copiedToClipboard.
  ///
  /// In zh, this message translates to:
  /// **'已复制到剪贴板'**
  String get copiedToClipboard;

  /// No description provided for @accountSectionBasic.
  ///
  /// In zh, this message translates to:
  /// **'基本信息'**
  String get accountSectionBasic;

  /// No description provided for @accountSectionCard.
  ///
  /// In zh, this message translates to:
  /// **'卡片信息'**
  String get accountSectionCard;

  /// No description provided for @accountSectionCredit.
  ///
  /// In zh, this message translates to:
  /// **'信用'**
  String get accountSectionCredit;

  /// No description provided for @accountSectionDisplay.
  ///
  /// In zh, this message translates to:
  /// **'展示与记账'**
  String get accountSectionDisplay;

  /// No description provided for @accountSectionDanger.
  ///
  /// In zh, this message translates to:
  /// **'危险操作'**
  String get accountSectionDanger;

  /// No description provided for @accountBalanceLabel.
  ///
  /// In zh, this message translates to:
  /// **'账户余额'**
  String get accountBalanceLabel;

  /// No description provided for @accountBalanceHint.
  ///
  /// In zh, this message translates to:
  /// **'不填默认为 0'**
  String get accountBalanceHint;

  /// No description provided for @accountNoteLabel.
  ///
  /// In zh, this message translates to:
  /// **'账户备注'**
  String get accountNoteLabel;

  /// No description provided for @accountGroupLabel.
  ///
  /// In zh, this message translates to:
  /// **'账户分组'**
  String get accountGroupLabel;

  /// No description provided for @accountTypePickerTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择账户类型'**
  String get accountTypePickerTitle;

  /// No description provided for @accountGroupPickerTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择账户分组'**
  String get accountGroupPickerTitle;

  /// No description provided for @balanceAdjustTooltip.
  ///
  /// In zh, this message translates to:
  /// **'调整余额'**
  String get balanceAdjustTooltip;

  /// No description provided for @currentBalance.
  ///
  /// In zh, this message translates to:
  /// **'当前余额'**
  String get currentBalance;

  /// No description provided for @balanceTrend.
  ///
  /// In zh, this message translates to:
  /// **'余额趋势'**
  String get balanceTrend;

  /// No description provided for @dayShort.
  ///
  /// In zh, this message translates to:
  /// **'日'**
  String get dayShort;

  /// No description provided for @monthShort.
  ///
  /// In zh, this message translates to:
  /// **'月'**
  String get monthShort;

  /// No description provided for @balanceAmount.
  ///
  /// In zh, this message translates to:
  /// **'余额 {amount}'**
  String balanceAmount(String amount);

  /// No description provided for @viewReport.
  ///
  /// In zh, this message translates to:
  /// **'查看报告'**
  String get viewReport;

  /// No description provided for @addEntryTooltip.
  ///
  /// In zh, this message translates to:
  /// **'记一笔'**
  String get addEntryTooltip;

  /// No description provided for @noEntriesTitle.
  ///
  /// In zh, this message translates to:
  /// **'暂无交易'**
  String get noEntriesTitle;

  /// No description provided for @accountNoEntriesDesc.
  ///
  /// In zh, this message translates to:
  /// **'该账户还没有交易记录。'**
  String get accountNoEntriesDesc;

  /// No description provided for @accountEntriesTitle.
  ///
  /// In zh, this message translates to:
  /// **'{name}交易'**
  String accountEntriesTitle(String name);

  /// No description provided for @allEntries.
  ///
  /// In zh, this message translates to:
  /// **'所有交易'**
  String get allEntries;

  /// No description provided for @includeInAssets.
  ///
  /// In zh, this message translates to:
  /// **'计入资产'**
  String get includeInAssets;

  /// No description provided for @commonType.
  ///
  /// In zh, this message translates to:
  /// **'类型'**
  String get commonType;

  /// No description provided for @commonName.
  ///
  /// In zh, this message translates to:
  /// **'名称'**
  String get commonName;

  /// No description provided for @notSet.
  ///
  /// In zh, this message translates to:
  /// **'未设置'**
  String get notSet;

  /// No description provided for @clearOption.
  ///
  /// In zh, this message translates to:
  /// **'不设置'**
  String get clearOption;

  /// No description provided for @statementDay.
  ///
  /// In zh, this message translates to:
  /// **'账单日'**
  String get statementDay;

  /// No description provided for @dueDay.
  ///
  /// In zh, this message translates to:
  /// **'还款日'**
  String get dueDay;

  /// No description provided for @creditLimitLabel.
  ///
  /// In zh, this message translates to:
  /// **'信用额度'**
  String get creditLimitLabel;

  /// No description provided for @creditLimitEditTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置信用额度'**
  String get creditLimitEditTitle;

  /// No description provided for @creditUsedLabel.
  ///
  /// In zh, this message translates to:
  /// **'已用'**
  String get creditUsedLabel;

  /// No description provided for @creditAvailableLabel.
  ///
  /// In zh, this message translates to:
  /// **'可用额度'**
  String get creditAvailableLabel;

  /// No description provided for @currentBillLabel.
  ///
  /// In zh, this message translates to:
  /// **'本期账单'**
  String get currentBillLabel;

  /// No description provided for @creditRepayTitle.
  ///
  /// In zh, this message translates to:
  /// **'还款'**
  String get creditRepayTitle;

  /// No description provided for @creditRepayAction.
  ///
  /// In zh, this message translates to:
  /// **'还款'**
  String get creditRepayAction;

  /// No description provided for @creditRepayAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'还款金额'**
  String get creditRepayAmountLabel;

  /// No description provided for @creditRepayFromAccount.
  ///
  /// In zh, this message translates to:
  /// **'扣款账户'**
  String get creditRepayFromAccount;

  /// No description provided for @creditRepayNoAccountLabel.
  ///
  /// In zh, this message translates to:
  /// **'无账户转账还款'**
  String get creditRepayNoAccountLabel;

  /// No description provided for @creditRepayNoAccountHint.
  ///
  /// In zh, this message translates to:
  /// **'只记录信用账户到账金额，不扣减其他账户'**
  String get creditRepayNoAccountHint;

  /// No description provided for @creditRepayDefaultNote.
  ///
  /// In zh, this message translates to:
  /// **'还款'**
  String get creditRepayDefaultNote;

  /// No description provided for @creditRepaySuccess.
  ///
  /// In zh, this message translates to:
  /// **'已记录还款'**
  String get creditRepaySuccess;

  /// No description provided for @balanceAnchorTitle.
  ///
  /// In zh, this message translates to:
  /// **'核准账户余额'**
  String get balanceAnchorTitle;

  /// No description provided for @balanceAnchorAction.
  ///
  /// In zh, this message translates to:
  /// **'余额核准锚点'**
  String get balanceAnchorAction;

  /// No description provided for @balanceAnchorDate.
  ///
  /// In zh, this message translates to:
  /// **'核准时间'**
  String get balanceAnchorDate;

  /// No description provided for @balanceAnchorHint.
  ///
  /// In zh, this message translates to:
  /// **'核准时间之前缺失的消费或还款将不再影响当前余额。这不是一笔交易。'**
  String get balanceAnchorHint;

  /// No description provided for @balanceAnchorSaved.
  ///
  /// In zh, this message translates to:
  /// **'余额已核准'**
  String get balanceAnchorSaved;

  /// No description provided for @balanceAnchorLatest.
  ///
  /// In zh, this message translates to:
  /// **'最近核准：{date} · {amount}'**
  String balanceAnchorLatest(String date, String amount);

  /// No description provided for @billingStatementsTitle.
  ///
  /// In zh, this message translates to:
  /// **'正式账单'**
  String get billingStatementsTitle;

  /// No description provided for @billingStatementsAction.
  ///
  /// In zh, this message translates to:
  /// **'管理正式账单'**
  String get billingStatementsAction;

  /// No description provided for @billingStatementAdd.
  ///
  /// In zh, this message translates to:
  /// **'添加账单'**
  String get billingStatementAdd;

  /// No description provided for @statementAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'应还金额'**
  String get statementAmountLabel;

  /// No description provided for @minimumPaymentLabel.
  ///
  /// In zh, this message translates to:
  /// **'最低还款'**
  String get minimumPaymentLabel;

  /// No description provided for @paidAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'已还金额'**
  String get paidAmountLabel;

  /// No description provided for @statementDateLabel.
  ///
  /// In zh, this message translates to:
  /// **'账单日期'**
  String get statementDateLabel;

  /// No description provided for @statementPeriodLabel.
  ///
  /// In zh, this message translates to:
  /// **'账期'**
  String get statementPeriodLabel;

  /// No description provided for @dueDateLabel.
  ///
  /// In zh, this message translates to:
  /// **'到期日'**
  String get dueDateLabel;

  /// No description provided for @billedOutstandingLabel.
  ///
  /// In zh, this message translates to:
  /// **'已出账待还'**
  String get billedOutstandingLabel;

  /// No description provided for @unbilledAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'当前未出账'**
  String get unbilledAmountLabel;

  /// No description provided for @latestStatementLabel.
  ///
  /// In zh, this message translates to:
  /// **'上期账单'**
  String get latestStatementLabel;

  /// No description provided for @statementPaid.
  ///
  /// In zh, this message translates to:
  /// **'已结清'**
  String get statementPaid;

  /// No description provided for @statementPartiallyPaid.
  ///
  /// In zh, this message translates to:
  /// **'部分还款'**
  String get statementPartiallyPaid;

  /// No description provided for @statementOpen.
  ///
  /// In zh, this message translates to:
  /// **'待还款'**
  String get statementOpen;

  /// No description provided for @statementOverdue.
  ///
  /// In zh, this message translates to:
  /// **'已逾期'**
  String get statementOverdue;

  /// No description provided for @statementDisputed.
  ///
  /// In zh, this message translates to:
  /// **'有争议'**
  String get statementDisputed;

  /// No description provided for @statementRemaining.
  ///
  /// In zh, this message translates to:
  /// **'剩余 {amount}'**
  String statementRemaining(String amount);

  /// No description provided for @repaymentAllocationsTitle.
  ///
  /// In zh, this message translates to:
  /// **'还款记录'**
  String get repaymentAllocationsTitle;

  /// No description provided for @billingStatementsEmpty.
  ///
  /// In zh, this message translates to:
  /// **'还没有正式账单'**
  String get billingStatementsEmpty;

  /// No description provided for @reconciliationSummaryTitle.
  ///
  /// In zh, this message translates to:
  /// **'正式账单核准'**
  String get reconciliationSummaryTitle;

  /// No description provided for @reconciliationSummaryLine.
  ///
  /// In zh, this message translates to:
  /// **'{matched} 笔匹配 · {bankOnly} 笔银行有、本地没有 · {conflicts} 笔金额冲突 · {localOnly} 笔本地有、银行没有'**
  String reconciliationSummaryLine(
    int matched,
    int bankOnly,
    int conflicts,
    int localOnly,
  );

  /// No description provided for @reconciliationDuplicates.
  ///
  /// In zh, this message translates to:
  /// **'另有 {count} 笔已导入来源记录被幂等跳过'**
  String reconciliationDuplicates(int count);

  /// No description provided for @reconciliationSection.
  ///
  /// In zh, this message translates to:
  /// **'交易核准'**
  String get reconciliationSection;

  /// No description provided for @sourceRecordsCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 条来源证据'**
  String sourceRecordsCount(int count);

  /// No description provided for @confirmReconciliationAction.
  ///
  /// In zh, this message translates to:
  /// **'人工确认匹配'**
  String get confirmReconciliationAction;

  /// No description provided for @reconciliationUnverified.
  ///
  /// In zh, this message translates to:
  /// **'未核准'**
  String get reconciliationUnverified;

  /// No description provided for @reconciliationAutoMatched.
  ///
  /// In zh, this message translates to:
  /// **'自动匹配'**
  String get reconciliationAutoMatched;

  /// No description provided for @reconciliationManuallyConfirmed.
  ///
  /// In zh, this message translates to:
  /// **'已人工确认'**
  String get reconciliationManuallyConfirmed;

  /// No description provided for @reconciliationAmountConflict.
  ///
  /// In zh, this message translates to:
  /// **'金额冲突'**
  String get reconciliationAmountConflict;

  /// No description provided for @reconciliationBankOnly.
  ///
  /// In zh, this message translates to:
  /// **'银行有、本地没有'**
  String get reconciliationBankOnly;

  /// No description provided for @reconciliationLocalOnly.
  ///
  /// In zh, this message translates to:
  /// **'本地有、银行没有'**
  String get reconciliationLocalOnly;

  /// No description provided for @monthlyDayLabel.
  ///
  /// In zh, this message translates to:
  /// **'每月 {day} 日'**
  String monthlyDayLabel(int day);

  /// No description provided for @commonCurrency.
  ///
  /// In zh, this message translates to:
  /// **'货币'**
  String get commonCurrency;

  /// No description provided for @currencyCny.
  ///
  /// In zh, this message translates to:
  /// **'人民币'**
  String get currencyCny;

  /// No description provided for @commonNote.
  ///
  /// In zh, this message translates to:
  /// **'备注'**
  String get commonNote;

  /// No description provided for @commonNoneShort.
  ///
  /// In zh, this message translates to:
  /// **'无'**
  String get commonNoneShort;

  /// No description provided for @commonGroup.
  ///
  /// In zh, this message translates to:
  /// **'分组'**
  String get commonGroup;

  /// No description provided for @accountDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除账户'**
  String get accountDelete;

  /// No description provided for @deletableLabel.
  ///
  /// In zh, this message translates to:
  /// **'可删除'**
  String get deletableLabel;

  /// No description provided for @hasEntriesLabel.
  ///
  /// In zh, this message translates to:
  /// **'已有交易'**
  String get hasEntriesLabel;

  /// No description provided for @balanceEditConfirmTitle.
  ///
  /// In zh, this message translates to:
  /// **'是否确认修改余额？'**
  String get balanceEditConfirmTitle;

  /// No description provided for @balanceEditConfirmMessage.
  ///
  /// In zh, this message translates to:
  /// **'将把「{name}」的余额调整为 {amount}。'**
  String balanceEditConfirmMessage(String name, String amount);

  /// No description provided for @balanceEditRecord.
  ///
  /// In zh, this message translates to:
  /// **'计入收支'**
  String get balanceEditRecord;

  /// No description provided for @balanceEditRecordDesc.
  ///
  /// In zh, this message translates to:
  /// **'生成一笔余额调整交易；不勾选则直接修改账户初始余额，不影响收支统计。'**
  String get balanceEditRecordDesc;

  /// No description provided for @accountNameEditTitle.
  ///
  /// In zh, this message translates to:
  /// **'编辑账户名称'**
  String get accountNameEditTitle;

  /// No description provided for @cardLast4EditTitle.
  ///
  /// In zh, this message translates to:
  /// **'编辑卡号后四位'**
  String get cardLast4EditTitle;

  /// No description provided for @pickDueDay.
  ///
  /// In zh, this message translates to:
  /// **'选择还款日'**
  String get pickDueDay;

  /// No description provided for @pickStatementDay.
  ///
  /// In zh, this message translates to:
  /// **'选择账单日'**
  String get pickStatementDay;

  /// No description provided for @accountNoteEditTitle.
  ///
  /// In zh, this message translates to:
  /// **'编辑账户备注'**
  String get accountNoteEditTitle;

  /// No description provided for @accountReportTitle.
  ///
  /// In zh, this message translates to:
  /// **'账户报告'**
  String get accountReportTitle;

  /// No description provided for @thisMonth.
  ///
  /// In zh, this message translates to:
  /// **'本月'**
  String get thisMonth;

  /// No description provided for @dueToday.
  ///
  /// In zh, this message translates to:
  /// **'就是今天'**
  String get dueToday;

  /// No description provided for @dueInDays.
  ///
  /// In zh, this message translates to:
  /// **'还有 {days} 天'**
  String dueInDays(int days);

  /// No description provided for @monthlyRepayLine.
  ///
  /// In zh, this message translates to:
  /// **'每月 {day} 日还款'**
  String monthlyRepayLine(int day);

  /// No description provided for @attachTakePhoto.
  ///
  /// In zh, this message translates to:
  /// **'拍照'**
  String get attachTakePhoto;

  /// No description provided for @attachFromGallery.
  ///
  /// In zh, this message translates to:
  /// **'从相册选择'**
  String get attachFromGallery;

  /// No description provided for @attachTitle.
  ///
  /// In zh, this message translates to:
  /// **'图片附件'**
  String get attachTitle;

  /// No description provided for @attachCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 张'**
  String attachCount(int count);

  /// No description provided for @attachUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'当前平台不支持添加图片附件'**
  String get attachUnsupported;

  /// No description provided for @attachDeleteTooltip.
  ///
  /// In zh, this message translates to:
  /// **'删除这张'**
  String get attachDeleteTooltip;

  /// No description provided for @entryDetailSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'记账详情'**
  String get entryDetailSubtitle;

  /// No description provided for @entryMoreInfo.
  ///
  /// In zh, this message translates to:
  /// **'更多信息'**
  String get entryMoreInfo;

  /// No description provided for @entrySaveReasonAmount.
  ///
  /// In zh, this message translates to:
  /// **'请先输入金额'**
  String get entrySaveReasonAmount;

  /// No description provided for @entrySaveReasonAccount.
  ///
  /// In zh, this message translates to:
  /// **'请先添加账户，或选择「无账户」'**
  String get entrySaveReasonAccount;

  /// No description provided for @entrySaveReasonTransferAccount.
  ///
  /// In zh, this message translates to:
  /// **'请选择转入账户（不能与转出账户相同）'**
  String get entrySaveReasonTransferAccount;

  /// No description provided for @entrySaveReasonTransferAmount.
  ///
  /// In zh, this message translates to:
  /// **'请填写转出和转入金额'**
  String get entrySaveReasonTransferAmount;

  /// No description provided for @refundSaveReasonOverCap.
  ///
  /// In zh, this message translates to:
  /// **'退款金额不能超过剩余可退'**
  String get refundSaveReasonOverCap;

  /// No description provided for @entryTagCount.
  ///
  /// In zh, this message translates to:
  /// **'标签 {count}'**
  String entryTagCount(int count);

  /// No description provided for @entryAttachmentCount.
  ///
  /// In zh, this message translates to:
  /// **'附件 {count}'**
  String entryAttachmentCount(int count);

  /// No description provided for @entryCategoryBranchTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择{category}分类'**
  String entryCategoryBranchTitle(String category);

  /// No description provided for @commonCategory.
  ///
  /// In zh, this message translates to:
  /// **'分类'**
  String get commonCategory;

  /// No description provided for @allLabel.
  ///
  /// In zh, this message translates to:
  /// **'全部'**
  String get allLabel;

  /// No description provided for @transferOutAccount.
  ///
  /// In zh, this message translates to:
  /// **'转出账户'**
  String get transferOutAccount;

  /// No description provided for @transferInAccount.
  ///
  /// In zh, this message translates to:
  /// **'转入账户'**
  String get transferInAccount;

  /// No description provided for @pleaseSelect.
  ///
  /// In zh, this message translates to:
  /// **'请选择'**
  String get pleaseSelect;

  /// No description provided for @feeLabel.
  ///
  /// In zh, this message translates to:
  /// **'手续费'**
  String get feeLabel;

  /// No description provided for @feeNoneTapToFill.
  ///
  /// In zh, this message translates to:
  /// **'无（点击填写）'**
  String get feeNoneTapToFill;

  /// No description provided for @accountLabel.
  ///
  /// In zh, this message translates to:
  /// **'账户'**
  String get accountLabel;

  /// No description provided for @noAccountLabel.
  ///
  /// In zh, this message translates to:
  /// **'无账户'**
  String get noAccountLabel;

  /// No description provided for @noAccountHint.
  ///
  /// In zh, this message translates to:
  /// **'只记一笔金额，不计入任何账户余额'**
  String get noAccountHint;

  /// No description provided for @noUsableAccountTitle.
  ///
  /// In zh, this message translates to:
  /// **'没有可用账户'**
  String get noUsableAccountTitle;

  /// No description provided for @noUsableAccountDesc.
  ///
  /// In zh, this message translates to:
  /// **'添加一个账户后即可记账；已有账户被隐藏时也可到资产页取消隐藏。'**
  String get noUsableAccountDesc;

  /// No description provided for @noteHint.
  ///
  /// In zh, this message translates to:
  /// **'点击添加备注'**
  String get noteHint;

  /// No description provided for @commonSave.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get commonSave;

  /// No description provided for @unsavedChangesTitle.
  ///
  /// In zh, this message translates to:
  /// **'保存修改？'**
  String get unsavedChangesTitle;

  /// No description provided for @unsavedChangesMessage.
  ///
  /// In zh, this message translates to:
  /// **'此页面有尚未保存的修改。'**
  String get unsavedChangesMessage;

  /// No description provided for @discardChanges.
  ///
  /// In zh, this message translates to:
  /// **'不保存'**
  String get discardChanges;

  /// No description provided for @amountEditTitle.
  ///
  /// In zh, this message translates to:
  /// **'修改金额'**
  String get amountEditTitle;

  /// No description provided for @transferFeeTitle.
  ///
  /// In zh, this message translates to:
  /// **'转账手续费'**
  String get transferFeeTitle;

  /// No description provided for @pickTransferOutAccount.
  ///
  /// In zh, this message translates to:
  /// **'选择转出账户'**
  String get pickTransferOutAccount;

  /// No description provided for @pickAccountTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择账户'**
  String get pickAccountTitle;

  /// No description provided for @pickTransferInAccount.
  ///
  /// In zh, this message translates to:
  /// **'选择转入账户'**
  String get pickTransferInAccount;

  /// No description provided for @timeAll.
  ///
  /// In zh, this message translates to:
  /// **'全部时间'**
  String get timeAll;

  /// No description provided for @timeYear.
  ///
  /// In zh, this message translates to:
  /// **'本年'**
  String get timeYear;

  /// No description provided for @timeQuarter.
  ///
  /// In zh, this message translates to:
  /// **'本季'**
  String get timeQuarter;

  /// No description provided for @timeWeek.
  ///
  /// In zh, this message translates to:
  /// **'本周'**
  String get timeWeek;

  /// No description provided for @timeLast12Months.
  ///
  /// In zh, this message translates to:
  /// **'近12个月'**
  String get timeLast12Months;

  /// No description provided for @timeLast30Days.
  ///
  /// In zh, this message translates to:
  /// **'近30天'**
  String get timeLast30Days;

  /// No description provided for @timeLast6Weeks.
  ///
  /// In zh, this message translates to:
  /// **'近6周'**
  String get timeLast6Weeks;

  /// No description provided for @sortDateDesc.
  ///
  /// In zh, this message translates to:
  /// **'日期降序'**
  String get sortDateDesc;

  /// No description provided for @sortDateAsc.
  ///
  /// In zh, this message translates to:
  /// **'日期升序'**
  String get sortDateAsc;

  /// No description provided for @sortAmountDesc.
  ///
  /// In zh, this message translates to:
  /// **'金额降序'**
  String get sortAmountDesc;

  /// No description provided for @sortAmountAsc.
  ///
  /// In zh, this message translates to:
  /// **'金额升序'**
  String get sortAmountAsc;

  /// No description provided for @selectedCount.
  ///
  /// In zh, this message translates to:
  /// **'已选 {count} 项'**
  String selectedCount(int count);

  /// No description provided for @dayEntriesTitle.
  ///
  /// In zh, this message translates to:
  /// **'当日交易'**
  String get dayEntriesTitle;

  /// No description provided for @entriesListTitle.
  ///
  /// In zh, this message translates to:
  /// **'交易明细'**
  String get entriesListTitle;

  /// No description provided for @exitMultiSelect.
  ///
  /// In zh, this message translates to:
  /// **'退出多选'**
  String get exitMultiSelect;

  /// No description provided for @multiSelect.
  ///
  /// In zh, this message translates to:
  /// **'多选'**
  String get multiSelect;

  /// No description provided for @entriesCountFull.
  ///
  /// In zh, this message translates to:
  /// **'{count} 笔交易'**
  String entriesCountFull(int count);

  /// No description provided for @netLabel.
  ///
  /// In zh, this message translates to:
  /// **'结余'**
  String get netLabel;

  /// No description provided for @noMatchTitle.
  ///
  /// In zh, this message translates to:
  /// **'没有匹配交易'**
  String get noMatchTitle;

  /// No description provided for @noMatchDesc.
  ///
  /// In zh, this message translates to:
  /// **'换一个关键词、账户或分类再试。'**
  String get noMatchDesc;

  /// No description provided for @emptyEntriesDesc.
  ///
  /// In zh, this message translates to:
  /// **'保存交易后会在这里按日期展示。'**
  String get emptyEntriesDesc;

  /// No description provided for @filterTimeTitle.
  ///
  /// In zh, this message translates to:
  /// **'筛选时间'**
  String get filterTimeTitle;

  /// No description provided for @sortTitle.
  ///
  /// In zh, this message translates to:
  /// **'排序方式'**
  String get sortTitle;

  /// No description provided for @filterAccountTitle.
  ///
  /// In zh, this message translates to:
  /// **'筛选账户'**
  String get filterAccountTitle;

  /// No description provided for @allAccounts.
  ///
  /// In zh, this message translates to:
  /// **'全部账户'**
  String get allAccounts;

  /// No description provided for @filterCategoryTitle.
  ///
  /// In zh, this message translates to:
  /// **'筛选分类'**
  String get filterCategoryTitle;

  /// No description provided for @filterTagTitle.
  ///
  /// In zh, this message translates to:
  /// **'筛选标签'**
  String get filterTagTitle;

  /// No description provided for @allTags.
  ///
  /// In zh, this message translates to:
  /// **'全部标签'**
  String get allTags;

  /// No description provided for @noTagFilter.
  ///
  /// In zh, this message translates to:
  /// **'无标签'**
  String get noTagFilter;

  /// No description provided for @hasTagFilter.
  ///
  /// In zh, this message translates to:
  /// **'有标签'**
  String get hasTagFilter;

  /// No description provided for @tagFilterQuickSection.
  ///
  /// In zh, this message translates to:
  /// **'快捷筛选'**
  String get tagFilterQuickSection;

  /// No description provided for @tagFilterTagSection.
  ///
  /// In zh, this message translates to:
  /// **'标签'**
  String get tagFilterTagSection;

  /// No description provided for @unknownTag.
  ///
  /// In zh, this message translates to:
  /// **'未知标签'**
  String get unknownTag;

  /// No description provided for @tagLabel.
  ///
  /// In zh, this message translates to:
  /// **'标签'**
  String get tagLabel;

  /// No description provided for @deleteEntriesTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除 {count} 笔交易？'**
  String deleteEntriesTitle(int count);

  /// No description provided for @deleteEntriesMessage.
  ///
  /// In zh, this message translates to:
  /// **'删除后无法恢复，相关图片附件也会一并移除。'**
  String get deleteEntriesMessage;

  /// No description provided for @changeCategoryTitle.
  ///
  /// In zh, this message translates to:
  /// **'改分类（仅改同类型交易）'**
  String get changeCategoryTitle;

  /// No description provided for @changedCategoryCount.
  ///
  /// In zh, this message translates to:
  /// **'已修改 {count} 笔交易的分类'**
  String changedCategoryCount(int count);

  /// No description provided for @changeAccountTitle.
  ///
  /// In zh, this message translates to:
  /// **'改账户'**
  String get changeAccountTitle;

  /// No description provided for @changedAccountCount.
  ///
  /// In zh, this message translates to:
  /// **'已修改 {count} 笔交易的账户'**
  String changedAccountCount(int count);

  /// No description provided for @batchAccountChangeUnsafe.
  ///
  /// In zh, this message translates to:
  /// **'批量改账户只支持原账户币种相同且已有实际账户金额的交易；跨币种、无账户或转入冲突请逐笔编辑。'**
  String get batchAccountChangeUnsafe;

  /// No description provided for @yearLabel.
  ///
  /// In zh, this message translates to:
  /// **'{year}年'**
  String yearLabel(int year);

  /// No description provided for @quarterLabel.
  ///
  /// In zh, this message translates to:
  /// **'季度{quarter}'**
  String quarterLabel(int quarter);

  /// No description provided for @weekNumber.
  ///
  /// In zh, this message translates to:
  /// **'{week}周'**
  String weekNumber(int week);

  /// No description provided for @yearWeek.
  ///
  /// In zh, this message translates to:
  /// **'{year}年{week}周'**
  String yearWeek(int year, int week);

  /// No description provided for @prevRange.
  ///
  /// In zh, this message translates to:
  /// **'上一段'**
  String get prevRange;

  /// No description provided for @nextRange.
  ///
  /// In zh, this message translates to:
  /// **'下一段'**
  String get nextRange;

  /// No description provided for @searchHint.
  ///
  /// In zh, this message translates to:
  /// **'搜索备注、分类、账户或金额'**
  String get searchHint;

  /// No description provided for @clearFilters.
  ///
  /// In zh, this message translates to:
  /// **'清空筛选'**
  String get clearFilters;

  /// No description provided for @prevDay.
  ///
  /// In zh, this message translates to:
  /// **'前一天'**
  String get prevDay;

  /// No description provided for @nextDay.
  ///
  /// In zh, this message translates to:
  /// **'后一天'**
  String get nextDay;

  /// No description provided for @entryMissing.
  ///
  /// In zh, this message translates to:
  /// **'交易不存在'**
  String get entryMissing;

  /// No description provided for @deleteEntryTooltip.
  ///
  /// In zh, this message translates to:
  /// **'删除交易'**
  String get deleteEntryTooltip;

  /// No description provided for @saveEntryTooltip.
  ///
  /// In zh, this message translates to:
  /// **'保存交易'**
  String get saveEntryTooltip;

  /// No description provided for @amountLabel.
  ///
  /// In zh, this message translates to:
  /// **'金额'**
  String get amountLabel;

  /// No description provided for @dateLabel.
  ///
  /// In zh, this message translates to:
  /// **'日期'**
  String get dateLabel;

  /// No description provided for @timeLabel.
  ///
  /// In zh, this message translates to:
  /// **'时间'**
  String get timeLabel;

  /// No description provided for @markReimbursable.
  ///
  /// In zh, this message translates to:
  /// **'标记待报销'**
  String get markReimbursable;

  /// No description provided for @reimbursableHint.
  ///
  /// In zh, this message translates to:
  /// **'标记本身不产生资金变动；收到退款后净额才会相应减少。'**
  String get reimbursableHint;

  /// No description provided for @refundLabel.
  ///
  /// In zh, this message translates to:
  /// **'退款 / 报销回款'**
  String get refundLabel;

  /// No description provided for @refundedAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'已退款 {amount}'**
  String refundedAmountLabel(String amount);

  /// No description provided for @refundAmountTitle.
  ///
  /// In zh, this message translates to:
  /// **'退款 / 报销回款金额'**
  String get refundAmountTitle;

  /// No description provided for @refundRecordsTitle.
  ///
  /// In zh, this message translates to:
  /// **'退款'**
  String get refundRecordsTitle;

  /// No description provided for @refundAdd.
  ///
  /// In zh, this message translates to:
  /// **'添加退款'**
  String get refundAdd;

  /// No description provided for @refundEditTitle.
  ///
  /// In zh, this message translates to:
  /// **'编辑退款'**
  String get refundEditTitle;

  /// No description provided for @refundStatusSettled.
  ///
  /// In zh, this message translates to:
  /// **'已到账'**
  String get refundStatusSettled;

  /// No description provided for @refundStatusPending.
  ///
  /// In zh, this message translates to:
  /// **'待到账'**
  String get refundStatusPending;

  /// No description provided for @refundToAccountLabel.
  ///
  /// In zh, this message translates to:
  /// **'到账账户'**
  String get refundToAccountLabel;

  /// No description provided for @refundArrivalDateLabel.
  ///
  /// In zh, this message translates to:
  /// **'到账日期'**
  String get refundArrivalDateLabel;

  /// No description provided for @refundInitiatedDateLabel.
  ///
  /// In zh, this message translates to:
  /// **'发起日期'**
  String get refundInitiatedDateLabel;

  /// No description provided for @refundAmountShort.
  ///
  /// In zh, this message translates to:
  /// **'退款金额'**
  String get refundAmountShort;

  /// No description provided for @refundIsSettledLabel.
  ///
  /// In zh, this message translates to:
  /// **'已到账（钱已退回账户）'**
  String get refundIsSettledLabel;

  /// No description provided for @refundMarkSettled.
  ///
  /// In zh, this message translates to:
  /// **'标记已到账'**
  String get refundMarkSettled;

  /// No description provided for @refundEmpty.
  ///
  /// In zh, this message translates to:
  /// **'暂无退款，点下方添加'**
  String get refundEmpty;

  /// No description provided for @refundDeleteConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定删除这笔退款吗？删除后原支出净额会恢复。'**
  String get refundDeleteConfirm;

  /// No description provided for @refundRemainingLabel.
  ///
  /// In zh, this message translates to:
  /// **'剩余可退 {amount}'**
  String refundRemainingLabel(String amount);

  /// No description provided for @refundOverCapNotice.
  ///
  /// In zh, this message translates to:
  /// **'退款不能超过剩余可退，已按上限 {amount} 记入'**
  String refundOverCapNotice(String amount);

  /// No description provided for @refundNetLabel.
  ///
  /// In zh, this message translates to:
  /// **'净支出 {amount}'**
  String refundNetLabel(String amount);

  /// No description provided for @refundSummaryLine.
  ///
  /// In zh, this message translates to:
  /// **'已退 {count} 笔 · 净支出 {net}'**
  String refundSummaryLine(int count, String net);

  /// No description provided for @refundPendingTotal.
  ///
  /// In zh, this message translates to:
  /// **'待到账 {amount}'**
  String refundPendingTotal(String amount);

  /// No description provided for @pendingRefundsTitle.
  ///
  /// In zh, this message translates to:
  /// **'待到账退款'**
  String get pendingRefundsTitle;

  /// No description provided for @pendingRefundsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'已登记、还没到账的退款'**
  String get pendingRefundsSubtitle;

  /// No description provided for @pendingRefundsEmpty.
  ///
  /// In zh, this message translates to:
  /// **'没有待到账的退款'**
  String get pendingRefundsEmpty;

  /// No description provided for @pendingRefundsCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 笔在路上'**
  String pendingRefundsCount(int count);

  /// No description provided for @pickTypeTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择类型'**
  String get pickTypeTitle;

  /// No description provided for @noteEditTitle.
  ///
  /// In zh, this message translates to:
  /// **'编辑备注'**
  String get noteEditTitle;

  /// No description provided for @transferNeedsTwoAccounts.
  ///
  /// In zh, this message translates to:
  /// **'转账需要两个不同的账户,请先添加转入账户。'**
  String get transferNeedsTwoAccounts;

  /// No description provided for @deleteEntryTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除此交易？'**
  String get deleteEntryTitle;

  /// No description provided for @deleteEntryMessage.
  ///
  /// In zh, this message translates to:
  /// **'删除后无法恢复，本地保存的这笔记录会被移除。'**
  String get deleteEntryMessage;

  /// No description provided for @todayLabel.
  ///
  /// In zh, this message translates to:
  /// **'今天'**
  String get todayLabel;

  /// No description provided for @yesterdayLabel.
  ///
  /// In zh, this message translates to:
  /// **'昨天'**
  String get yesterdayLabel;

  /// No description provided for @selectAll.
  ///
  /// In zh, this message translates to:
  /// **'全选'**
  String get selectAll;

  /// No description provided for @changeCategoryShort.
  ///
  /// In zh, this message translates to:
  /// **'改分类'**
  String get changeCategoryShort;

  /// No description provided for @changeAccountShort.
  ///
  /// In zh, this message translates to:
  /// **'改账户'**
  String get changeAccountShort;

  /// No description provided for @budgetSettingsTitle.
  ///
  /// In zh, this message translates to:
  /// **'预算设置'**
  String get budgetSettingsTitle;

  /// 年月标签(如 2026年7月)
  ///
  /// In zh, this message translates to:
  /// **'{month}'**
  String yearMonth(DateTime month);

  /// No description provided for @budgetUsed.
  ///
  /// In zh, this message translates to:
  /// **'已用'**
  String get budgetUsed;

  /// No description provided for @budgetOverspentThisMonth.
  ///
  /// In zh, this message translates to:
  /// **'本月已超支'**
  String get budgetOverspentThisMonth;

  /// No description provided for @budgetAvailableThisMonth.
  ///
  /// In zh, this message translates to:
  /// **'本月可用预算'**
  String get budgetAvailableThisMonth;

  /// No description provided for @budgetMonthExpense.
  ///
  /// In zh, this message translates to:
  /// **'本月支出'**
  String get budgetMonthExpense;

  /// No description provided for @budgetOverspentThisPeriod.
  ///
  /// In zh, this message translates to:
  /// **'本期已超支'**
  String get budgetOverspentThisPeriod;

  /// No description provided for @budgetAvailableThisPeriod.
  ///
  /// In zh, this message translates to:
  /// **'本期可用预算'**
  String get budgetAvailableThisPeriod;

  /// No description provided for @budgetPeriodExpense.
  ///
  /// In zh, this message translates to:
  /// **'本期支出'**
  String get budgetPeriodExpense;

  /// No description provided for @budgetCycleStartDayTitle.
  ///
  /// In zh, this message translates to:
  /// **'预算周期起始日'**
  String get budgetCycleStartDayTitle;

  /// No description provided for @budgetCycleStartDayOption.
  ///
  /// In zh, this message translates to:
  /// **'每月 {day} 日'**
  String budgetCycleStartDayOption(int day);

  /// No description provided for @budgetCycleNaturalMonth.
  ///
  /// In zh, this message translates to:
  /// **'每月 1 日（自然月）'**
  String get budgetCycleNaturalMonth;

  /// 自定义预算周期的日期范围标签(如 7月22日 至 8月21日)
  ///
  /// In zh, this message translates to:
  /// **'{start} 至 {end}'**
  String budgetCycleRange(DateTime start, DateTime end);

  /// No description provided for @periodExpenseCategories.
  ///
  /// In zh, this message translates to:
  /// **'本期支出分类'**
  String get periodExpenseCategories;

  /// No description provided for @periodEnded.
  ///
  /// In zh, this message translates to:
  /// **'本期已结束'**
  String get periodEnded;

  /// No description provided for @periodTotalDays.
  ///
  /// In zh, this message translates to:
  /// **'本期共 {days} 天'**
  String periodTotalDays(int days);

  /// No description provided for @lastPeriodExpense.
  ///
  /// In zh, this message translates to:
  /// **'上期支出'**
  String get lastPeriodExpense;

  /// No description provided for @budgetUsageLinePeriod.
  ///
  /// In zh, this message translates to:
  /// **'预算使用率 {percent}%，较上期 {delta}'**
  String budgetUsageLinePeriod(String percent, String delta);

  /// No description provided for @deltaFlatVsLastPeriod.
  ///
  /// In zh, this message translates to:
  /// **'与上期持平'**
  String get deltaFlatVsLastPeriod;

  /// No description provided for @deltaMoreVsLastPeriod.
  ///
  /// In zh, this message translates to:
  /// **'比上期多 {amount}'**
  String deltaMoreVsLastPeriod(String amount);

  /// No description provided for @deltaLessVsLastPeriod.
  ///
  /// In zh, this message translates to:
  /// **'比上期少 {amount}'**
  String deltaLessVsLastPeriod(String amount);

  /// No description provided for @widgetPeriodBudgetAvailable.
  ///
  /// In zh, this message translates to:
  /// **'本期可用预算'**
  String get widgetPeriodBudgetAvailable;

  /// No description provided for @widgetPeriodBudgetOverspent.
  ///
  /// In zh, this message translates to:
  /// **'本期已超支'**
  String get widgetPeriodBudgetOverspent;

  /// No description provided for @budgetOverAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'超出预算'**
  String get budgetOverAmountLabel;

  /// No description provided for @budgetRemainingQuota.
  ///
  /// In zh, this message translates to:
  /// **'剩余额度'**
  String get budgetRemainingQuota;

  /// No description provided for @budgetAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'预算金额'**
  String get budgetAmountLabel;

  /// No description provided for @categoryBudgetTitle.
  ///
  /// In zh, this message translates to:
  /// **'分类预算'**
  String get categoryBudgetTitle;

  /// No description provided for @monthExpenseCategories.
  ///
  /// In zh, this message translates to:
  /// **'本月支出分类'**
  String get monthExpenseCategories;

  /// No description provided for @noExpenseCategories.
  ///
  /// In zh, this message translates to:
  /// **'还没有支出分类'**
  String get noExpenseCategories;

  /// No description provided for @setMonthBudgetTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置本月预算'**
  String get setMonthBudgetTitle;

  /// No description provided for @monthBudgetAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'月份预算金额'**
  String get monthBudgetAmountLabel;

  /// No description provided for @dailyBudgetTitle.
  ///
  /// In zh, this message translates to:
  /// **'按日预算'**
  String get dailyBudgetTitle;

  /// No description provided for @dailyBudgetNotSet.
  ///
  /// In zh, this message translates to:
  /// **'未设置每日上限，点击设置'**
  String get dailyBudgetNotSet;

  /// No description provided for @dailyBudgetLimitLabel.
  ///
  /// In zh, this message translates to:
  /// **'每日上限 {amount}'**
  String dailyBudgetLimitLabel(String amount);

  /// No description provided for @dailyBudgetTodaySpent.
  ///
  /// In zh, this message translates to:
  /// **'今日已花'**
  String get dailyBudgetTodaySpent;

  /// No description provided for @dailyBudgetTodayLeft.
  ///
  /// In zh, this message translates to:
  /// **'今日剩余'**
  String get dailyBudgetTodayLeft;

  /// No description provided for @dailyBudgetTodayOver.
  ///
  /// In zh, this message translates to:
  /// **'今日超支'**
  String get dailyBudgetTodayOver;

  /// No description provided for @setDailyBudgetTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置每日预算'**
  String get setDailyBudgetTitle;

  /// No description provided for @dailyBudgetAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'每日预算金额'**
  String get dailyBudgetAmountLabel;

  /// No description provided for @setCategoryBudgetTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置{category}预算'**
  String setCategoryBudgetTitle(String category);

  /// No description provided for @categoryBudgetAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'分类预算金额'**
  String get categoryBudgetAmountLabel;

  /// No description provided for @budgetHistoryTitle.
  ///
  /// In zh, this message translates to:
  /// **'预算历史'**
  String get budgetHistoryTitle;

  /// No description provided for @last12MonthsSub.
  ///
  /// In zh, this message translates to:
  /// **'最近 12 个月'**
  String get last12MonthsSub;

  /// No description provided for @monthSummary.
  ///
  /// In zh, this message translates to:
  /// **'月份汇总'**
  String get monthSummary;

  /// No description provided for @last6MonthsTrend.
  ///
  /// In zh, this message translates to:
  /// **'近 6 月趋势'**
  String get last6MonthsTrend;

  /// No description provided for @budgetLegend.
  ///
  /// In zh, this message translates to:
  /// **'预算'**
  String get budgetLegend;

  /// No description provided for @expenseAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'支出 {amount}'**
  String expenseAmountLabel(String amount);

  /// No description provided for @historyCompare.
  ///
  /// In zh, this message translates to:
  /// **'历史对比'**
  String get historyCompare;

  /// No description provided for @lastMonthExpense.
  ///
  /// In zh, this message translates to:
  /// **'上月支出'**
  String get lastMonthExpense;

  /// No description provided for @noExpenseYet.
  ///
  /// In zh, this message translates to:
  /// **'暂无支出'**
  String get noExpenseYet;

  /// No description provided for @compareBaseline.
  ///
  /// In zh, this message translates to:
  /// **'对比基准'**
  String get compareBaseline;

  /// No description provided for @budgetUsageLine.
  ///
  /// In zh, this message translates to:
  /// **'预算使用率 {percent}%，较上月 {delta}'**
  String budgetUsageLine(String percent, String delta);

  /// No description provided for @notSetBudget.
  ///
  /// In zh, this message translates to:
  /// **'未设置预算'**
  String get notSetBudget;

  /// No description provided for @overBy.
  ///
  /// In zh, this message translates to:
  /// **'超出 {amount}'**
  String overBy(String amount);

  /// No description provided for @remainingAmount.
  ///
  /// In zh, this message translates to:
  /// **'剩余 {amount}'**
  String remainingAmount(String amount);

  /// No description provided for @budgetHistoryLine.
  ///
  /// In zh, this message translates to:
  /// **'预算 {budget} · 支出 {expense} · 已用 {percent}%'**
  String budgetHistoryLine(String budget, String expense, String percent);

  /// No description provided for @categoryBudgetOk.
  ///
  /// In zh, this message translates to:
  /// **'分类预算正常'**
  String get categoryBudgetOk;

  /// No description provided for @categoryOverspent.
  ///
  /// In zh, this message translates to:
  /// **'{category}已超支'**
  String categoryOverspent(String category);

  /// No description provided for @categoryNearBudget.
  ///
  /// In zh, this message translates to:
  /// **'{category}接近预算'**
  String categoryNearBudget(String category);

  /// No description provided for @categoryBudgetOkDesc.
  ///
  /// In zh, this message translates to:
  /// **'已设置 {count} 个分类预算，当前没有临近超支的分类。'**
  String categoryBudgetOkDesc(int count);

  /// No description provided for @categoryOverspentDesc.
  ///
  /// In zh, this message translates to:
  /// **'已超出 {amount}，本月已用 {percent}%。'**
  String categoryOverspentDesc(String amount, String percent);

  /// No description provided for @categoryNearDesc.
  ///
  /// In zh, this message translates to:
  /// **'剩余 {amount}，本月已用 {percent}%。'**
  String categoryNearDesc(String amount, String percent);

  /// No description provided for @catNoBudgetLine.
  ///
  /// In zh, this message translates to:
  /// **'未设置预算 · 本月支出 {amount}'**
  String catNoBudgetLine(String amount);

  /// No description provided for @catRemainLine.
  ///
  /// In zh, this message translates to:
  /// **'剩余 {amount} · 已用 {percent}%'**
  String catRemainLine(String amount, String percent);

  /// No description provided for @catOverLine.
  ///
  /// In zh, this message translates to:
  /// **'超出 {amount} · 已用 {percent}%'**
  String catOverLine(String amount, String percent);

  /// No description provided for @lastMonthNone.
  ///
  /// In zh, this message translates to:
  /// **'上月无支出'**
  String get lastMonthNone;

  /// No description provided for @lastMonthAmount.
  ///
  /// In zh, this message translates to:
  /// **'上月 {amount}'**
  String lastMonthAmount(String amount);

  /// No description provided for @setLabel.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get setLabel;

  /// No description provided for @monthEnded.
  ///
  /// In zh, this message translates to:
  /// **'月份已结束'**
  String get monthEnded;

  /// No description provided for @remainingDaysInclToday.
  ///
  /// In zh, this message translates to:
  /// **'含今天还剩 {days} 天'**
  String remainingDaysInclToday(int days);

  /// No description provided for @monthTotalDays.
  ///
  /// In zh, this message translates to:
  /// **'本月共 {days} 天'**
  String monthTotalDays(int days);

  /// No description provided for @budgetTipNoneTitle.
  ///
  /// In zh, this message translates to:
  /// **'还没有设置预算'**
  String get budgetTipNoneTitle;

  /// No description provided for @budgetTipNoneDesc.
  ///
  /// In zh, this message translates to:
  /// **'设置本月预算后，首页和这里会同步展示预算进度、剩余额度和剩余日均。'**
  String get budgetTipNoneDesc;

  /// No description provided for @budgetTipOverTitle.
  ///
  /// In zh, this message translates to:
  /// **'预算已经超出'**
  String get budgetTipOverTitle;

  /// No description provided for @budgetTipOverDesc.
  ///
  /// In zh, this message translates to:
  /// **'本月支出已超过预算 {amount}，后续支出会继续计入本月统计。'**
  String budgetTipOverDesc(String amount);

  /// No description provided for @budgetTipNearTitle.
  ///
  /// In zh, this message translates to:
  /// **'预算接近用完'**
  String get budgetTipNearTitle;

  /// No description provided for @budgetTipNearDesc.
  ///
  /// In zh, this message translates to:
  /// **'本月预算已使用 {percent}%，剩余 {amount}。'**
  String budgetTipNearDesc(String percent, String amount);

  /// No description provided for @budgetTipOkTitle.
  ///
  /// In zh, this message translates to:
  /// **'预算状态正常'**
  String get budgetTipOkTitle;

  /// No description provided for @budgetTipOkDesc.
  ///
  /// In zh, this message translates to:
  /// **'按当前预算，本月剩余每天约可支出 {amount}。'**
  String budgetTipOkDesc(String amount);

  /// No description provided for @budgetTipEndedTitle.
  ///
  /// In zh, this message translates to:
  /// **'本月预算已结算'**
  String get budgetTipEndedTitle;

  /// No description provided for @budgetTipEndedDesc.
  ///
  /// In zh, this message translates to:
  /// **'这个月份已结束，可切换到其他月份继续查看或调整预算。'**
  String get budgetTipEndedDesc;

  /// No description provided for @deltaFlatVsLastMonth.
  ///
  /// In zh, this message translates to:
  /// **'与上月持平'**
  String get deltaFlatVsLastMonth;

  /// No description provided for @deltaMoreVsLastMonth.
  ///
  /// In zh, this message translates to:
  /// **'比上月多 {amount}'**
  String deltaMoreVsLastMonth(String amount);

  /// No description provided for @deltaLessVsLastMonth.
  ///
  /// In zh, this message translates to:
  /// **'比上月少 {amount}'**
  String deltaLessVsLastMonth(String amount);

  /// No description provided for @usageFlat.
  ///
  /// In zh, this message translates to:
  /// **'持平'**
  String get usageFlat;

  /// No description provided for @usageUp.
  ///
  /// In zh, this message translates to:
  /// **'增加 {points} 个点'**
  String usageUp(String points);

  /// No description provided for @usageDown.
  ///
  /// In zh, this message translates to:
  /// **'降低 {points} 个点'**
  String usageDown(String points);

  /// No description provided for @statAnalysisTitle.
  ///
  /// In zh, this message translates to:
  /// **'统计分析'**
  String get statAnalysisTitle;

  /// No description provided for @pickTimeRange.
  ///
  /// In zh, this message translates to:
  /// **'选择时间范围'**
  String get pickTimeRange;

  /// No description provided for @okLabel.
  ///
  /// In zh, this message translates to:
  /// **'确定'**
  String get okLabel;

  /// No description provided for @customRange.
  ///
  /// In zh, this message translates to:
  /// **'自定义'**
  String get customRange;

  /// No description provided for @overviewTitle.
  ///
  /// In zh, this message translates to:
  /// **'收支概览'**
  String get overviewTitle;

  /// No description provided for @yoyMomTitle.
  ///
  /// In zh, this message translates to:
  /// **'同比 · 环比'**
  String get yoyMomTitle;

  /// No description provided for @yoyMomDesc.
  ///
  /// In zh, this message translates to:
  /// **'较上月为环比，较去年同期为同比'**
  String get yoyMomDesc;

  /// No description provided for @momLabel.
  ///
  /// In zh, this message translates to:
  /// **'环比'**
  String get momLabel;

  /// No description provided for @yoyLabel.
  ///
  /// In zh, this message translates to:
  /// **'同比'**
  String get yoyLabel;

  /// No description provided for @billingCycleComparisonTitle.
  ///
  /// In zh, this message translates to:
  /// **'账期同比 · 环比'**
  String get billingCycleComparisonTitle;

  /// No description provided for @billingCycleComparisonDesc.
  ///
  /// In zh, this message translates to:
  /// **'按所选信用账户的真实账期比较净消费'**
  String get billingCycleComparisonDesc;

  /// No description provided for @previousBillingCycleSpending.
  ///
  /// In zh, this message translates to:
  /// **'上账期净消费'**
  String get previousBillingCycleSpending;

  /// No description provided for @sameBillingCycleLastYear.
  ///
  /// In zh, this message translates to:
  /// **'去年同期账期'**
  String get sameBillingCycleLastYear;

  /// No description provided for @reportChangeIncreased.
  ///
  /// In zh, this message translates to:
  /// **'增加 {amount}'**
  String reportChangeIncreased(String amount);

  /// No description provided for @reportChangeDecreased.
  ///
  /// In zh, this message translates to:
  /// **'减少 {amount}'**
  String reportChangeDecreased(String amount);

  /// No description provided for @reportChangeUnchanged.
  ///
  /// In zh, this message translates to:
  /// **'持平'**
  String get reportChangeUnchanged;

  /// No description provided for @reportChangeWithRatio.
  ///
  /// In zh, this message translates to:
  /// **'{change} · {ratio}'**
  String reportChangeWithRatio(String change, String ratio);

  /// No description provided for @monthlyTrendTitle.
  ///
  /// In zh, this message translates to:
  /// **'月度趋势'**
  String get monthlyTrendTitle;

  /// No description provided for @categoryRank.
  ///
  /// In zh, this message translates to:
  /// **'分类排行'**
  String get categoryRank;

  /// No description provided for @rankGroupCategory.
  ///
  /// In zh, this message translates to:
  /// **'分类'**
  String get rankGroupCategory;

  /// No description provided for @rankGroupSubCategory.
  ///
  /// In zh, this message translates to:
  /// **'子分类'**
  String get rankGroupSubCategory;

  /// No description provided for @rankGroupTag.
  ///
  /// In zh, this message translates to:
  /// **'标签'**
  String get rankGroupTag;

  /// No description provided for @rankGroupTagProjectScene.
  ///
  /// In zh, this message translates to:
  /// **'标签 / 项目 / 场景'**
  String get rankGroupTagProjectScene;

  /// No description provided for @rankGroupAccount.
  ///
  /// In zh, this message translates to:
  /// **'账户'**
  String get rankGroupAccount;

  /// No description provided for @rankGroupMerchant.
  ///
  /// In zh, this message translates to:
  /// **'商户'**
  String get rankGroupMerchant;

  /// No description provided for @reportGroupingLabel.
  ///
  /// In zh, this message translates to:
  /// **'排行维度'**
  String get reportGroupingLabel;

  /// No description provided for @reportPickCreditAccount.
  ///
  /// In zh, this message translates to:
  /// **'选择信用账户账期'**
  String get reportPickCreditAccount;

  /// No description provided for @reportAllCurrencyAccounts.
  ///
  /// In zh, this message translates to:
  /// **'合并全部币种账户'**
  String get reportAllCurrencyAccounts;

  /// No description provided for @accountRank.
  ///
  /// In zh, this message translates to:
  /// **'账户排行'**
  String get accountRank;

  /// No description provided for @merchantRank.
  ///
  /// In zh, this message translates to:
  /// **'商户排行'**
  String get merchantRank;

  /// No description provided for @noAccountRankData.
  ///
  /// In zh, this message translates to:
  /// **'暂无账户数据'**
  String get noAccountRankData;

  /// No description provided for @noAccountRankDesc.
  ///
  /// In zh, this message translates to:
  /// **'该时间范围内没有可按账户汇总的记录。'**
  String get noAccountRankDesc;

  /// No description provided for @noMerchantData.
  ///
  /// In zh, this message translates to:
  /// **'暂无商户数据'**
  String get noMerchantData;

  /// No description provided for @noMerchantDesc.
  ///
  /// In zh, this message translates to:
  /// **'导入账单或自动识别出商户后，会在这里汇总显示。'**
  String get noMerchantDesc;

  /// No description provided for @merchantRankCoverageNote.
  ///
  /// In zh, this message translates to:
  /// **'仅统计带结构化商户信息的交易，占比仍以全部同类收支为分母'**
  String get merchantRankCoverageNote;

  /// No description provided for @deletedAccountLabel.
  ///
  /// In zh, this message translates to:
  /// **'已删除账户'**
  String get deletedAccountLabel;

  /// No description provided for @tagRank.
  ///
  /// In zh, this message translates to:
  /// **'标签排行'**
  String get tagRank;

  /// No description provided for @tagRankOverlapNote.
  ///
  /// In zh, this message translates to:
  /// **'同一笔可带多个标签，各标签占比之和可能超过 100%'**
  String get tagRankOverlapNote;

  /// No description provided for @subCategoryOf.
  ///
  /// In zh, this message translates to:
  /// **'「{name}」的子分类'**
  String subCategoryOf(String name);

  /// No description provided for @noDimData.
  ///
  /// In zh, this message translates to:
  /// **'暂无{dim}数据'**
  String noDimData(String dim);

  /// No description provided for @chartTrendSemantics.
  ///
  /// In zh, this message translates to:
  /// **'折线图，共 {count} 个数据点；点按或横向滑动可查看每个数据点的数值。'**
  String chartTrendSemantics(int count);

  /// No description provided for @chartBarSemantics.
  ///
  /// In zh, this message translates to:
  /// **'柱状图，共 {count} 个数据项；点按或横向滑动可查看每项数值。'**
  String chartBarSemantics(int count);

  /// No description provided for @noDimDesc.
  ///
  /// In zh, this message translates to:
  /// **'该时间范围内没有{dim}记录。'**
  String noDimDesc(String dim);

  /// No description provided for @reportsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'预算与统计'**
  String get reportsSubtitle;

  /// No description provided for @noCategoryData.
  ///
  /// In zh, this message translates to:
  /// **'暂无分类数据'**
  String get noCategoryData;

  /// No description provided for @noCategoryDesc.
  ///
  /// In zh, this message translates to:
  /// **'保存支出记录后会在这里显示分类排行。'**
  String get noCategoryDesc;

  /// No description provided for @thisYearLabel.
  ///
  /// In zh, this message translates to:
  /// **'今年'**
  String get thisYearLabel;

  /// No description provided for @noTagData.
  ///
  /// In zh, this message translates to:
  /// **'暂无标签数据'**
  String get noTagData;

  /// No description provided for @noTagDesc.
  ///
  /// In zh, this message translates to:
  /// **'给交易打上标签后，会在这里按标签汇总支出。'**
  String get noTagDesc;

  /// No description provided for @overBudgetLabel.
  ///
  /// In zh, this message translates to:
  /// **'已超预算'**
  String get overBudgetLabel;

  /// No description provided for @remainingBudgetLabel.
  ///
  /// In zh, this message translates to:
  /// **'剩余预算'**
  String get remainingBudgetLabel;

  /// No description provided for @expenseOnlyNote.
  ///
  /// In zh, this message translates to:
  /// **'仅记录支出'**
  String get expenseOnlyNote;

  /// No description provided for @usedPercent.
  ///
  /// In zh, this message translates to:
  /// **'已用 {percent}%'**
  String usedPercent(String percent);

  /// No description provided for @monthBudgetLabel.
  ///
  /// In zh, this message translates to:
  /// **'本月预算'**
  String get monthBudgetLabel;

  /// No description provided for @countItems.
  ///
  /// In zh, this message translates to:
  /// **'{count} 个'**
  String countItems(int count);

  /// No description provided for @overCountLabel.
  ///
  /// In zh, this message translates to:
  /// **'{count} 个超支'**
  String overCountLabel(int count);

  /// No description provided for @normalLabel.
  ///
  /// In zh, this message translates to:
  /// **'正常'**
  String get normalLabel;

  /// No description provided for @othersLabel.
  ///
  /// In zh, this message translates to:
  /// **'其他'**
  String get othersLabel;

  /// No description provided for @tagShareOfExpense.
  ///
  /// In zh, this message translates to:
  /// **'占支出 {percent}%'**
  String tagShareOfExpense(String percent);

  /// No description provided for @bookkeepingDays.
  ///
  /// In zh, this message translates to:
  /// **'记账天数'**
  String get bookkeepingDays;

  /// No description provided for @bookkeepingYears.
  ///
  /// In zh, this message translates to:
  /// **'记账年数'**
  String get bookkeepingYears;

  /// No description provided for @reminderPickTime.
  ///
  /// In zh, this message translates to:
  /// **'选择提醒时间'**
  String get reminderPickTime;

  /// No description provided for @reminderAccountRepaymentDate.
  ///
  /// In zh, this message translates to:
  /// **'还款提醒日期'**
  String get reminderAccountRepaymentDate;

  /// No description provided for @reminderRepaymentOnDueDate.
  ///
  /// In zh, this message translates to:
  /// **'还款日当天'**
  String get reminderRepaymentOnDueDate;

  /// No description provided for @reminderRepaymentDaysBefore.
  ///
  /// In zh, this message translates to:
  /// **'提前 {days} 天'**
  String reminderRepaymentDaysBefore(int days);

  /// No description provided for @reminderAccountRepaymentTime.
  ///
  /// In zh, this message translates to:
  /// **'还款提醒时间'**
  String get reminderAccountRepaymentTime;

  /// No description provided for @reminderRepaymentUsesDefault.
  ///
  /// In zh, this message translates to:
  /// **'默认 · {value}'**
  String reminderRepaymentUsesDefault(String value);

  /// No description provided for @reminderRestoreDefaultTime.
  ///
  /// In zh, this message translates to:
  /// **'恢复默认'**
  String get reminderRestoreDefaultTime;

  /// No description provided for @reminderTitle.
  ///
  /// In zh, this message translates to:
  /// **'记账提醒'**
  String get reminderTitle;

  /// No description provided for @reminderDaily.
  ///
  /// In zh, this message translates to:
  /// **'每日提醒'**
  String get reminderDaily;

  /// No description provided for @reminderDailyDescription.
  ///
  /// In zh, this message translates to:
  /// **'在设定时间提醒记录当天收支'**
  String get reminderDailyDescription;

  /// No description provided for @reminderSectionDaily.
  ///
  /// In zh, this message translates to:
  /// **'日常记录'**
  String get reminderSectionDaily;

  /// No description provided for @reminderSectionFinancial.
  ///
  /// In zh, this message translates to:
  /// **'信用账户预警'**
  String get reminderSectionFinancial;

  /// No description provided for @reminderCycleBudget.
  ///
  /// In zh, this message translates to:
  /// **'账期预算预警'**
  String get reminderCycleBudget;

  /// No description provided for @reminderCycleBudgetDescription.
  ///
  /// In zh, this message translates to:
  /// **'在使用 80%、达到和超出预算时提醒'**
  String get reminderCycleBudgetDescription;

  /// No description provided for @reminderStatementDate.
  ///
  /// In zh, this message translates to:
  /// **'账单日提醒'**
  String get reminderStatementDate;

  /// No description provided for @reminderStatementDateDescription.
  ///
  /// In zh, this message translates to:
  /// **'在信用账户即将出账时提醒'**
  String get reminderStatementDateDescription;

  /// No description provided for @reminderRepaymentDue.
  ///
  /// In zh, this message translates to:
  /// **'还款日提醒'**
  String get reminderRepaymentDue;

  /// No description provided for @reminderRepaymentDueDescription.
  ///
  /// In zh, this message translates to:
  /// **'正式账单尚未结清且即将到期时提醒'**
  String get reminderRepaymentDueDescription;

  /// No description provided for @reminderStatementReminderDate.
  ///
  /// In zh, this message translates to:
  /// **'账单日提醒日期'**
  String get reminderStatementReminderDate;

  /// No description provided for @reminderDefaultRepaymentDate.
  ///
  /// In zh, this message translates to:
  /// **'默认还款提醒日期'**
  String get reminderDefaultRepaymentDate;

  /// No description provided for @reminderOnDate.
  ///
  /// In zh, this message translates to:
  /// **'当天'**
  String get reminderOnDate;

  /// No description provided for @reminderAdvanceDaysValue.
  ///
  /// In zh, this message translates to:
  /// **'{days} 天前'**
  String reminderAdvanceDaysValue(int days);

  /// No description provided for @reminderTimeLabel.
  ///
  /// In zh, this message translates to:
  /// **'提醒时间'**
  String get reminderTimeLabel;

  /// No description provided for @reminderFinancialPreview.
  ///
  /// In zh, this message translates to:
  /// **'近期信用账户状态'**
  String get reminderFinancialPreview;

  /// No description provided for @reminderScheduleDraftPreview.
  ///
  /// In zh, this message translates to:
  /// **'以下提醒时间为设置预览，保存后生效。'**
  String get reminderScheduleDraftPreview;

  /// No description provided for @reminderNextDatesDisabled.
  ///
  /// In zh, this message translates to:
  /// **'下次提醒：未开启账单日或还款日提醒'**
  String get reminderNextDatesDisabled;

  /// No description provided for @reminderNextDatesNone.
  ///
  /// In zh, this message translates to:
  /// **'下次提醒：暂无定时安排'**
  String get reminderNextDatesNone;

  /// 信用账户最早一条未来日期提醒；日期保留年份，避免跨年歧义。预算预警不属于固定时间提醒。
  ///
  /// In zh, this message translates to:
  /// **'下次提醒：{date} {time} · {type}'**
  String reminderNextScheduled(DateTime date, String time, String type);

  /// No description provided for @reminderNoCreditAccounts.
  ///
  /// In zh, this message translates to:
  /// **'还没有完整配置账单日和还款规则的信用账户。'**
  String get reminderNoCreditAccounts;

  /// No description provided for @reminderStatementToday.
  ///
  /// In zh, this message translates to:
  /// **'今天出账'**
  String get reminderStatementToday;

  /// No description provided for @reminderDaysUntilStatement.
  ///
  /// In zh, this message translates to:
  /// **'{days} 天后出账'**
  String reminderDaysUntilStatement(int days);

  /// No description provided for @reminderDueToday.
  ///
  /// In zh, this message translates to:
  /// **'今天到期'**
  String get reminderDueToday;

  /// No description provided for @reminderDaysUntilDue.
  ///
  /// In zh, this message translates to:
  /// **'{days} 天后还款'**
  String reminderDaysUntilDue(int days);

  /// No description provided for @reminderDueOverdue.
  ///
  /// In zh, this message translates to:
  /// **'已逾期 {days} 天'**
  String reminderDueOverdue(int days);

  /// No description provided for @reminderBilledAmount.
  ///
  /// In zh, this message translates to:
  /// **'本期已出账 {amount}'**
  String reminderBilledAmount(String amount);

  /// No description provided for @reminderOutstandingAmount.
  ///
  /// In zh, this message translates to:
  /// **'尚未还清 {amount}'**
  String reminderOutstandingAmount(String amount);

  /// No description provided for @reminderSettled.
  ///
  /// In zh, this message translates to:
  /// **'本期已结清'**
  String get reminderSettled;

  /// No description provided for @reminderMissingRate.
  ///
  /// In zh, this message translates to:
  /// **'缺少汇率，暂时无法计算合计'**
  String get reminderMissingRate;

  /// No description provided for @reminderBudgetWarning.
  ///
  /// In zh, this message translates to:
  /// **'账期预算已使用 {percent}%'**
  String reminderBudgetWarning(int percent);

  /// No description provided for @reminderBudgetUsage.
  ///
  /// In zh, this message translates to:
  /// **'账期预算已使用 {percent}%'**
  String reminderBudgetUsage(int percent);

  /// No description provided for @reminderBudgetReached.
  ///
  /// In zh, this message translates to:
  /// **'账期预算已达到'**
  String get reminderBudgetReached;

  /// No description provided for @reminderBudgetExceeded.
  ///
  /// In zh, this message translates to:
  /// **'账期预算已超出 {amount}'**
  String reminderBudgetExceeded(String amount);

  /// No description provided for @reminderDescSupported.
  ///
  /// In zh, this message translates to:
  /// **'提醒只在本机计算与发送。账期预算在 80%、达到和超出时分别提醒；账单日与还款日按提前天数和设定时刻提醒。部分手机（小米 / 华为 / OPPO / vivo 等）会限制后台，若长时间收不到，请在系统设置里允许通知，并把本应用加入省电 / 自启动白名单。可先用下方「发送测试通知」确认通知能否显示。'**
  String get reminderDescSupported;

  /// No description provided for @reminderDescUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'当前平台不支持本地通知，此设置仅在 Android / iOS 手机上生效。'**
  String get reminderDescUnsupported;

  /// No description provided for @reminderDailyAt.
  ///
  /// In zh, this message translates to:
  /// **'每日 {time}'**
  String reminderDailyAt(String time);

  /// No description provided for @recurringTitle.
  ///
  /// In zh, this message translates to:
  /// **'周期记账'**
  String get recurringTitle;

  /// No description provided for @recurringSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'打开应用时自动补记到期交易'**
  String get recurringSubtitle;

  /// No description provided for @recurringAddTooltip.
  ///
  /// In zh, this message translates to:
  /// **'新增规则'**
  String get recurringAddTooltip;

  /// No description provided for @recurringEmpty.
  ///
  /// In zh, this message translates to:
  /// **'还没有周期规则，点击右上角新增\n例如每月房租、每月工资'**
  String get recurringEmpty;

  /// No description provided for @nextRun.
  ///
  /// In zh, this message translates to:
  /// **'下次 {date}'**
  String nextRun(String date);

  /// No description provided for @recurringNewTitle.
  ///
  /// In zh, this message translates to:
  /// **'新增周期规则'**
  String get recurringNewTitle;

  /// No description provided for @recurringEditTitle.
  ///
  /// In zh, this message translates to:
  /// **'编辑周期规则'**
  String get recurringEditTitle;

  /// No description provided for @recurringDeleteTooltip.
  ///
  /// In zh, this message translates to:
  /// **'删除规则'**
  String get recurringDeleteTooltip;

  /// No description provided for @recurringDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除这条周期规则？'**
  String get recurringDeleteTitle;

  /// No description provided for @recurringDeleteMessage.
  ///
  /// In zh, this message translates to:
  /// **'删除后无法恢复这条规则。'**
  String get recurringDeleteMessage;

  /// No description provided for @tapToFill.
  ///
  /// In zh, this message translates to:
  /// **'点击填写'**
  String get tapToFill;

  /// No description provided for @addAccountFirst.
  ///
  /// In zh, this message translates to:
  /// **'请先添加账户'**
  String get addAccountFirst;

  /// No description provided for @frequencyLabel.
  ///
  /// In zh, this message translates to:
  /// **'频率'**
  String get frequencyLabel;

  /// No description provided for @startDateLabel.
  ///
  /// In zh, this message translates to:
  /// **'开始日期'**
  String get startDateLabel;

  /// No description provided for @pickFrequencyTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择频率'**
  String get pickFrequencyTitle;

  /// No description provided for @skipLabel.
  ///
  /// In zh, this message translates to:
  /// **'跳过'**
  String get skipLabel;

  /// No description provided for @startBookkeeping.
  ///
  /// In zh, this message translates to:
  /// **'开始记账'**
  String get startBookkeeping;

  /// No description provided for @nextStep.
  ///
  /// In zh, this message translates to:
  /// **'下一步'**
  String get nextStep;

  /// No description provided for @onboardWelcomeTitle.
  ///
  /// In zh, this message translates to:
  /// **'欢迎使用 Veri Fin'**
  String get onboardWelcomeTitle;

  /// No description provided for @onboardWelcomeDesc.
  ///
  /// In zh, this message translates to:
  /// **'一款完全免费、数据自主、本地优先的记账应用。\n\n你的账目只保存在本机，不上传服务器；可随时导出 JSON 备份或加密上传到自己的 WebDAV。\n\n下面用几步帮你快速开始。'**
  String get onboardWelcomeDesc;

  /// No description provided for @onboardAccountTitle.
  ///
  /// In zh, this message translates to:
  /// **'创建第一个账户'**
  String get onboardAccountTitle;

  /// No description provided for @onboardAccountDesc.
  ///
  /// In zh, this message translates to:
  /// **'账户是记账的基础，比如「现金」「工资卡」。填写名称与当前余额即可，也可以稍后在「资产」页添加。'**
  String get onboardAccountDesc;

  /// No description provided for @onboardAccountNameLabel.
  ///
  /// In zh, this message translates to:
  /// **'账户名称（可选）'**
  String get onboardAccountNameLabel;

  /// No description provided for @onboardAccountNameHint.
  ///
  /// In zh, this message translates to:
  /// **'如：现金 / 工资卡'**
  String get onboardAccountNameHint;

  /// No description provided for @onboardBalanceLabel.
  ///
  /// In zh, this message translates to:
  /// **'当前余额（可选）'**
  String get onboardBalanceLabel;

  /// No description provided for @onboardBudgetDesc.
  ///
  /// In zh, this message translates to:
  /// **'设定每月预算后，首页与看板会展示预算执行进度，帮你控制支出。留空则暂不设预算，之后可在首页预算卡随时修改。'**
  String get onboardBudgetDesc;

  /// No description provided for @onboardBudgetLabel.
  ///
  /// In zh, this message translates to:
  /// **'本月预算（可选）'**
  String get onboardBudgetLabel;

  /// No description provided for @onboardBudgetHint.
  ///
  /// In zh, this message translates to:
  /// **'如：3000'**
  String get onboardBudgetHint;

  /// No description provided for @onboardDoneTitle.
  ///
  /// In zh, this message translates to:
  /// **'一切就绪'**
  String get onboardDoneTitle;

  /// No description provided for @onboardDoneDesc.
  ///
  /// In zh, this message translates to:
  /// **'点击首页右下角的「+」即可快速记一笔。\n\n在「我的」页可以管理账本、分类、标签、周期记账，查看统计分析，设置记账提醒与数据备份。\n\n祝你记账愉快！'**
  String get onboardDoneDesc;

  /// No description provided for @legalUpdated.
  ///
  /// In zh, this message translates to:
  /// **'更新日期：{date}'**
  String legalUpdated(String date);

  /// No description provided for @privacyAndTerms.
  ///
  /// In zh, this message translates to:
  /// **'隐私政策与用户协议'**
  String get privacyAndTerms;

  /// No description provided for @agreeContinue.
  ///
  /// In zh, this message translates to:
  /// **'同意并继续'**
  String get agreeContinue;

  /// No description provided for @disagreeExit.
  ///
  /// In zh, this message translates to:
  /// **'不同意并退出'**
  String get disagreeExit;

  /// No description provided for @legalPrivacyPolicy.
  ///
  /// In zh, this message translates to:
  /// **'隐私政策'**
  String get legalPrivacyPolicy;

  /// No description provided for @legalUserAgreement.
  ///
  /// In zh, this message translates to:
  /// **'用户协议'**
  String get legalUserAgreement;

  /// No description provided for @profileCenterSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'个人中心'**
  String get profileCenterSubtitle;

  /// No description provided for @settingsTooltip.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get settingsTooltip;

  /// No description provided for @entryCountStat.
  ///
  /// In zh, this message translates to:
  /// **'交易笔数'**
  String get entryCountStat;

  /// No description provided for @bookkeepingMgmt.
  ///
  /// In zh, this message translates to:
  /// **'记账管理'**
  String get bookkeepingMgmt;

  /// No description provided for @ledgerLabel.
  ///
  /// In zh, this message translates to:
  /// **'账本'**
  String get ledgerLabel;

  /// No description provided for @categoryMgmt.
  ///
  /// In zh, this message translates to:
  /// **'分类管理'**
  String get categoryMgmt;

  /// No description provided for @tagMgmt.
  ///
  /// In zh, this message translates to:
  /// **'标签管理'**
  String get tagMgmt;

  /// No description provided for @countRules.
  ///
  /// In zh, this message translates to:
  /// **'{count} 条'**
  String countRules(int count);

  /// No description provided for @dataAndTools.
  ///
  /// In zh, this message translates to:
  /// **'数据与工具'**
  String get dataAndTools;

  /// No description provided for @reportShort.
  ///
  /// In zh, this message translates to:
  /// **'报表'**
  String get reportShort;

  /// No description provided for @notEnabled.
  ///
  /// In zh, this message translates to:
  /// **'未开启'**
  String get notEnabled;

  /// No description provided for @dataManagement.
  ///
  /// In zh, this message translates to:
  /// **'数据管理'**
  String get dataManagement;

  /// No description provided for @backupRestoreShort.
  ///
  /// In zh, this message translates to:
  /// **'备份 / 恢复'**
  String get backupRestoreShort;

  /// No description provided for @currentBookLabel.
  ///
  /// In zh, this message translates to:
  /// **'当前：{name}'**
  String currentBookLabel(String name);

  /// No description provided for @bookAdd.
  ///
  /// In zh, this message translates to:
  /// **'新增账本'**
  String get bookAdd;

  /// No description provided for @bookNameLabel.
  ///
  /// In zh, this message translates to:
  /// **'账本名称'**
  String get bookNameLabel;

  /// No description provided for @defaultBookLabel.
  ///
  /// In zh, this message translates to:
  /// **'默认账本'**
  String get defaultBookLabel;

  /// No description provided for @bookActions.
  ///
  /// In zh, this message translates to:
  /// **'账本操作'**
  String get bookActions;

  /// No description provided for @defaultBookUndeletable.
  ///
  /// In zh, this message translates to:
  /// **'默认账本不可删除'**
  String get defaultBookUndeletable;

  /// No description provided for @bookRenameTitle.
  ///
  /// In zh, this message translates to:
  /// **'重命名账本'**
  String get bookRenameTitle;

  /// No description provided for @bookDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除账本？'**
  String get bookDeleteTitle;

  /// No description provided for @bookDeleteMessage.
  ///
  /// In zh, this message translates to:
  /// **'账本「{name}」及其中交易会被删除，此操作无法恢复。'**
  String bookDeleteMessage(String name);

  /// No description provided for @categoryMgmtSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'支持多级分类，用于记账和统计'**
  String get categoryMgmtSubtitle;

  /// No description provided for @addTopCategory.
  ///
  /// In zh, this message translates to:
  /// **'新增顶级分类'**
  String get addTopCategory;

  /// No description provided for @addCategoryTitle.
  ///
  /// In zh, this message translates to:
  /// **'新增{type}分类'**
  String addCategoryTitle(String type);

  /// No description provided for @addSubCategoryTitle.
  ///
  /// In zh, this message translates to:
  /// **'在「{parent}」下新增子分类'**
  String addSubCategoryTitle(String parent);

  /// No description provided for @categoryNameLabel.
  ///
  /// In zh, this message translates to:
  /// **'分类名称'**
  String get categoryNameLabel;

  /// No description provided for @viewCategoryEntries.
  ///
  /// In zh, this message translates to:
  /// **'查看交易'**
  String get viewCategoryEntries;

  /// No description provided for @changeIcon.
  ///
  /// In zh, this message translates to:
  /// **'更换图标'**
  String get changeIcon;

  /// No description provided for @addSubCategory.
  ///
  /// In zh, this message translates to:
  /// **'新增子分类'**
  String get addSubCategory;

  /// No description provided for @moveTo.
  ///
  /// In zh, this message translates to:
  /// **'移动到…'**
  String get moveTo;

  /// No description provided for @deleteCategory.
  ///
  /// In zh, this message translates to:
  /// **'删除分类'**
  String get deleteCategory;

  /// No description provided for @noMoveTarget.
  ///
  /// In zh, this message translates to:
  /// **'没有可移动到的目标'**
  String get noMoveTarget;

  /// No description provided for @moveCategoryTitle.
  ///
  /// In zh, this message translates to:
  /// **'移动「{name}」到'**
  String moveCategoryTitle(String name);

  /// No description provided for @topCategory.
  ///
  /// In zh, this message translates to:
  /// **'顶级分类'**
  String get topCategory;

  /// No description provided for @cannotMoveHere.
  ///
  /// In zh, this message translates to:
  /// **'该分类无法移动到此处'**
  String get cannotMoveHere;

  /// No description provided for @mergeCategory.
  ///
  /// In zh, this message translates to:
  /// **'合并到其他分类'**
  String get mergeCategory;

  /// No description provided for @mergeCategoryPickTitle.
  ///
  /// In zh, this message translates to:
  /// **'把「{name}」合并到'**
  String mergeCategoryPickTitle(String name);

  /// No description provided for @mergeCategoryConfirmTitle.
  ///
  /// In zh, this message translates to:
  /// **'合并分类？'**
  String get mergeCategoryConfirmTitle;

  /// No description provided for @mergeCategoryConfirmMessage.
  ///
  /// In zh, this message translates to:
  /// **'「{source}」的 {count} 笔交易将并入「{target}」，合并后「{source}」会被删除，且不可撤销。'**
  String mergeCategoryConfirmMessage(String source, int count, String target);

  /// No description provided for @mergeCategoryConfirmButton.
  ///
  /// In zh, this message translates to:
  /// **'合并'**
  String get mergeCategoryConfirmButton;

  /// No description provided for @mergedCategoryResult.
  ///
  /// In zh, this message translates to:
  /// **'已把 {count} 笔交易并入「{target}」'**
  String mergedCategoryResult(int count, String target);

  /// No description provided for @mergeCategoryFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法合并该分类'**
  String get mergeCategoryFailed;

  /// No description provided for @renameCategoryTitle.
  ///
  /// In zh, this message translates to:
  /// **'重命名分类'**
  String get renameCategoryTitle;

  /// No description provided for @pickIconTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择图标'**
  String get pickIconTitle;

  /// No description provided for @iconSectionBuiltin.
  ///
  /// In zh, this message translates to:
  /// **'内置图标'**
  String get iconSectionBuiltin;

  /// No description provided for @iconSectionEmoji.
  ///
  /// In zh, this message translates to:
  /// **'Emoji'**
  String get iconSectionEmoji;

  /// No description provided for @iconEmojiHint.
  ///
  /// In zh, this message translates to:
  /// **'输入或粘贴一个 emoji'**
  String get iconEmojiHint;

  /// No description provided for @iconEmojiUse.
  ///
  /// In zh, this message translates to:
  /// **'使用'**
  String get iconEmojiUse;

  /// No description provided for @systemCategoryUndeletable.
  ///
  /// In zh, this message translates to:
  /// **'系统分类不能删除'**
  String get systemCategoryUndeletable;

  /// No description provided for @categoryInUse.
  ///
  /// In zh, this message translates to:
  /// **'已有 {count} 笔交易使用该分类，不能删除'**
  String categoryInUse(int count);

  /// No description provided for @categoryUsedByRecurring.
  ///
  /// In zh, this message translates to:
  /// **'该分类正被 {count} 条周期记账使用，请先修改或删除相关规则'**
  String categoryUsedByRecurring(int count);

  /// No description provided for @moveSubFirst.
  ///
  /// In zh, this message translates to:
  /// **'请先移动或删除其子分类'**
  String get moveSubFirst;

  /// No description provided for @keepOneCategory.
  ///
  /// In zh, this message translates to:
  /// **'至少需要保留一个分类'**
  String get keepOneCategory;

  /// No description provided for @deleteCategoryTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除分类？'**
  String get deleteCategoryTitle;

  /// No description provided for @deleteCategoryMessage.
  ///
  /// In zh, this message translates to:
  /// **'分类「{name}」删除后无法恢复。'**
  String deleteCategoryMessage(String name);

  /// No description provided for @categoryUndeletable.
  ///
  /// In zh, this message translates to:
  /// **'该分类暂时不能删除'**
  String get categoryUndeletable;

  /// No description provided for @catSubChildren.
  ///
  /// In zh, this message translates to:
  /// **'{type} · {children} 个子分类 · {count} 笔'**
  String catSubChildren(String type, int children, int count);

  /// No description provided for @catSubPlain.
  ///
  /// In zh, this message translates to:
  /// **'{type} · {count} 笔交易'**
  String catSubPlain(String type, int count);

  /// No description provided for @tagMgmtSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'记账时可给交易打多个标签'**
  String get tagMgmtSubtitle;

  /// No description provided for @tagGroupProject.
  ///
  /// In zh, this message translates to:
  /// **'项目'**
  String get tagGroupProject;

  /// No description provided for @tagGroupScene.
  ///
  /// In zh, this message translates to:
  /// **'场景'**
  String get tagGroupScene;

  /// No description provided for @tagGroupPurpose.
  ///
  /// In zh, this message translates to:
  /// **'用途'**
  String get tagGroupPurpose;

  /// No description provided for @tagGroupPerson.
  ///
  /// In zh, this message translates to:
  /// **'对象'**
  String get tagGroupPerson;

  /// No description provided for @tagGroupPlace.
  ///
  /// In zh, this message translates to:
  /// **'地点'**
  String get tagGroupPlace;

  /// No description provided for @tagGroupCustom.
  ///
  /// In zh, this message translates to:
  /// **'自定义'**
  String get tagGroupCustom;

  /// No description provided for @tagGroupAdd.
  ///
  /// In zh, this message translates to:
  /// **'新增维度'**
  String get tagGroupAdd;

  /// No description provided for @tagGroupChoose.
  ///
  /// In zh, this message translates to:
  /// **'选择维度'**
  String get tagGroupChoose;

  /// No description provided for @tagGroupMode.
  ///
  /// In zh, this message translates to:
  /// **'选择方式'**
  String get tagGroupMode;

  /// No description provided for @tagGroupSingle.
  ///
  /// In zh, this message translates to:
  /// **'单选'**
  String get tagGroupSingle;

  /// No description provided for @tagGroupMultiple.
  ///
  /// In zh, this message translates to:
  /// **'多选'**
  String get tagGroupMultiple;

  /// No description provided for @tagRulePlaceContains.
  ///
  /// In zh, this message translates to:
  /// **'原文包含地点'**
  String get tagRulePlaceContains;

  /// No description provided for @tagRuleStartDate.
  ///
  /// In zh, this message translates to:
  /// **'开始日期'**
  String get tagRuleStartDate;

  /// No description provided for @tagRuleEndDate.
  ///
  /// In zh, this message translates to:
  /// **'结束日期'**
  String get tagRuleEndDate;

  /// No description provided for @tagReportDimensionFilter.
  ///
  /// In zh, this message translates to:
  /// **'筛选标签维度'**
  String get tagReportDimensionFilter;

  /// No description provided for @tagReportCategoryFilter.
  ///
  /// In zh, this message translates to:
  /// **'筛选分类'**
  String get tagReportCategoryFilter;

  /// No description provided for @tagTemplatesTitle.
  ///
  /// In zh, this message translates to:
  /// **'标签模板'**
  String get tagTemplatesTitle;

  /// No description provided for @tagTemplateSave.
  ///
  /// In zh, this message translates to:
  /// **'保存为模板'**
  String get tagTemplateSave;

  /// No description provided for @tagTemplateName.
  ///
  /// In zh, this message translates to:
  /// **'模板名称'**
  String get tagTemplateName;

  /// No description provided for @tagAliasAdd.
  ///
  /// In zh, this message translates to:
  /// **'添加别名'**
  String get tagAliasAdd;

  /// No description provided for @tagArchive.
  ///
  /// In zh, this message translates to:
  /// **'归档标签'**
  String get tagArchive;

  /// No description provided for @tagRestore.
  ///
  /// In zh, this message translates to:
  /// **'恢复标签'**
  String get tagRestore;

  /// No description provided for @tagArchivedLabel.
  ///
  /// In zh, this message translates to:
  /// **'已归档'**
  String get tagArchivedLabel;

  /// No description provided for @tagMerge.
  ///
  /// In zh, this message translates to:
  /// **'合并标签'**
  String get tagMerge;

  /// No description provided for @tagMergeTarget.
  ///
  /// In zh, this message translates to:
  /// **'选择合并目标'**
  String get tagMergeTarget;

  /// No description provided for @tagMergeConfirm.
  ///
  /// In zh, this message translates to:
  /// **'将「{source}」合并到「{target}」？旧交易继续保留原标签 ID，但展示和统计使用目标标签。'**
  String tagMergeConfirm(String source, String target);

  /// No description provided for @projectsTitle.
  ///
  /// In zh, this message translates to:
  /// **'项目'**
  String get projectsTitle;

  /// No description provided for @projectsEmpty.
  ///
  /// In zh, this message translates to:
  /// **'暂无项目，点击右上角新增'**
  String get projectsEmpty;

  /// No description provided for @projectAdd.
  ///
  /// In zh, this message translates to:
  /// **'新增项目'**
  String get projectAdd;

  /// No description provided for @projectEdit.
  ///
  /// In zh, this message translates to:
  /// **'编辑项目'**
  String get projectEdit;

  /// No description provided for @projectName.
  ///
  /// In zh, this message translates to:
  /// **'项目名称'**
  String get projectName;

  /// No description provided for @projectBudget.
  ///
  /// In zh, this message translates to:
  /// **'项目预算（账本本位币）'**
  String get projectBudget;

  /// No description provided for @projectNote.
  ///
  /// In zh, this message translates to:
  /// **'备注'**
  String get projectNote;

  /// No description provided for @projectStatus.
  ///
  /// In zh, this message translates to:
  /// **'项目状态'**
  String get projectStatus;

  /// No description provided for @projectStatusActive.
  ///
  /// In zh, this message translates to:
  /// **'进行中'**
  String get projectStatusActive;

  /// No description provided for @projectStatusCompleted.
  ///
  /// In zh, this message translates to:
  /// **'已完成'**
  String get projectStatusCompleted;

  /// No description provided for @projectStatusArchived.
  ///
  /// In zh, this message translates to:
  /// **'已归档'**
  String get projectStatusArchived;

  /// No description provided for @projectInvalid.
  ///
  /// In zh, this message translates to:
  /// **'请检查项目名称、预算及日期范围'**
  String get projectInvalid;

  /// No description provided for @projectCategoryBreakdown.
  ///
  /// In zh, this message translates to:
  /// **'支出构成'**
  String get projectCategoryBreakdown;

  /// No description provided for @projectSpent.
  ///
  /// In zh, this message translates to:
  /// **'已花 {amount}'**
  String projectSpent(String amount);

  /// No description provided for @projectRemaining.
  ///
  /// In zh, this message translates to:
  /// **'剩余 {amount}'**
  String projectRemaining(String amount);

  /// No description provided for @projectBudgetValue.
  ///
  /// In zh, this message translates to:
  /// **'预算 {amount}'**
  String projectBudgetValue(String amount);

  /// No description provided for @projectStartValue.
  ///
  /// In zh, this message translates to:
  /// **'开始 {date}'**
  String projectStartValue(String date);

  /// No description provided for @projectEndValue.
  ///
  /// In zh, this message translates to:
  /// **'结束 {date}'**
  String projectEndValue(String date);

  /// No description provided for @projectEntries.
  ///
  /// In zh, this message translates to:
  /// **'关联交易 {count} 笔'**
  String projectEntries(int count);

  /// No description provided for @tagAdd.
  ///
  /// In zh, this message translates to:
  /// **'新增标签'**
  String get tagAdd;

  /// No description provided for @tagsEmpty.
  ///
  /// In zh, this message translates to:
  /// **'还没有标签，点击右上角新增'**
  String get tagsEmpty;

  /// No description provided for @deleteTag.
  ///
  /// In zh, this message translates to:
  /// **'删除标签'**
  String get deleteTag;

  /// No description provided for @tagRenameTitle.
  ///
  /// In zh, this message translates to:
  /// **'重命名标签'**
  String get tagRenameTitle;

  /// No description provided for @tagDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除标签？'**
  String get tagDeleteTitle;

  /// No description provided for @tagDeleteInUse.
  ///
  /// In zh, this message translates to:
  /// **'标签「{name}」正被 {count} 笔交易使用，删除后会从这些交易上移除。'**
  String tagDeleteInUse(String name, int count);

  /// No description provided for @tagDeleteMessage.
  ///
  /// In zh, this message translates to:
  /// **'标签「{name}」删除后无法恢复。'**
  String tagDeleteMessage(String name);

  /// No description provided for @personalInfo.
  ///
  /// In zh, this message translates to:
  /// **'个人信息'**
  String get personalInfo;

  /// No description provided for @profileAvatarTitle.
  ///
  /// In zh, this message translates to:
  /// **'个人头像'**
  String get profileAvatarTitle;

  /// No description provided for @profileChangeAvatar.
  ///
  /// In zh, this message translates to:
  /// **'点按更换头像'**
  String get profileChangeAvatar;

  /// No description provided for @profileBasicSection.
  ///
  /// In zh, this message translates to:
  /// **'基本资料'**
  String get profileBasicSection;

  /// No description provided for @profileDetailsSection.
  ///
  /// In zh, this message translates to:
  /// **'更多资料'**
  String get profileDetailsSection;

  /// No description provided for @nicknameLabel.
  ///
  /// In zh, this message translates to:
  /// **'昵称'**
  String get nicknameLabel;

  /// No description provided for @nicknameEmptyTitle.
  ///
  /// In zh, this message translates to:
  /// **'未设置昵称'**
  String get nicknameEmptyTitle;

  /// No description provided for @nicknameEmptyMessage.
  ///
  /// In zh, this message translates to:
  /// **'未设置昵称，将使用默认昵称「Veri Fin」。是否继续保存？'**
  String get nicknameEmptyMessage;

  /// No description provided for @bioLabel.
  ///
  /// In zh, this message translates to:
  /// **'简介'**
  String get bioLabel;

  /// No description provided for @genderLabel.
  ///
  /// In zh, this message translates to:
  /// **'性别'**
  String get genderLabel;

  /// No description provided for @birthdayLabel.
  ///
  /// In zh, this message translates to:
  /// **'生日'**
  String get birthdayLabel;

  /// No description provided for @birthdayClear.
  ///
  /// In zh, this message translates to:
  /// **'清除生日'**
  String get birthdayClear;

  /// No description provided for @cityLabel.
  ///
  /// In zh, this message translates to:
  /// **'城市'**
  String get cityLabel;

  /// No description provided for @occupationLabel.
  ///
  /// In zh, this message translates to:
  /// **'职业'**
  String get occupationLabel;

  /// No description provided for @pickGenderTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择性别'**
  String get pickGenderTitle;

  /// No description provided for @cropAvatarTitle.
  ///
  /// In zh, this message translates to:
  /// **'裁剪头像'**
  String get cropAvatarTitle;

  /// No description provided for @avatarGenerating.
  ///
  /// In zh, this message translates to:
  /// **'正在生成头像…'**
  String get avatarGenerating;

  /// No description provided for @profileDefaultBio.
  ///
  /// In zh, this message translates to:
  /// **'完全免费 · 数据自主'**
  String get profileDefaultBio;

  /// No description provided for @settingsTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get settingsTitle;

  /// No description provided for @settingsSectionAppearance.
  ///
  /// In zh, this message translates to:
  /// **'外观'**
  String get settingsSectionAppearance;

  /// No description provided for @settingsSectionAmountDisplay.
  ///
  /// In zh, this message translates to:
  /// **'金额显示'**
  String get settingsSectionAmountDisplay;

  /// No description provided for @settingsSectionGeneral.
  ///
  /// In zh, this message translates to:
  /// **'通用'**
  String get settingsSectionGeneral;

  /// No description provided for @settingsSectionBookkeeping.
  ///
  /// In zh, this message translates to:
  /// **'记账'**
  String get settingsSectionBookkeeping;

  /// No description provided for @settingsSectionAbout.
  ///
  /// In zh, this message translates to:
  /// **'关于'**
  String get settingsSectionAbout;

  /// No description provided for @themeMode.
  ///
  /// In zh, this message translates to:
  /// **'主题模式'**
  String get themeMode;

  /// No description provided for @hapticsLabel.
  ///
  /// In zh, this message translates to:
  /// **'触感反馈'**
  String get hapticsLabel;

  /// No description provided for @numberPadLayoutLabel.
  ///
  /// In zh, this message translates to:
  /// **'数字键盘布局'**
  String get numberPadLayoutLabel;

  /// No description provided for @numberPadLayoutPickerTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择数字键盘布局'**
  String get numberPadLayoutPickerTitle;

  /// No description provided for @numberPadLayoutStandard.
  ///
  /// In zh, this message translates to:
  /// **'标准布局'**
  String get numberPadLayoutStandard;

  /// No description provided for @numberPadLayoutPhone.
  ///
  /// In zh, this message translates to:
  /// **'电话布局'**
  String get numberPadLayoutPhone;

  /// Settings toggle: always show amounts with two decimal places
  ///
  /// In zh, this message translates to:
  /// **'金额保留两位小数'**
  String get amountTwoDecimalsLabel;

  /// Subtitle explaining the two-decimals toggle
  ///
  /// In zh, this message translates to:
  /// **'开启后金额始终显示两位小数（如 12 显示为 12.00）'**
  String get amountTwoDecimalsDesc;

  /// No description provided for @moneyUnitStyleLabel.
  ///
  /// In zh, this message translates to:
  /// **'货币单位样式'**
  String get moneyUnitStyleLabel;

  /// No description provided for @moneyUnitStyleSymbol.
  ///
  /// In zh, this message translates to:
  /// **'符号后置（100 ¥）'**
  String get moneyUnitStyleSymbol;

  /// No description provided for @moneyUnitStyleCode.
  ///
  /// In zh, this message translates to:
  /// **'代码前置（CNY 100）'**
  String get moneyUnitStyleCode;

  /// No description provided for @hideSingleCurrencyUnitLabel.
  ///
  /// In zh, this message translates to:
  /// **'单币种隐藏单位'**
  String get hideSingleCurrencyUnitLabel;

  /// No description provided for @hideSingleCurrencyUnitDesc.
  ///
  /// In zh, this message translates to:
  /// **'账本只使用一种货币时，不再标出币种（金额旁、页头、卡片角标与 AI 回答）'**
  String get hideSingleCurrencyUnitDesc;

  /// No description provided for @runningBalanceLabel.
  ///
  /// In zh, this message translates to:
  /// **'显示逐笔结余'**
  String get runningBalanceLabel;

  /// No description provided for @runningBalanceDesc.
  ///
  /// In zh, this message translates to:
  /// **'交易列表每行显示该账户在这笔交易后的余额'**
  String get runningBalanceDesc;

  /// No description provided for @runningBalancePrefix.
  ///
  /// In zh, this message translates to:
  /// **'余额 {amount}'**
  String runningBalancePrefix(Object amount);

  /// No description provided for @moneyUnitLabel.
  ///
  /// In zh, this message translates to:
  /// **'单位：{unit}'**
  String moneyUnitLabel(String unit);

  /// Settings toggle: auto-fill new entries from history
  ///
  /// In zh, this message translates to:
  /// **'自动识别'**
  String get autoSuggestLabel;

  /// Subtitle explaining the auto-suggest toggle
  ///
  /// In zh, this message translates to:
  /// **'记一笔时根据历史记账习惯，自动填写类型、分类、标签和备注'**
  String get autoSuggestDesc;

  /// No description provided for @appLockLabel.
  ///
  /// In zh, this message translates to:
  /// **'应用锁'**
  String get appLockLabel;

  /// No description provided for @enabledLabel.
  ///
  /// In zh, this message translates to:
  /// **'已开启'**
  String get enabledLabel;

  /// No description provided for @checkUpdate.
  ///
  /// In zh, this message translates to:
  /// **'检查更新'**
  String get checkUpdate;

  /// No description provided for @viewLabel.
  ///
  /// In zh, this message translates to:
  /// **'查看'**
  String get viewLabel;

  /// No description provided for @themePickerTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择主题模式'**
  String get themePickerTitle;

  /// No description provided for @dataMgmtSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'备份与恢复本地数据'**
  String get dataMgmtSubtitle;

  /// No description provided for @exportData.
  ///
  /// In zh, this message translates to:
  /// **'导出为文件'**
  String get exportData;

  /// No description provided for @jsonBackup.
  ///
  /// In zh, this message translates to:
  /// **'另存到系统下载目录'**
  String get jsonBackup;

  /// No description provided for @importData.
  ///
  /// In zh, this message translates to:
  /// **'从文件恢复'**
  String get importData;

  /// No description provided for @restoreFromFile.
  ///
  /// In zh, this message translates to:
  /// **'选择备份文件导入'**
  String get restoreFromFile;

  /// No description provided for @importFromSheets.
  ///
  /// In zh, this message translates to:
  /// **'导入账单'**
  String get importFromSheets;

  /// No description provided for @dataSectionLocalBackup.
  ///
  /// In zh, this message translates to:
  /// **'本地备份'**
  String get dataSectionLocalBackup;

  /// No description provided for @dataSectionMaintenance.
  ///
  /// In zh, this message translates to:
  /// **'应用维护'**
  String get dataSectionMaintenance;

  /// No description provided for @downloadCsvTemplate.
  ///
  /// In zh, this message translates to:
  /// **'下载 CSV 模板'**
  String get downloadCsvTemplate;

  /// No description provided for @excelHint.
  ///
  /// In zh, this message translates to:
  /// **'Excel 可另存为 CSV'**
  String get excelHint;

  /// No description provided for @importBillFile.
  ///
  /// In zh, this message translates to:
  /// **'导入账单文件'**
  String get importBillFile;

  /// No description provided for @importBillFileHint.
  ///
  /// In zh, this message translates to:
  /// **'支付宝 / 微信 / 薄荷'**
  String get importBillFileHint;

  /// No description provided for @selectBillSource.
  ///
  /// In zh, this message translates to:
  /// **'选择账单来源'**
  String get selectBillSource;

  /// No description provided for @selectBillSourceHint.
  ///
  /// In zh, this message translates to:
  /// **'先选平台，再选对应导出的文件，避免格式识别出错'**
  String get selectBillSourceHint;

  /// No description provided for @selectBillSourceNotice.
  ///
  /// In zh, this message translates to:
  /// **'受各平台导出文件的字段所限，部分账户信息（如余额、类型、卡号）可能与原软件不完全一致，导入后可在预览页手动核对调整。'**
  String get selectBillSourceNotice;

  /// No description provided for @platformAlipay.
  ///
  /// In zh, this message translates to:
  /// **'支付宝'**
  String get platformAlipay;

  /// No description provided for @platformAlipayHint.
  ///
  /// In zh, this message translates to:
  /// **'交易明细 CSV'**
  String get platformAlipayHint;

  /// No description provided for @platformWechat.
  ///
  /// In zh, this message translates to:
  /// **'微信'**
  String get platformWechat;

  /// No description provided for @platformWechatHint.
  ///
  /// In zh, this message translates to:
  /// **'支付账单 xlsx'**
  String get platformWechatHint;

  /// No description provided for @platformMint.
  ///
  /// In zh, this message translates to:
  /// **'薄荷记账'**
  String get platformMint;

  /// No description provided for @platformMintHint.
  ///
  /// In zh, this message translates to:
  /// **'账单 CSV'**
  String get platformMintHint;

  /// No description provided for @platformYimuBill.
  ///
  /// In zh, this message translates to:
  /// **'一木记账 · 账单'**
  String get platformYimuBill;

  /// No description provided for @platformYimuBillHint.
  ///
  /// In zh, this message translates to:
  /// **'账单导出（.xls）'**
  String get platformYimuBillHint;

  /// No description provided for @platformYimuTransfer.
  ///
  /// In zh, this message translates to:
  /// **'一木记账 · 转账还款'**
  String get platformYimuTransfer;

  /// No description provided for @platformYimuTransferHint.
  ///
  /// In zh, this message translates to:
  /// **'转账还款导出（.xls）'**
  String get platformYimuTransferHint;

  /// No description provided for @platformQianji.
  ///
  /// In zh, this message translates to:
  /// **'钱迹'**
  String get platformQianji;

  /// No description provided for @platformQianjiHint.
  ///
  /// In zh, this message translates to:
  /// **'明细导出 CSV'**
  String get platformQianjiHint;

  /// No description provided for @platformTally.
  ///
  /// In zh, this message translates to:
  /// **'Tally 记账'**
  String get platformTally;

  /// No description provided for @platformTallyHint.
  ///
  /// In zh, this message translates to:
  /// **'备份 zip'**
  String get platformTallyHint;

  /// No description provided for @platformCsvTemplate.
  ///
  /// In zh, this message translates to:
  /// **'CSV 模板'**
  String get platformCsvTemplate;

  /// No description provided for @platformCsvTemplateHint.
  ///
  /// In zh, this message translates to:
  /// **'本应用 CSV 模板'**
  String get platformCsvTemplateHint;

  /// No description provided for @importGroupSoftware.
  ///
  /// In zh, this message translates to:
  /// **'记账软件 / 支付平台'**
  String get importGroupSoftware;

  /// No description provided for @importGroupCsv.
  ///
  /// In zh, this message translates to:
  /// **'CSV 文件'**
  String get importGroupCsv;

  /// No description provided for @billImportGuideTitle.
  ///
  /// In zh, this message translates to:
  /// **'如何导出{source}账单'**
  String billImportGuideTitle(String source);

  /// No description provided for @alipayImportGuide.
  ///
  /// In zh, this message translates to:
  /// **'支付宝 App →「我的」→「账单」→ 右上角「…」→「开具交易流水证明」→「用于个人对账」→ 选择时间范围，通过邮箱收到 CSV 文件，下载到手机后在此选择。\n\n还款、理财、转账等「不计收支」记录会自动跳过，避免重复记账。菜单以实际 App 版本为准。'**
  String get alipayImportGuide;

  /// No description provided for @wechatImportGuide.
  ///
  /// In zh, this message translates to:
  /// **'微信 →「我」→「服务」→「钱包」→「账单」→ 右上「常见问题」→「下载账单」→「用于个人对账」→ 选择时间范围，通过邮箱收到 xlsx 文件，下载到手机后在此选择。\n\n提现、理财、还款等「中性交易」会自动跳过。菜单以实际 App 版本为准。'**
  String get wechatImportGuide;

  /// No description provided for @mintImportGuide.
  ///
  /// In zh, this message translates to:
  /// **'薄荷记账 App →「我的」→ 账本/数据设置 → 导出账单（CSV），保存到本机后在此选择。菜单以实际 App 版本为准。'**
  String get mintImportGuide;

  /// No description provided for @yimuBillImportGuide.
  ///
  /// In zh, this message translates to:
  /// **'一木记账 App →「我的」→「导入/导出」→「数据导出」→「账单导出」，选择 Excel（.xls）保存到本机后在此选择。\n\n只导入收支账单，分类按二级分类。转账请用另一个入口「一木记账 · 转账还款」。菜单以实际 App 版本为准。'**
  String get yimuBillImportGuide;

  /// No description provided for @yimuTransferImportGuide.
  ///
  /// In zh, this message translates to:
  /// **'一木记账 App →「我的」→「导入/导出」→「数据导出」→「转账还款导出」，选择 Excel（.xls）保存到本机后在此选择。\n\n导入转账记录，保留转出/转入账户与手续费。收支账单请用另一个入口「一木记账 · 账单」。菜单以实际 App 版本为准。'**
  String get yimuTransferImportGuide;

  /// No description provided for @qianjiImportGuide.
  ///
  /// In zh, this message translates to:
  /// **'钱迹 App →「我的」→「设置」→「备份与导出」→「导出账单」→ 选择「CSV」格式（明细）、时间范围为「全部」，得到 QianJi 开头的 .csv 文件，保存到本机后在此选择。\n\n支出、收入、转账、信用卡还款、退款、报销都会导入：退款按「关联账单」自动冲抵原支出（净额=原额−退款），分类按二级分类还原层级、标签一并导入。钱迹的「债务 / 借贷」记录（借出、收款、利息等）不会导入——本应用没有债务功能、无法忠实表达；这类多是「垫钱再收回」的一进一出，跳过不影响你的真实收支。菜单以实际 App 版本为准。'**
  String get qianjiImportGuide;

  /// No description provided for @tallyImportGuide.
  ///
  /// In zh, this message translates to:
  /// **'Tally 记账 App →「设置」→ 数据备份与恢复 →「导出备份」，得到 Tally 开头的 .zip 文件，保存到本机后在此选择。\n\n请选「备份 zip」而非 CSV「账单」导出：备份保留精确到秒的交易时间，收入/支出/转账、一级/二级分类、账户与备注都会一并导入（分类按二级分类）。菜单以实际 App 版本为准。'**
  String get tallyImportGuide;

  /// No description provided for @csvTemplateImportGuide.
  ///
  /// In zh, this message translates to:
  /// **'请先用本页「下载 CSV 模板」，按模板列填写后再导入。外币交易需填写币种，并提供本位币金额或汇率；跨币转账还需提供两端实际金额。含其他软件的列会导入失败。'**
  String get csvTemplateImportGuide;

  /// No description provided for @billImportCommonNote.
  ///
  /// In zh, this message translates to:
  /// **'交易会追加到当前账本，匹配不到的账户与分类按名称自动新建，不会删除现有数据。'**
  String get billImportCommonNote;

  /// No description provided for @backupToLocalDir.
  ///
  /// In zh, this message translates to:
  /// **'备份到本地目录'**
  String get backupToLocalDir;

  /// No description provided for @backupDirLabel.
  ///
  /// In zh, this message translates to:
  /// **'备份目录'**
  String get backupDirLabel;

  /// No description provided for @notChosen.
  ///
  /// In zh, this message translates to:
  /// **'未选择'**
  String get notChosen;

  /// No description provided for @backupNow.
  ///
  /// In zh, this message translates to:
  /// **'立即备份'**
  String get backupNow;

  /// No description provided for @clearBackupDir.
  ///
  /// In zh, this message translates to:
  /// **'清除备份目录'**
  String get clearBackupDir;

  /// No description provided for @clearBackupDirConfirm.
  ///
  /// In zh, this message translates to:
  /// **'清除后需要重新选择备份目录；已导出的备份文件不会被删除。'**
  String get clearBackupDirConfirm;

  /// No description provided for @stopLocalBackup.
  ///
  /// In zh, this message translates to:
  /// **'停止本地备份'**
  String get stopLocalBackup;

  /// No description provided for @autoBackup.
  ///
  /// In zh, this message translates to:
  /// **'自动备份'**
  String get autoBackup;

  /// No description provided for @backupFrequencyLabel.
  ///
  /// In zh, this message translates to:
  /// **'备份频率'**
  String get backupFrequencyLabel;

  /// No description provided for @backupIntervalLabel.
  ///
  /// In zh, this message translates to:
  /// **'备份间隔'**
  String get backupIntervalLabel;

  /// No description provided for @everyNHoursLabel.
  ///
  /// In zh, this message translates to:
  /// **'每 {n} 小时'**
  String everyNHoursLabel(int n);

  /// No description provided for @retentionLabel.
  ///
  /// In zh, this message translates to:
  /// **'保留份数'**
  String get retentionLabel;

  /// No description provided for @latestNCopies.
  ///
  /// In zh, this message translates to:
  /// **'最近 {n} 份'**
  String latestNCopies(int n);

  /// No description provided for @backupEncryption.
  ///
  /// In zh, this message translates to:
  /// **'备份加密'**
  String get backupEncryption;

  /// No description provided for @encryptionKey.
  ///
  /// In zh, this message translates to:
  /// **'加密密钥'**
  String get encryptionKey;

  /// No description provided for @clearEncryptionKey.
  ///
  /// In zh, this message translates to:
  /// **'清除加密密钥'**
  String get clearEncryptionKey;

  /// No description provided for @noEncryptHint.
  ///
  /// In zh, this message translates to:
  /// **'后续备份不加密'**
  String get noEncryptHint;

  /// No description provided for @webdavSection.
  ///
  /// In zh, this message translates to:
  /// **'WebDAV 云备份'**
  String get webdavSection;

  /// No description provided for @webdavServer.
  ///
  /// In zh, this message translates to:
  /// **'WebDAV 服务器'**
  String get webdavServer;

  /// No description provided for @configuredLabel.
  ///
  /// In zh, this message translates to:
  /// **'已配置'**
  String get configuredLabel;

  /// No description provided for @notConfigured.
  ///
  /// In zh, this message translates to:
  /// **'未配置'**
  String get notConfigured;

  /// No description provided for @uploadToWebdav.
  ///
  /// In zh, this message translates to:
  /// **'上传到 WebDAV'**
  String get uploadToWebdav;

  /// No description provided for @uploadNow.
  ///
  /// In zh, this message translates to:
  /// **'立即上传'**
  String get uploadNow;

  /// No description provided for @restoreFromWebdav.
  ///
  /// In zh, this message translates to:
  /// **'从 WebDAV 恢复'**
  String get restoreFromWebdav;

  /// No description provided for @chooseBackup.
  ///
  /// In zh, this message translates to:
  /// **'选择备份'**
  String get chooseBackup;

  /// No description provided for @autoUploadWebdav.
  ///
  /// In zh, this message translates to:
  /// **'自动上传到 WebDAV'**
  String get autoUploadWebdav;

  /// No description provided for @clearWebdav.
  ///
  /// In zh, this message translates to:
  /// **'清除 WebDAV 配置'**
  String get clearWebdav;

  /// No description provided for @disconnectLabel.
  ///
  /// In zh, this message translates to:
  /// **'断开连接'**
  String get disconnectLabel;

  /// No description provided for @resetData.
  ///
  /// In zh, this message translates to:
  /// **'初始化数据'**
  String get resetData;

  /// No description provided for @deleteAllLocal.
  ///
  /// In zh, this message translates to:
  /// **'删除所有本地数据'**
  String get deleteAllLocal;

  /// No description provided for @neverBackedUp.
  ///
  /// In zh, this message translates to:
  /// **'尚未备份'**
  String get neverBackedUp;

  /// No description provided for @lastBackupAt.
  ///
  /// In zh, this message translates to:
  /// **'上次 {time}'**
  String lastBackupAt(String time);

  /// No description provided for @chosenBackupDir.
  ///
  /// In zh, this message translates to:
  /// **'已选择备份目录：{label}'**
  String chosenBackupDir(String label);

  /// No description provided for @backedUpFile.
  ///
  /// In zh, this message translates to:
  /// **'已备份：{name}'**
  String backedUpFile(String name);

  /// No description provided for @backupFailedRetry.
  ///
  /// In zh, this message translates to:
  /// **'备份操作失败，请稍后再试'**
  String get backupFailedRetry;

  /// No description provided for @backupVerifyFailed.
  ///
  /// In zh, this message translates to:
  /// **'备份写入后校验未通过（文件可能已损坏），请重试或更换备份目录'**
  String get backupVerifyFailed;

  /// No description provided for @pickBackupFrequency.
  ///
  /// In zh, this message translates to:
  /// **'选择自动备份频率'**
  String get pickBackupFrequency;

  /// No description provided for @backupIntervalTitle.
  ///
  /// In zh, this message translates to:
  /// **'每隔多久备份一次'**
  String get backupIntervalTitle;

  /// No description provided for @retentionTitle.
  ///
  /// In zh, this message translates to:
  /// **'保留最近几份备份'**
  String get retentionTitle;

  /// No description provided for @encryptedSuffix.
  ///
  /// In zh, this message translates to:
  /// **'（已加密）'**
  String get encryptedSuffix;

  /// No description provided for @exportedTo.
  ///
  /// In zh, this message translates to:
  /// **'已导出本地数据备份{hint}，位置：下载目录'**
  String exportedTo(String hint);

  /// No description provided for @exportFailed.
  ///
  /// In zh, this message translates to:
  /// **'导出失败，请稍后再试'**
  String get exportFailed;

  /// No description provided for @enterBackupKeyTitle.
  ///
  /// In zh, this message translates to:
  /// **'输入备份密钥'**
  String get enterBackupKeyTitle;

  /// No description provided for @enterBackupKeyMessage.
  ///
  /// In zh, this message translates to:
  /// **'该备份已加密，请输入导出时设置的密钥。'**
  String get enterBackupKeyMessage;

  /// No description provided for @backupKeyLabel.
  ///
  /// In zh, this message translates to:
  /// **'备份密钥'**
  String get backupKeyLabel;

  /// No description provided for @changeKeyTitle.
  ///
  /// In zh, this message translates to:
  /// **'修改加密密钥'**
  String get changeKeyTitle;

  /// No description provided for @setKeyTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置加密密钥'**
  String get setKeyTitle;

  /// No description provided for @setKeyMessage.
  ///
  /// In zh, this message translates to:
  /// **'设置后，导出与备份文件会用该密钥加密；导入时需要输入相同密钥。密钥仅存于本机，忘记只能清除后重设。'**
  String get setKeyMessage;

  /// No description provided for @keyMinLabel.
  ///
  /// In zh, this message translates to:
  /// **'密钥（至少 4 位）'**
  String get keyMinLabel;

  /// No description provided for @keyRepeatLabel.
  ///
  /// In zh, this message translates to:
  /// **'再次输入密钥'**
  String get keyRepeatLabel;

  /// No description provided for @keyTooShort.
  ///
  /// In zh, this message translates to:
  /// **'密钥至少 4 位'**
  String get keyTooShort;

  /// No description provided for @keyMismatch.
  ///
  /// In zh, this message translates to:
  /// **'两次输入不一致'**
  String get keyMismatch;

  /// No description provided for @keySet.
  ///
  /// In zh, this message translates to:
  /// **'已设置备份加密密钥'**
  String get keySet;

  /// No description provided for @clearKeyTitle.
  ///
  /// In zh, this message translates to:
  /// **'清除加密密钥？'**
  String get clearKeyTitle;

  /// No description provided for @clearKeyMessage.
  ///
  /// In zh, this message translates to:
  /// **'清除后新的导出与备份将不再加密。已经用旧密钥加密的备份文件，导入时仍需输入当时的密钥。'**
  String get clearKeyMessage;

  /// No description provided for @clearLabel.
  ///
  /// In zh, this message translates to:
  /// **'清除'**
  String get clearLabel;

  /// No description provided for @webdavUrlLabel.
  ///
  /// In zh, this message translates to:
  /// **'服务器目录地址'**
  String get webdavUrlLabel;

  /// No description provided for @webdavUserLabel.
  ///
  /// In zh, this message translates to:
  /// **'账号'**
  String get webdavUserLabel;

  /// No description provided for @webdavPassLabel.
  ///
  /// In zh, this message translates to:
  /// **'密码'**
  String get webdavPassLabel;

  /// No description provided for @testingConnection.
  ///
  /// In zh, this message translates to:
  /// **'正在测试连接...'**
  String get testingConnection;

  /// No description provided for @connectionOk.
  ///
  /// In zh, this message translates to:
  /// **'连接成功'**
  String get connectionOk;

  /// No description provided for @connectionFailed.
  ///
  /// In zh, this message translates to:
  /// **'连接失败：{error}'**
  String connectionFailed(String error);

  /// No description provided for @testConnection.
  ///
  /// In zh, this message translates to:
  /// **'测试连接'**
  String get testConnection;

  /// No description provided for @fillServerUrl.
  ///
  /// In zh, this message translates to:
  /// **'请填写服务器地址'**
  String get fillServerUrl;

  /// No description provided for @webdavSaved.
  ///
  /// In zh, this message translates to:
  /// **'已保存 WebDAV 配置'**
  String get webdavSaved;

  /// No description provided for @fabActionTitle.
  ///
  /// In zh, this message translates to:
  /// **'记一笔按钮'**
  String get fabActionTitle;

  /// No description provided for @fabActionPickerTitle.
  ///
  /// In zh, this message translates to:
  /// **'记一笔按钮行为'**
  String get fabActionPickerTitle;

  /// No description provided for @fabModeManual.
  ///
  /// In zh, this message translates to:
  /// **'手动记账'**
  String get fabModeManual;

  /// No description provided for @fabModeAi.
  ///
  /// In zh, this message translates to:
  /// **'AI 记账'**
  String get fabModeAi;

  /// No description provided for @fabModeManualTapAiLongPress.
  ///
  /// In zh, this message translates to:
  /// **'点击手动 · 长按 AI'**
  String get fabModeManualTapAiLongPress;

  /// No description provided for @defaultAccountTitle.
  ///
  /// In zh, this message translates to:
  /// **'默认账户'**
  String get defaultAccountTitle;

  /// No description provided for @defaultAccountPickerTitle.
  ///
  /// In zh, this message translates to:
  /// **'默认付款账户'**
  String get defaultAccountPickerTitle;

  /// No description provided for @defaultAccountNone.
  ///
  /// In zh, this message translates to:
  /// **'无默认账户'**
  String get defaultAccountNone;

  /// No description provided for @defaultAccountNoneHint.
  ///
  /// In zh, this message translates to:
  /// **'记账时不预选账户'**
  String get defaultAccountNoneHint;

  /// No description provided for @setAsDefaultAccount.
  ///
  /// In zh, this message translates to:
  /// **'设为默认账户'**
  String get setAsDefaultAccount;

  /// No description provided for @setAsDefaultAccountHint.
  ///
  /// In zh, this message translates to:
  /// **'记账时默认用此账户付款'**
  String get setAsDefaultAccountHint;

  /// No description provided for @calcIncomplete.
  ///
  /// In zh, this message translates to:
  /// **'算式不完整'**
  String get calcIncomplete;

  /// No description provided for @numberPadMax.
  ///
  /// In zh, this message translates to:
  /// **'最多 {amount}'**
  String numberPadMax(String amount);

  /// No description provided for @aiSettingsTitle.
  ///
  /// In zh, this message translates to:
  /// **'AI 设置'**
  String get aiSettingsTitle;

  /// No description provided for @aiConfigured.
  ///
  /// In zh, this message translates to:
  /// **'已配置'**
  String get aiConfigured;

  /// No description provided for @aiNotConfigured.
  ///
  /// In zh, this message translates to:
  /// **'未配置'**
  String get aiNotConfigured;

  /// No description provided for @aiChatTitle.
  ///
  /// In zh, this message translates to:
  /// **'AI 财务助理'**
  String get aiChatTitle;

  /// No description provided for @aiChatClearHistory.
  ///
  /// In zh, this message translates to:
  /// **'清空聊天记录'**
  String get aiChatClearHistory;

  /// No description provided for @aiChatHistoryLocalOnly.
  ///
  /// In zh, this message translates to:
  /// **'对话只存本机，不含在备份内'**
  String get aiChatHistoryLocalOnly;

  /// No description provided for @aiChatClearMessage.
  ///
  /// In zh, this message translates to:
  /// **'将删除当前所有对话，无法恢复。'**
  String get aiChatClearMessage;

  /// No description provided for @aiChatClearConfirm.
  ///
  /// In zh, this message translates to:
  /// **'清空'**
  String get aiChatClearConfirm;

  /// No description provided for @aiChatThinking.
  ///
  /// In zh, this message translates to:
  /// **'思考中…'**
  String get aiChatThinking;

  /// No description provided for @aiChatQuerying.
  ///
  /// In zh, this message translates to:
  /// **'正在查询…'**
  String get aiChatQuerying;

  /// No description provided for @aiChatUnconfiguredHint.
  ///
  /// In zh, this message translates to:
  /// **'先配置 AI，才能开始对话查询账目'**
  String get aiChatUnconfiguredHint;

  /// No description provided for @aiChatGoConfigure.
  ///
  /// In zh, this message translates to:
  /// **'去配置 AI'**
  String get aiChatGoConfigure;

  /// No description provided for @aiChatEmptyTitle.
  ///
  /// In zh, this message translates to:
  /// **'问问 AI 你的账目'**
  String get aiChatEmptyTitle;

  /// No description provided for @aiChatInputHint.
  ///
  /// In zh, this message translates to:
  /// **'问问你的账目…'**
  String get aiChatInputHint;

  /// No description provided for @aiChatHintTopCategory.
  ///
  /// In zh, this message translates to:
  /// **'这个月花最多的是哪些分类？'**
  String get aiChatHintTopCategory;

  /// No description provided for @aiChatHintLargeExpense.
  ///
  /// In zh, this message translates to:
  /// **'最近三个月有哪些大额支出？'**
  String get aiChatHintLargeExpense;

  /// No description provided for @aiChatHintMonthSummary.
  ///
  /// In zh, this message translates to:
  /// **'本月收支情况怎么样？'**
  String get aiChatHintMonthSummary;

  /// No description provided for @aiChatNoData.
  ///
  /// In zh, this message translates to:
  /// **'暂无数据'**
  String get aiChatNoData;

  /// No description provided for @aiChatNoMatchingTx.
  ///
  /// In zh, this message translates to:
  /// **'无匹配交易'**
  String get aiChatNoMatchingTx;

  /// No description provided for @aiClearConfig.
  ///
  /// In zh, this message translates to:
  /// **'清空配置'**
  String get aiClearConfig;

  /// No description provided for @aiClearConfigMessage.
  ///
  /// In zh, this message translates to:
  /// **'将清空请求地址、API Key 与模型。清空后需重新填写才能使用 AI 功能。'**
  String get aiClearConfigMessage;

  /// No description provided for @aiConfigCleared.
  ///
  /// In zh, this message translates to:
  /// **'配置已清空'**
  String get aiConfigCleared;

  /// No description provided for @aiSettingsIntro.
  ///
  /// In zh, this message translates to:
  /// **'填写任意 OpenAI 兼容服务的请求地址、API Key 与模型。你的输入只会发送到这里配置的服务，配置只存本机、不进备份。'**
  String get aiSettingsIntro;

  /// No description provided for @aiBaseUrlLabel.
  ///
  /// In zh, this message translates to:
  /// **'请求地址（Base URL）'**
  String get aiBaseUrlLabel;

  /// No description provided for @aiBaseUrlHint.
  ///
  /// In zh, this message translates to:
  /// **'如 https://api.openai.com/v1'**
  String get aiBaseUrlHint;

  /// No description provided for @aiApiKeyLabel.
  ///
  /// In zh, this message translates to:
  /// **'API Key'**
  String get aiApiKeyLabel;

  /// No description provided for @aiModelLabel.
  ///
  /// In zh, this message translates to:
  /// **'模型'**
  String get aiModelLabel;

  /// No description provided for @aiModelHint.
  ///
  /// In zh, this message translates to:
  /// **'如 gpt-4o-mini'**
  String get aiModelHint;

  /// No description provided for @aiFillAllFields.
  ///
  /// In zh, this message translates to:
  /// **'请填写请求地址、API Key 与模型'**
  String get aiFillAllFields;

  /// No description provided for @aiSettingsSaved.
  ///
  /// In zh, this message translates to:
  /// **'保存成功'**
  String get aiSettingsSaved;

  /// No description provided for @aiToolModeTitle.
  ///
  /// In zh, this message translates to:
  /// **'工具调用协议'**
  String get aiToolModeTitle;

  /// No description provided for @aiToolModeAuto.
  ///
  /// In zh, this message translates to:
  /// **'自动（推荐）'**
  String get aiToolModeAuto;

  /// No description provided for @aiToolModeNative.
  ///
  /// In zh, this message translates to:
  /// **'原生 Tool Calls'**
  String get aiToolModeNative;

  /// No description provided for @aiToolModePrompt.
  ///
  /// In zh, this message translates to:
  /// **'兼容模式'**
  String get aiToolModePrompt;

  /// No description provided for @aiToolModeAutoHint.
  ///
  /// In zh, this message translates to:
  /// **'优先使用原生协议，不支持时自动兼容'**
  String get aiToolModeAutoHint;

  /// No description provided for @aiToolModeNativeHint.
  ///
  /// In zh, this message translates to:
  /// **'强制使用结构化 Tool Calls'**
  String get aiToolModeNativeHint;

  /// No description provided for @aiToolModePromptHint.
  ///
  /// In zh, this message translates to:
  /// **'用于不支持原生工具调用的模型或中转服务'**
  String get aiToolModePromptHint;

  /// No description provided for @aiDetectCapabilities.
  ///
  /// In zh, this message translates to:
  /// **'检测能力'**
  String get aiDetectCapabilities;

  /// No description provided for @aiDetectingCapabilities.
  ///
  /// In zh, this message translates to:
  /// **'正在检测连接、流式输出与 Tool Calls…'**
  String get aiDetectingCapabilities;

  /// No description provided for @aiConnectionReady.
  ///
  /// In zh, this message translates to:
  /// **'连接正常'**
  String get aiConnectionReady;

  /// No description provided for @aiStreamingReady.
  ///
  /// In zh, this message translates to:
  /// **'流式输出正常'**
  String get aiStreamingReady;

  /// No description provided for @aiNativeToolsSupported.
  ///
  /// In zh, this message translates to:
  /// **'原生 Tool Calls：支持'**
  String get aiNativeToolsSupported;

  /// No description provided for @aiNativeToolsUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'原生 Tool Calls：不支持，将使用兼容模式'**
  String get aiNativeToolsUnsupported;

  /// No description provided for @aiActualProtocolNative.
  ///
  /// In zh, this message translates to:
  /// **'实际协议：原生 Tool Calls'**
  String get aiActualProtocolNative;

  /// No description provided for @aiActualProtocolPrompt.
  ///
  /// In zh, this message translates to:
  /// **'实际协议：兼容模式'**
  String get aiActualProtocolPrompt;

  /// No description provided for @aiActualProtocolAuto.
  ///
  /// In zh, this message translates to:
  /// **'实际协议：自动检测'**
  String get aiActualProtocolAuto;

  /// No description provided for @aiCapabilityProbeNotice.
  ///
  /// In zh, this message translates to:
  /// **'能力检测会发起少量测试请求，但不会发送任何账目数据。'**
  String get aiCapabilityProbeNotice;

  /// No description provided for @aiStepRunning.
  ///
  /// In zh, this message translates to:
  /// **'调用中'**
  String get aiStepRunning;

  /// No description provided for @aiStepSucceeded.
  ///
  /// In zh, this message translates to:
  /// **'完成'**
  String get aiStepSucceeded;

  /// No description provided for @aiStepFailed.
  ///
  /// In zh, this message translates to:
  /// **'失败'**
  String get aiStepFailed;

  /// No description provided for @aiStepRetrying.
  ///
  /// In zh, this message translates to:
  /// **'重试中'**
  String get aiStepRetrying;

  /// No description provided for @aiToolSummary.
  ///
  /// In zh, this message translates to:
  /// **'查询收支汇总'**
  String get aiToolSummary;

  /// No description provided for @aiToolCategoryRanking.
  ///
  /// In zh, this message translates to:
  /// **'查询分类排行'**
  String get aiToolCategoryRanking;

  /// No description provided for @aiToolTagRanking.
  ///
  /// In zh, this message translates to:
  /// **'查询标签排行'**
  String get aiToolTagRanking;

  /// No description provided for @aiToolQueryTransactions.
  ///
  /// In zh, this message translates to:
  /// **'查询交易明细'**
  String get aiToolQueryTransactions;

  /// No description provided for @aiToolLargestTransactions.
  ///
  /// In zh, this message translates to:
  /// **'查询大额交易'**
  String get aiToolLargestTransactions;

  /// No description provided for @aiToolTrend.
  ///
  /// In zh, this message translates to:
  /// **'查询收支趋势'**
  String get aiToolTrend;

  /// No description provided for @aiToolCompare.
  ///
  /// In zh, this message translates to:
  /// **'查询环比同比'**
  String get aiToolCompare;

  /// No description provided for @aiToolAccountsOverview.
  ///
  /// In zh, this message translates to:
  /// **'查询账户余额'**
  String get aiToolAccountsOverview;

  /// No description provided for @aiToolNetWorth.
  ///
  /// In zh, this message translates to:
  /// **'查询净资产'**
  String get aiToolNetWorth;

  /// No description provided for @aiToolCreditCardBill.
  ///
  /// In zh, this message translates to:
  /// **'查询信用卡账单'**
  String get aiToolCreditCardBill;

  /// No description provided for @aiToolBudgetStatus.
  ///
  /// In zh, this message translates to:
  /// **'查询预算执行'**
  String get aiToolBudgetStatus;

  /// No description provided for @aiToolUnknown.
  ///
  /// In zh, this message translates to:
  /// **'调用只读工具'**
  String get aiToolUnknown;

  /// No description provided for @aiAgentRetryTitle.
  ///
  /// In zh, this message translates to:
  /// **'正在重新连接'**
  String get aiAgentRetryTitle;

  /// No description provided for @aiAgentRetryNetwork.
  ///
  /// In zh, this message translates to:
  /// **'连接中断，正在安全重试'**
  String get aiAgentRetryNetwork;

  /// No description provided for @aiAgentRetryProtocol.
  ///
  /// In zh, this message translates to:
  /// **'端点不支持原生 Tool Calls，正在切换兼容模式'**
  String get aiAgentRetryProtocol;

  /// No description provided for @aiAgentRetryResource.
  ///
  /// In zh, this message translates to:
  /// **'服务暂时繁忙，正在重试'**
  String get aiAgentRetryResource;

  /// No description provided for @aiStepKeyword.
  ///
  /// In zh, this message translates to:
  /// **'关键词“{keyword}”'**
  String aiStepKeyword(String keyword);

  /// No description provided for @aiStepLimit.
  ///
  /// In zh, this message translates to:
  /// **'最多 {count} 条'**
  String aiStepLimit(int count);

  /// No description provided for @aiStepTransactionsFound.
  ///
  /// In zh, this message translates to:
  /// **'找到 {count} 笔交易'**
  String aiStepTransactionsFound(int count);

  /// No description provided for @aiStepItemsFound.
  ///
  /// In zh, this message translates to:
  /// **'得到 {count} 项结果'**
  String aiStepItemsFound(int count);

  /// No description provided for @aiStepDataReady.
  ///
  /// In zh, this message translates to:
  /// **'数据已准备'**
  String get aiStepDataReady;

  /// No description provided for @aiRangeLastMonth.
  ///
  /// In zh, this message translates to:
  /// **'上月'**
  String get aiRangeLastMonth;

  /// No description provided for @aiRangeThisYear.
  ///
  /// In zh, this message translates to:
  /// **'今年'**
  String get aiRangeThisYear;

  /// No description provided for @aiRangeLastYear.
  ///
  /// In zh, this message translates to:
  /// **'去年'**
  String get aiRangeLastYear;

  /// No description provided for @aiRangeLast7Days.
  ///
  /// In zh, this message translates to:
  /// **'最近 7 天'**
  String get aiRangeLast7Days;

  /// No description provided for @aiRangeLast30Days.
  ///
  /// In zh, this message translates to:
  /// **'最近 30 天'**
  String get aiRangeLast30Days;

  /// No description provided for @aiRangeLast3Months.
  ///
  /// In zh, this message translates to:
  /// **'最近 3 个月'**
  String get aiRangeLast3Months;

  /// No description provided for @aiRangeLast6Months.
  ///
  /// In zh, this message translates to:
  /// **'最近 6 个月'**
  String get aiRangeLast6Months;

  /// No description provided for @aiRangeLast12Months.
  ///
  /// In zh, this message translates to:
  /// **'最近 12 个月'**
  String get aiRangeLast12Months;

  /// No description provided for @aiTypeExpense.
  ///
  /// In zh, this message translates to:
  /// **'支出'**
  String get aiTypeExpense;

  /// No description provided for @aiTypeIncome.
  ///
  /// In zh, this message translates to:
  /// **'收入'**
  String get aiTypeIncome;

  /// No description provided for @aiTypeTransfer.
  ///
  /// In zh, this message translates to:
  /// **'转账'**
  String get aiTypeTransfer;

  /// No description provided for @aiRetryAnswer.
  ///
  /// In zh, this message translates to:
  /// **'重新回答'**
  String get aiRetryAnswer;

  /// No description provided for @aiPrivacyNotice.
  ///
  /// In zh, this message translates to:
  /// **'AI 功能会把你输入的文字，以及回答问题所需的只读账目查询摘要发送到你配置的第三方服务；配置和完整账目仍只存本机。'**
  String get aiPrivacyNotice;

  /// No description provided for @aiOptionalNotice.
  ///
  /// In zh, this message translates to:
  /// **'AI 是可选功能：不配置也能正常记账、看报表和备份。'**
  String get aiOptionalNotice;

  /// No description provided for @aiEntryTitle.
  ///
  /// In zh, this message translates to:
  /// **'AI 记账'**
  String get aiEntryTitle;

  /// No description provided for @aiEntryInputHint.
  ///
  /// In zh, this message translates to:
  /// **'用一句话描述，例如「昨天打车 32」'**
  String get aiEntryInputHint;

  /// No description provided for @aiEntryParse.
  ///
  /// In zh, this message translates to:
  /// **'解析'**
  String get aiEntryParse;

  /// No description provided for @aiEntryParsing.
  ///
  /// In zh, this message translates to:
  /// **'正在解析…'**
  String get aiEntryParsing;

  /// No description provided for @aiEntryEmptyInput.
  ///
  /// In zh, this message translates to:
  /// **'请先输入一句话'**
  String get aiEntryEmptyInput;

  /// No description provided for @aiEntryNotConfiguredTitle.
  ///
  /// In zh, this message translates to:
  /// **'尚未配置 AI'**
  String get aiEntryNotConfiguredTitle;

  /// No description provided for @aiEntryNotConfiguredBody.
  ///
  /// In zh, this message translates to:
  /// **'请先在「我的 → 设置 → AI 设置」中填写请求地址、API Key 与模型。'**
  String get aiEntryNotConfiguredBody;

  /// No description provided for @aiEntryGoToSettings.
  ///
  /// In zh, this message translates to:
  /// **'去设置'**
  String get aiEntryGoToSettings;

  /// No description provided for @aiEntryReviewHint.
  ///
  /// In zh, this message translates to:
  /// **'已由 AI 解析为草稿，确认或修改后保存'**
  String get aiEntryReviewHint;

  /// No description provided for @aiEntryNoResult.
  ///
  /// In zh, this message translates to:
  /// **'AI 未返回可识别的结果，请换种说法再试'**
  String get aiEntryNoResult;

  /// No description provided for @aiEntryNoAmount.
  ///
  /// In zh, this message translates to:
  /// **'未能识别金额，请在描述中说明金额，例如「打车 32」'**
  String get aiEntryNoAmount;

  /// No description provided for @aiWarningCategoryUnmatched.
  ///
  /// In zh, this message translates to:
  /// **'分类未匹配，已用默认分类，请确认'**
  String get aiWarningCategoryUnmatched;

  /// No description provided for @aiWarningAccountUnmatched.
  ///
  /// In zh, this message translates to:
  /// **'账户未匹配，已置为无账户，请确认'**
  String get aiWarningAccountUnmatched;

  /// No description provided for @aiWarningCurrencyUnmatched.
  ///
  /// In zh, this message translates to:
  /// **'币种未识别，已回退到账户币种或本位币，请确认'**
  String get aiWarningCurrencyUnmatched;

  /// No description provided for @screenshotEntryButton.
  ///
  /// In zh, this message translates to:
  /// **'截图识账'**
  String get screenshotEntryButton;

  /// No description provided for @screenshotEntryUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'当前设备不支持图片文字识别'**
  String get screenshotEntryUnsupported;

  /// No description provided for @screenshotEntryNoText.
  ///
  /// In zh, this message translates to:
  /// **'没有从图片里识别到文字，请换一张更清晰的截图'**
  String get screenshotEntryNoText;

  /// No description provided for @captureEntryRecognizing.
  ///
  /// In zh, this message translates to:
  /// **'正在识别账单内容…'**
  String get captureEntryRecognizing;

  /// No description provided for @captureEntryNoTransaction.
  ///
  /// In zh, this message translates to:
  /// **'没有识别到交易，请确认内容是账单截图或账单文本'**
  String get captureEntryNoTransaction;

  /// No description provided for @captureEntryFailedTitle.
  ///
  /// In zh, this message translates to:
  /// **'识别失败'**
  String get captureEntryFailedTitle;

  /// No description provided for @captureEntryPrivacyNotice.
  ///
  /// In zh, this message translates to:
  /// **'识别在本机完成，图片不会上传；识别出的文字会发送到你配置的 AI 服务解析。'**
  String get captureEntryPrivacyNotice;

  /// No description provided for @uploadingWebdav.
  ///
  /// In zh, this message translates to:
  /// **'正在上传到 WebDAV...'**
  String get uploadingWebdav;

  /// No description provided for @uploadedFile.
  ///
  /// In zh, this message translates to:
  /// **'已上传：{name}'**
  String uploadedFile(String name);

  /// No description provided for @uploadFailed.
  ///
  /// In zh, this message translates to:
  /// **'上传失败：{error}'**
  String uploadFailed(String error);

  /// No description provided for @readFailed.
  ///
  /// In zh, this message translates to:
  /// **'读取失败：{error}'**
  String readFailed(String error);

  /// No description provided for @noWebdavBackups.
  ///
  /// In zh, this message translates to:
  /// **'WebDAV 上没有找到备份文件'**
  String get noWebdavBackups;

  /// No description provided for @chooseRestoreBackup.
  ///
  /// In zh, this message translates to:
  /// **'选择要恢复的备份'**
  String get chooseRestoreBackup;

  /// No description provided for @restoreFromThisTitle.
  ///
  /// In zh, this message translates to:
  /// **'从此备份恢复？'**
  String get restoreFromThisTitle;

  /// No description provided for @restoreFromThisMessage.
  ///
  /// In zh, this message translates to:
  /// **'将用「{name}」替换当前本地数据，建议先备份当前数据。'**
  String restoreFromThisMessage(String name);

  /// No description provided for @restoreLabel.
  ///
  /// In zh, this message translates to:
  /// **'恢复'**
  String get restoreLabel;

  /// No description provided for @restoredFromWebdav.
  ///
  /// In zh, this message translates to:
  /// **'已从 WebDAV 恢复数据'**
  String get restoredFromWebdav;

  /// No description provided for @restoreFailedFormat.
  ///
  /// In zh, this message translates to:
  /// **'恢复失败：备份文件格式不正确'**
  String get restoreFailedFormat;

  /// No description provided for @restoreFailedError.
  ///
  /// In zh, this message translates to:
  /// **'恢复失败：{error}'**
  String restoreFailedError(String error);

  /// No description provided for @clearWebdavTitle.
  ///
  /// In zh, this message translates to:
  /// **'清除 WebDAV 配置？'**
  String get clearWebdavTitle;

  /// No description provided for @clearWebdavMessage.
  ///
  /// In zh, this message translates to:
  /// **'清除后将停止自动上传，服务器上已有的备份文件不会被删除。'**
  String get clearWebdavMessage;

  /// No description provided for @csvTemplateSaved.
  ///
  /// In zh, this message translates to:
  /// **'已保存 CSV 模板，位置：下载目录'**
  String get csvTemplateSaved;

  /// No description provided for @csvTemplateSaveFailed.
  ///
  /// In zh, this message translates to:
  /// **'保存模板失败，请稍后再试'**
  String get csvTemplateSaveFailed;

  /// No description provided for @exportTransactionsCsv.
  ///
  /// In zh, this message translates to:
  /// **'导出交易 CSV'**
  String get exportTransactionsCsv;

  /// No description provided for @transactionsCsvExported.
  ///
  /// In zh, this message translates to:
  /// **'已导出交易 CSV，位置：下载目录'**
  String get transactionsCsvExported;

  /// No description provided for @transactionsCsvExportFailed.
  ///
  /// In zh, this message translates to:
  /// **'导出交易 CSV 失败，请稍后再试'**
  String get transactionsCsvExportFailed;

  /// No description provided for @chooseFile.
  ///
  /// In zh, this message translates to:
  /// **'选择文件'**
  String get chooseFile;

  /// No description provided for @importedEntries.
  ///
  /// In zh, this message translates to:
  /// **'已导入 {count} 笔交易'**
  String importedEntries(int count);

  /// No description provided for @skippedRows.
  ///
  /// In zh, this message translates to:
  /// **'，{count} 行跳过'**
  String skippedRows(int count);

  /// No description provided for @importFailedWithMessage.
  ///
  /// In zh, this message translates to:
  /// **'导入失败：{message}'**
  String importFailedWithMessage(String message);

  /// No description provided for @importFailedCheckFile.
  ///
  /// In zh, this message translates to:
  /// **'导入失败，请检查文件后重试'**
  String get importFailedCheckFile;

  /// No description provided for @lineError.
  ///
  /// In zh, this message translates to:
  /// **'第 {line} 行：{message}'**
  String lineError(int line, String message);

  /// No description provided for @moreLines.
  ///
  /// In zh, this message translates to:
  /// **'\n… 其余 {count} 行'**
  String moreLines(int count);

  /// No description provided for @importDoneTitle.
  ///
  /// In zh, this message translates to:
  /// **'导入完成（成功 {count} 笔）'**
  String importDoneTitle(int count);

  /// No description provided for @importNothingTitle.
  ///
  /// In zh, this message translates to:
  /// **'没有导入任何交易'**
  String get importNothingTitle;

  /// No description provided for @allImported.
  ///
  /// In zh, this message translates to:
  /// **'全部导入成功。'**
  String get allImported;

  /// No description provided for @skippedFollowing.
  ///
  /// In zh, this message translates to:
  /// **'以下行被跳过：\n{lines}'**
  String skippedFollowing(String lines);

  /// No description provided for @gotIt.
  ///
  /// In zh, this message translates to:
  /// **'知道了'**
  String get gotIt;

  /// No description provided for @importPreviewTitle.
  ///
  /// In zh, this message translates to:
  /// **'导入预览'**
  String get importPreviewTitle;

  /// No description provided for @importPreviewTargetBook.
  ///
  /// In zh, this message translates to:
  /// **'导入到「{book}」'**
  String importPreviewTargetBook(String book);

  /// No description provided for @ledgerBookSwitched.
  ///
  /// In zh, this message translates to:
  /// **'已切换到「{book}」'**
  String ledgerBookSwitched(String book);

  /// No description provided for @importPreviewHint.
  ///
  /// In zh, this message translates to:
  /// **'点按可排除 / 恢复某笔，长按可编辑'**
  String get importPreviewHint;

  /// No description provided for @importPreviewSelectedOf.
  ///
  /// In zh, this message translates to:
  /// **'将导入 {selected} / {total} 笔'**
  String importPreviewSelectedOf(int selected, int total);

  /// No description provided for @importPreviewNewAccounts.
  ///
  /// In zh, this message translates to:
  /// **'新建账户 {count}'**
  String importPreviewNewAccounts(int count);

  /// No description provided for @importPreviewNewCategories.
  ///
  /// In zh, this message translates to:
  /// **'新建分类 {count}'**
  String importPreviewNewCategories(int count);

  /// No description provided for @importPreviewSkipped.
  ///
  /// In zh, this message translates to:
  /// **'{count} 行无法解析'**
  String importPreviewSkipped(int count);

  /// No description provided for @importPreviewSkippedTitle.
  ///
  /// In zh, this message translates to:
  /// **'已跳过的行'**
  String get importPreviewSkippedTitle;

  /// No description provided for @importPreviewSelectAll.
  ///
  /// In zh, this message translates to:
  /// **'全选'**
  String get importPreviewSelectAll;

  /// No description provided for @importPreviewDeselectAll.
  ///
  /// In zh, this message translates to:
  /// **'全不选'**
  String get importPreviewDeselectAll;

  /// No description provided for @importPreviewConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确认导入（{count}）'**
  String importPreviewConfirm(int count);

  /// No description provided for @importPreviewConfirmAccountsOnly.
  ///
  /// In zh, this message translates to:
  /// **'确认导入（{count} 个账户）'**
  String importPreviewConfirmAccountsOnly(int count);

  /// No description provided for @importPreviewNothingSelected.
  ///
  /// In zh, this message translates to:
  /// **'没有勾选任何可导入的内容'**
  String get importPreviewNothingSelected;

  /// No description provided for @importPreviewNothingToImport.
  ///
  /// In zh, this message translates to:
  /// **'没有可导入的数据'**
  String get importPreviewNothingToImport;

  /// No description provided for @importedAccounts.
  ///
  /// In zh, this message translates to:
  /// **'已导入 {count} 个账户'**
  String importedAccounts(int count);

  /// No description provided for @importAccountMapping.
  ///
  /// In zh, this message translates to:
  /// **'导入账户'**
  String get importAccountMapping;

  /// No description provided for @importCategoryMapping.
  ///
  /// In zh, this message translates to:
  /// **'导入分类'**
  String get importCategoryMapping;

  /// No description provided for @importTagMapping.
  ///
  /// In zh, this message translates to:
  /// **'导入标签'**
  String get importTagMapping;

  /// No description provided for @mappingSummary.
  ///
  /// In zh, this message translates to:
  /// **'新建 {newCount} · 映射 {mappedCount}'**
  String mappingSummary(int newCount, int mappedCount);

  /// No description provided for @mappingRowNew.
  ///
  /// In zh, this message translates to:
  /// **'新建'**
  String get mappingRowNew;

  /// No description provided for @mappingRowRenamed.
  ///
  /// In zh, this message translates to:
  /// **'新建 · 改名为「{name}」'**
  String mappingRowRenamed(String name);

  /// No description provided for @mappingRowMapped.
  ///
  /// In zh, this message translates to:
  /// **'映射到「{name}」'**
  String mappingRowMapped(String name);

  /// No description provided for @mappingAccountSheetTitle.
  ///
  /// In zh, this message translates to:
  /// **'账户「{name}」'**
  String mappingAccountSheetTitle(String name);

  /// No description provided for @mappingCategorySheetTitle.
  ///
  /// In zh, this message translates to:
  /// **'分类「{name}」'**
  String mappingCategorySheetTitle(String name);

  /// No description provided for @mappingTagSheetTitle.
  ///
  /// In zh, this message translates to:
  /// **'标签「{name}」'**
  String mappingTagSheetTitle(String name);

  /// No description provided for @mappingKeepNewAccount.
  ///
  /// In zh, this message translates to:
  /// **'新建此账户'**
  String get mappingKeepNewAccount;

  /// No description provided for @mappingKeepNewCategory.
  ///
  /// In zh, this message translates to:
  /// **'新建此分类'**
  String get mappingKeepNewCategory;

  /// No description provided for @mappingKeepNewTag.
  ///
  /// In zh, this message translates to:
  /// **'新建此标签'**
  String get mappingKeepNewTag;

  /// No description provided for @mappingMapToExistingAccount.
  ///
  /// In zh, this message translates to:
  /// **'映射到现有账户'**
  String get mappingMapToExistingAccount;

  /// No description provided for @mappingMapToExistingCategory.
  ///
  /// In zh, this message translates to:
  /// **'映射到现有分类'**
  String get mappingMapToExistingCategory;

  /// No description provided for @mappingMapToExistingTag.
  ///
  /// In zh, this message translates to:
  /// **'映射到现有标签'**
  String get mappingMapToExistingTag;

  /// No description provided for @mappingRenameAccount.
  ///
  /// In zh, this message translates to:
  /// **'重命名新账户'**
  String get mappingRenameAccount;

  /// No description provided for @mappingRenameCategory.
  ///
  /// In zh, this message translates to:
  /// **'重命名新分类'**
  String get mappingRenameCategory;

  /// No description provided for @mappingRenameTag.
  ///
  /// In zh, this message translates to:
  /// **'重命名新标签'**
  String get mappingRenameTag;

  /// No description provided for @mappingRenameTooltip.
  ///
  /// In zh, this message translates to:
  /// **'重命名'**
  String get mappingRenameTooltip;

  /// No description provided for @mappingNewNameLabel.
  ///
  /// In zh, this message translates to:
  /// **'新名称'**
  String get mappingNewNameLabel;

  /// No description provided for @importLocalTitle.
  ///
  /// In zh, this message translates to:
  /// **'导入本地备份？'**
  String get importLocalTitle;

  /// No description provided for @importLocalMessage.
  ///
  /// In zh, this message translates to:
  /// **'导入会替换当前本地交易、账户、账本、预算、个人信息和设置。建议先导出当前数据。'**
  String get importLocalMessage;

  /// No description provided for @importedLocal.
  ///
  /// In zh, this message translates to:
  /// **'已导入本地数据'**
  String get importedLocal;

  /// No description provided for @resetAllTitle.
  ///
  /// In zh, this message translates to:
  /// **'初始化所有数据？'**
  String get resetAllTitle;

  /// No description provided for @resetAllMessage.
  ///
  /// In zh, this message translates to:
  /// **'这会删除本地交易、账户、账本、预算、个人信息和主题偏好，操作无法恢复。'**
  String get resetAllMessage;

  /// No description provided for @continueLabel.
  ///
  /// In zh, this message translates to:
  /// **'继续'**
  String get continueLabel;

  /// No description provided for @resetConfirmTitle.
  ///
  /// In zh, this message translates to:
  /// **'再次确认初始化'**
  String get resetConfirmTitle;

  /// No description provided for @resetConfirmMessage.
  ///
  /// In zh, this message translates to:
  /// **'确认后会立即清空所有本地数据，并恢复默认状态。此操作不能撤销。'**
  String get resetConfirmMessage;

  /// No description provided for @resetConfirmAction.
  ///
  /// In zh, this message translates to:
  /// **'确认初始化'**
  String get resetConfirmAction;

  /// No description provided for @currentVersion.
  ///
  /// In zh, this message translates to:
  /// **'当前版本'**
  String get currentVersion;

  /// No description provided for @latestVersion.
  ///
  /// In zh, this message translates to:
  /// **'最新版本'**
  String get latestVersion;

  /// No description provided for @checkingLabel.
  ///
  /// In zh, this message translates to:
  /// **'检查中...'**
  String get checkingLabel;

  /// No description provided for @queryingGithub.
  ///
  /// In zh, this message translates to:
  /// **'正在查询 GitHub Release...'**
  String get queryingGithub;

  /// No description provided for @updateCheckFailed.
  ///
  /// In zh, this message translates to:
  /// **'检查更新失败，请稍后再试。'**
  String get updateCheckFailed;

  /// No description provided for @downloadingPercent.
  ///
  /// In zh, this message translates to:
  /// **'下载中 {percent}%'**
  String downloadingPercent(int percent);

  /// No description provided for @downloadingLabel.
  ///
  /// In zh, this message translates to:
  /// **'正在下载...'**
  String get downloadingLabel;

  /// No description provided for @closeLabel.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get closeLabel;

  /// No description provided for @retryLabel.
  ///
  /// In zh, this message translates to:
  /// **'重试'**
  String get retryLabel;

  /// No description provided for @downloadingShort.
  ///
  /// In zh, this message translates to:
  /// **'下载中'**
  String get downloadingShort;

  /// No description provided for @continueDownload.
  ///
  /// In zh, this message translates to:
  /// **'继续下载'**
  String get continueDownload;

  /// No description provided for @downloadPausedPercent.
  ///
  /// In zh, this message translates to:
  /// **'已保留 {percent}% · 等待继续'**
  String downloadPausedPercent(int percent);

  /// No description provided for @downloadNewVersion.
  ///
  /// In zh, this message translates to:
  /// **'下载新版本'**
  String get downloadNewVersion;

  /// No description provided for @installNow.
  ///
  /// In zh, this message translates to:
  /// **'立即安装'**
  String get installNow;

  /// No description provided for @includePrereleaseLabel.
  ///
  /// In zh, this message translates to:
  /// **'包含预发布版本（Beta）'**
  String get includePrereleaseLabel;

  /// No description provided for @prereleaseNoticeInline.
  ///
  /// In zh, this message translates to:
  /// **'这是预发布（测试）版本，可能存在不稳定或缺陷。'**
  String get prereleaseNoticeInline;

  /// No description provided for @prereleaseWarningTitle.
  ///
  /// In zh, this message translates to:
  /// **'下载预发布版本？'**
  String get prereleaseWarningTitle;

  /// No description provided for @prereleaseWarningMessage.
  ///
  /// In zh, this message translates to:
  /// **'预发布版本可能存在不稳定、功能缺陷或数据异常等问题，建议仅在了解风险时使用。确定继续下载并安装吗？'**
  String get prereleaseWarningMessage;

  /// No description provided for @prereleaseDownloadAnyway.
  ///
  /// In zh, this message translates to:
  /// **'仍要下载'**
  String get prereleaseDownloadAnyway;

  /// No description provided for @backupFreqManual.
  ///
  /// In zh, this message translates to:
  /// **'仅手动'**
  String get backupFreqManual;

  /// No description provided for @backupFreqOnOpen.
  ///
  /// In zh, this message translates to:
  /// **'每次打开应用'**
  String get backupFreqOnOpen;

  /// No description provided for @backupFreqOnEntry.
  ///
  /// In zh, this message translates to:
  /// **'每次记账后'**
  String get backupFreqOnEntry;

  /// No description provided for @backupFreqEveryN.
  ///
  /// In zh, this message translates to:
  /// **'每隔一段时间'**
  String get backupFreqEveryN;

  /// No description provided for @patternTooShort.
  ///
  /// In zh, this message translates to:
  /// **'至少连接 {count} 个点'**
  String patternTooShort(int count);

  /// No description provided for @bioUnlockReason.
  ///
  /// In zh, this message translates to:
  /// **'验证生物识别以解锁 Veri Fin'**
  String get bioUnlockReason;

  /// No description provided for @verifyFailedRetry.
  ///
  /// In zh, this message translates to:
  /// **'验证失败，请重试'**
  String get verifyFailedRetry;

  /// No description provided for @enterPassword.
  ///
  /// In zh, this message translates to:
  /// **'输入密码'**
  String get enterPassword;

  /// No description provided for @drawPatternUnlock.
  ///
  /// In zh, this message translates to:
  /// **'请绘制图案解锁'**
  String get drawPatternUnlock;

  /// No description provided for @enterPinUnlock.
  ///
  /// In zh, this message translates to:
  /// **'请输入 6 位数字密码解锁'**
  String get enterPinUnlock;

  /// No description provided for @bioUnlock.
  ///
  /// In zh, this message translates to:
  /// **'生物解锁'**
  String get bioUnlock;

  /// No description provided for @patternMismatch.
  ///
  /// In zh, this message translates to:
  /// **'两次图案不一致，请重新绘制'**
  String get patternMismatch;

  /// No description provided for @pinMismatch.
  ///
  /// In zh, this message translates to:
  /// **'两次输入不一致，请重新设置'**
  String get pinMismatch;

  /// No description provided for @drawAgainConfirm.
  ///
  /// In zh, this message translates to:
  /// **'再次绘制以确认'**
  String get drawAgainConfirm;

  /// No description provided for @drawPatternHint.
  ///
  /// In zh, this message translates to:
  /// **'绘制解锁图案（至少 4 个点）'**
  String get drawPatternHint;

  /// No description provided for @enterAgainConfirm.
  ///
  /// In zh, this message translates to:
  /// **'再次输入以确认'**
  String get enterAgainConfirm;

  /// No description provided for @setPinHint.
  ///
  /// In zh, this message translates to:
  /// **'设置 6 位数字密码'**
  String get setPinHint;

  /// No description provided for @setPatternTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置图案'**
  String get setPatternTitle;

  /// No description provided for @setPinTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置密码'**
  String get setPinTitle;

  /// No description provided for @verifyPasswordTitle.
  ///
  /// In zh, this message translates to:
  /// **'验证密码'**
  String get verifyPasswordTitle;

  /// No description provided for @drawCurrentPattern.
  ///
  /// In zh, this message translates to:
  /// **'请绘制当前解锁图案'**
  String get drawCurrentPattern;

  /// No description provided for @enterCurrentPin.
  ///
  /// In zh, this message translates to:
  /// **'请输入当前 6 位数字密码'**
  String get enterCurrentPin;

  /// No description provided for @appLockSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'启动和回到前台时校验'**
  String get appLockSubtitle;

  /// No description provided for @lockMethodAndPassword.
  ///
  /// In zh, this message translates to:
  /// **'锁定方式与密码'**
  String get lockMethodAndPassword;

  /// No description provided for @appLockHelp.
  ///
  /// In zh, this message translates to:
  /// **'支持 6 位数字密码或 3×3 图案。密钥仅以加盐哈希保存在本机，不会上传，也无法找回；忘记时可在锁屏页选择「忘记密码」并重置所有本地数据后重新设置。生物解锁调用系统生物识别（指纹 / 人脸，以设备支持为准），本应用不保存任何生物特征数据；系统生物信息变化后需重新验证。'**
  String get appLockHelp;

  /// No description provided for @appLockForgot.
  ///
  /// In zh, this message translates to:
  /// **'忘记密码？'**
  String get appLockForgot;

  /// No description provided for @appLockDisableFailed.
  ///
  /// In zh, this message translates to:
  /// **'关闭应用锁失败，请重试。'**
  String get appLockDisableFailed;

  /// No description provided for @bioEnableReason.
  ///
  /// In zh, this message translates to:
  /// **'验证生物识别以开启生物解锁'**
  String get bioEnableReason;

  /// No description provided for @bioNotPassed.
  ///
  /// In zh, this message translates to:
  /// **'生物识别未通过，未开启'**
  String get bioNotPassed;

  /// No description provided for @closeAppLockTitle.
  ///
  /// In zh, this message translates to:
  /// **'关闭应用锁'**
  String get closeAppLockTitle;

  /// No description provided for @changeAppLockTitle.
  ///
  /// In zh, this message translates to:
  /// **'修改应用锁'**
  String get changeAppLockTitle;

  /// No description provided for @appLockUpdated.
  ///
  /// In zh, this message translates to:
  /// **'应用锁已更新'**
  String get appLockUpdated;

  /// No description provided for @pinSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'6 位数字'**
  String get pinSubtitle;

  /// No description provided for @patternSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'3×3 连线图案'**
  String get patternSubtitle;

  /// No description provided for @lockKindPin.
  ///
  /// In zh, this message translates to:
  /// **'数字密码'**
  String get lockKindPin;

  /// No description provided for @lockKindPattern.
  ///
  /// In zh, this message translates to:
  /// **'图案密码'**
  String get lockKindPattern;

  /// No description provided for @bioSignInTitle.
  ///
  /// In zh, this message translates to:
  /// **'生物解锁'**
  String get bioSignInTitle;

  /// No description provided for @bioHint.
  ///
  /// In zh, this message translates to:
  /// **'验证身份'**
  String get bioHint;

  /// No description provided for @bioNotRecognized.
  ///
  /// In zh, this message translates to:
  /// **'未能识别，请重试'**
  String get bioNotRecognized;

  /// No description provided for @bioRequiredTitle.
  ///
  /// In zh, this message translates to:
  /// **'需要生物识别'**
  String get bioRequiredTitle;

  /// No description provided for @bioSuccess.
  ///
  /// In zh, this message translates to:
  /// **'验证成功'**
  String get bioSuccess;

  /// No description provided for @bioSetupDescription.
  ///
  /// In zh, this message translates to:
  /// **'请在系统设置中录入生物识别'**
  String get bioSetupDescription;

  /// No description provided for @bioGoToSettings.
  ///
  /// In zh, this message translates to:
  /// **'前往设置'**
  String get bioGoToSettings;

  /// No description provided for @bioGoToSettingsDesc.
  ///
  /// In zh, this message translates to:
  /// **'尚未录入生物识别，请在系统设置中添加'**
  String get bioGoToSettingsDesc;

  /// No description provided for @widgetTodayExpense.
  ///
  /// In zh, this message translates to:
  /// **'今日支出'**
  String get widgetTodayExpense;

  /// No description provided for @widgetBudgetAvailable.
  ///
  /// In zh, this message translates to:
  /// **'本月可用预算'**
  String get widgetBudgetAvailable;

  /// No description provided for @widgetRefreshRequired.
  ///
  /// In zh, this message translates to:
  /// **'打开应用刷新'**
  String get widgetRefreshRequired;

  /// No description provided for @widgetBudgetOverspent.
  ///
  /// In zh, this message translates to:
  /// **'本月已超支'**
  String get widgetBudgetOverspent;

  /// No description provided for @widgetNetWorth.
  ///
  /// In zh, this message translates to:
  /// **'资产总额'**
  String get widgetNetWorth;

  /// No description provided for @widgetGalleryTitle.
  ///
  /// In zh, this message translates to:
  /// **'桌面小组件'**
  String get widgetGalleryTitle;

  /// No description provided for @widgetGallerySubtitle.
  ///
  /// In zh, this message translates to:
  /// **'查看 VeriFin 提供的固定组件样式'**
  String get widgetGallerySubtitle;

  /// No description provided for @widgetGalleryShort.
  ///
  /// In zh, this message translates to:
  /// **'模板预览'**
  String get widgetGalleryShort;

  /// No description provided for @widgetAddToHome.
  ///
  /// In zh, this message translates to:
  /// **'添加到桌面'**
  String get widgetAddToHome;

  /// No description provided for @widgetPinRequested.
  ///
  /// In zh, this message translates to:
  /// **'已发起添加，请在系统弹窗中确认'**
  String get widgetPinRequested;

  /// No description provided for @widgetPinUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'当前桌面不支持一键添加，请按下方说明手动添加'**
  String get widgetPinUnsupported;

  /// No description provided for @widgetHowToAddTitle.
  ///
  /// In zh, this message translates to:
  /// **'如何手动添加'**
  String get widgetHowToAddTitle;

  /// No description provided for @widgetHowToAddDesc.
  ///
  /// In zh, this message translates to:
  /// **'长按桌面空白处 → 选择「小组件」→ 找到 Veri Fin → 拖动想要的小组件到桌面。'**
  String get widgetHowToAddDesc;

  /// No description provided for @widgetQuickEntryName.
  ///
  /// In zh, this message translates to:
  /// **'今日支出 + 记一笔'**
  String get widgetQuickEntryName;

  /// No description provided for @widgetQuickEntryDesc.
  ///
  /// In zh, this message translates to:
  /// **'查看今日支出，点按快速记一笔'**
  String get widgetQuickEntryDesc;

  /// No description provided for @widgetBudgetName.
  ///
  /// In zh, this message translates to:
  /// **'本月可用预算'**
  String get widgetBudgetName;

  /// No description provided for @widgetBudgetDesc.
  ///
  /// In zh, this message translates to:
  /// **'当前账本本月还能花多少'**
  String get widgetBudgetDesc;

  /// No description provided for @widgetNetWorthName.
  ///
  /// In zh, this message translates to:
  /// **'资产总额'**
  String get widgetNetWorthName;

  /// No description provided for @widgetNetWorthDesc.
  ///
  /// In zh, this message translates to:
  /// **'所有可见账户余额合计'**
  String get widgetNetWorthDesc;

  /// No description provided for @widgetTrendName.
  ///
  /// In zh, this message translates to:
  /// **'收支趋势'**
  String get widgetTrendName;

  /// No description provided for @widgetTrendDesc.
  ///
  /// In zh, this message translates to:
  /// **'查看最近一段时间的收支变化'**
  String get widgetTrendDesc;

  /// No description provided for @widgetConfigure.
  ///
  /// In zh, this message translates to:
  /// **'配置'**
  String get widgetConfigure;

  /// No description provided for @widgetMetricTodayExpense.
  ///
  /// In zh, this message translates to:
  /// **'今日支出'**
  String get widgetMetricTodayExpense;

  /// No description provided for @widgetMetricPeriodExpense.
  ///
  /// In zh, this message translates to:
  /// **'本期支出'**
  String get widgetMetricPeriodExpense;

  /// No description provided for @widgetMetricPeriodIncome.
  ///
  /// In zh, this message translates to:
  /// **'本期收入'**
  String get widgetMetricPeriodIncome;

  /// No description provided for @widgetMetricBudgetRemaining.
  ///
  /// In zh, this message translates to:
  /// **'剩余预算'**
  String get widgetMetricBudgetRemaining;

  /// No description provided for @widgetMetricBudgetUsed.
  ///
  /// In zh, this message translates to:
  /// **'已用预算'**
  String get widgetMetricBudgetUsed;

  /// No description provided for @widgetMetricBudgetRate.
  ///
  /// In zh, this message translates to:
  /// **'预算使用率'**
  String get widgetMetricBudgetRate;

  /// No description provided for @widgetMetricNetWorth.
  ///
  /// In zh, this message translates to:
  /// **'净资产'**
  String get widgetMetricNetWorth;

  /// No description provided for @widgetMetricTotalAssets.
  ///
  /// In zh, this message translates to:
  /// **'总资产'**
  String get widgetMetricTotalAssets;

  /// No description provided for @widgetMetricTotalLiabilities.
  ///
  /// In zh, this message translates to:
  /// **'总负债'**
  String get widgetMetricTotalLiabilities;

  /// No description provided for @widgetMetricBalance.
  ///
  /// In zh, this message translates to:
  /// **'账户余额'**
  String get widgetMetricBalance;

  /// No description provided for @widgetMetricTransactionCount.
  ///
  /// In zh, this message translates to:
  /// **'交易笔数'**
  String get widgetMetricTransactionCount;

  /// No description provided for @widgetMetricSavingsRate.
  ///
  /// In zh, this message translates to:
  /// **'储蓄率'**
  String get widgetMetricSavingsRate;

  /// No description provided for @widgetNoChart.
  ///
  /// In zh, this message translates to:
  /// **'不显示图表'**
  String get widgetNoChart;

  /// No description provided for @widgetChartExpense.
  ///
  /// In zh, this message translates to:
  /// **'支出趋势'**
  String get widgetChartExpense;

  /// No description provided for @widgetChartIncome.
  ///
  /// In zh, this message translates to:
  /// **'收入趋势'**
  String get widgetChartIncome;

  /// No description provided for @widgetChartNet.
  ///
  /// In zh, this message translates to:
  /// **'结余趋势'**
  String get widgetChartNet;

  /// No description provided for @widgetChartBudgetUsage.
  ///
  /// In zh, this message translates to:
  /// **'预算消耗'**
  String get widgetChartBudgetUsage;

  /// No description provided for @widgetChartNetWorth.
  ///
  /// In zh, this message translates to:
  /// **'净资产趋势'**
  String get widgetChartNetWorth;

  /// No description provided for @widgetRange7d.
  ///
  /// In zh, this message translates to:
  /// **'最近 7 天'**
  String get widgetRange7d;

  /// No description provided for @widgetRange30d.
  ///
  /// In zh, this message translates to:
  /// **'最近 30 天'**
  String get widgetRange30d;

  /// No description provided for @widgetRange90d.
  ///
  /// In zh, this message translates to:
  /// **'最近 90 天'**
  String get widgetRange90d;

  /// No description provided for @widgetRangeCycle.
  ///
  /// In zh, this message translates to:
  /// **'当前预算周期'**
  String get widgetRangeCycle;

  /// No description provided for @widgetRangeYear.
  ///
  /// In zh, this message translates to:
  /// **'本年度'**
  String get widgetRangeYear;

  /// No description provided for @widgetCurrentBook.
  ///
  /// In zh, this message translates to:
  /// **'当前账本'**
  String get widgetCurrentBook;

  /// No description provided for @widgetConfigTitle.
  ///
  /// In zh, this message translates to:
  /// **'配置小组件'**
  String get widgetConfigTitle;

  /// No description provided for @widgetSaveConfig.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get widgetSaveConfig;

  /// No description provided for @widgetTemplate.
  ///
  /// In zh, this message translates to:
  /// **'组件模板'**
  String get widgetTemplate;

  /// No description provided for @widgetBook.
  ///
  /// In zh, this message translates to:
  /// **'账本'**
  String get widgetBook;

  /// No description provided for @widgetPrimaryMetric.
  ///
  /// In zh, this message translates to:
  /// **'主指标'**
  String get widgetPrimaryMetric;

  /// No description provided for @widgetChart.
  ///
  /// In zh, this message translates to:
  /// **'图表'**
  String get widgetChart;

  /// No description provided for @widgetDateRange.
  ///
  /// In zh, this message translates to:
  /// **'日期范围'**
  String get widgetDateRange;

  /// No description provided for @widgetHideAmounts.
  ///
  /// In zh, this message translates to:
  /// **'隐藏金额，仅显示趋势'**
  String get widgetHideAmounts;

  /// No description provided for @widgetConfigSaved.
  ///
  /// In zh, this message translates to:
  /// **'小组件配置已保存'**
  String get widgetConfigSaved;

  /// No description provided for @myWidgetsTitle.
  ///
  /// In zh, this message translates to:
  /// **'我的小组件'**
  String get myWidgetsTitle;

  /// No description provided for @myWidgetsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'创建并管理你的桌面财务卡片'**
  String get myWidgetsSubtitle;

  /// No description provided for @widgetCreateNew.
  ///
  /// In zh, this message translates to:
  /// **'创建小组件'**
  String get widgetCreateNew;

  /// No description provided for @widgetEmpty.
  ///
  /// In zh, this message translates to:
  /// **'还没有保存的小组件'**
  String get widgetEmpty;

  /// No description provided for @widgetEmptyHint.
  ///
  /// In zh, this message translates to:
  /// **'点击右上角加号，创建你的第一个财务小组件'**
  String get widgetEmptyHint;

  /// No description provided for @widgetTemplatesSection.
  ///
  /// In zh, this message translates to:
  /// **'基础模板'**
  String get widgetTemplatesSection;

  /// No description provided for @widgetTemplateCreate.
  ///
  /// In zh, this message translates to:
  /// **'基于模板创建'**
  String get widgetTemplateCreate;

  /// No description provided for @widgetEdit.
  ///
  /// In zh, this message translates to:
  /// **'编辑'**
  String get widgetEdit;

  /// No description provided for @widgetDuplicate.
  ///
  /// In zh, this message translates to:
  /// **'复制'**
  String get widgetDuplicate;

  /// No description provided for @widgetDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get widgetDelete;

  /// No description provided for @widgetAddSaved.
  ///
  /// In zh, this message translates to:
  /// **'添加到桌面'**
  String get widgetAddSaved;

  /// No description provided for @widgetName.
  ///
  /// In zh, this message translates to:
  /// **'小组件名称'**
  String get widgetName;

  /// No description provided for @widgetSize.
  ///
  /// In zh, this message translates to:
  /// **'桌面尺寸'**
  String get widgetSize;

  /// No description provided for @widgetBackground.
  ///
  /// In zh, this message translates to:
  /// **'背景'**
  String get widgetBackground;

  /// No description provided for @widgetThemeBackground.
  ///
  /// In zh, this message translates to:
  /// **'主题背景'**
  String get widgetThemeBackground;

  /// No description provided for @widgetSolidBackground.
  ///
  /// In zh, this message translates to:
  /// **'纯色背景'**
  String get widgetSolidBackground;

  /// No description provided for @widgetPhotoBackground.
  ///
  /// In zh, this message translates to:
  /// **'本地图片'**
  String get widgetPhotoBackground;

  /// No description provided for @widgetPickPhoto.
  ///
  /// In zh, this message translates to:
  /// **'选择图片'**
  String get widgetPickPhoto;

  /// No description provided for @widgetSaveDesign.
  ///
  /// In zh, this message translates to:
  /// **'保存到我的小组件'**
  String get widgetSaveDesign;

  /// No description provided for @widgetDesignSaved.
  ///
  /// In zh, this message translates to:
  /// **'已保存到我的小组件'**
  String get widgetDesignSaved;

  /// No description provided for @widgetDesignDeleted.
  ///
  /// In zh, this message translates to:
  /// **'小组件已删除'**
  String get widgetDesignDeleted;

  /// No description provided for @widgetDesignNameDefault.
  ///
  /// In zh, this message translates to:
  /// **'我的财务卡片'**
  String get widgetDesignNameDefault;

  /// No description provided for @widgetPreview.
  ///
  /// In zh, this message translates to:
  /// **'预览'**
  String get widgetPreview;

  /// No description provided for @widgetSecondaryMetric.
  ///
  /// In zh, this message translates to:
  /// **'辅助指标'**
  String get widgetSecondaryMetric;

  /// No description provided for @widgetNoSecondaryMetric.
  ///
  /// In zh, this message translates to:
  /// **'不显示辅助指标'**
  String get widgetNoSecondaryMetric;

  /// No description provided for @widgetTapAction.
  ///
  /// In zh, this message translates to:
  /// **'点击后打开'**
  String get widgetTapAction;

  /// No description provided for @widgetActionApp.
  ///
  /// In zh, this message translates to:
  /// **'打开应用'**
  String get widgetActionApp;

  /// No description provided for @widgetActionEntry.
  ///
  /// In zh, this message translates to:
  /// **'快速记账'**
  String get widgetActionEntry;

  /// No description provided for @widgetActionBudget.
  ///
  /// In zh, this message translates to:
  /// **'预算'**
  String get widgetActionBudget;

  /// No description provided for @widgetActionTrend.
  ///
  /// In zh, this message translates to:
  /// **'统计分析'**
  String get widgetActionTrend;

  /// No description provided for @widgetActionAssets.
  ///
  /// In zh, this message translates to:
  /// **'资产'**
  String get widgetActionAssets;

  /// No description provided for @widgetActionProfile.
  ///
  /// In zh, this message translates to:
  /// **'我的'**
  String get widgetActionProfile;

  /// No description provided for @reminderNotifBody.
  ///
  /// In zh, this message translates to:
  /// **'别忘了记录今天的收支～'**
  String get reminderNotifBody;

  /// No description provided for @reminderChannelDesc.
  ///
  /// In zh, this message translates to:
  /// **'每日记账提醒通知'**
  String get reminderChannelDesc;

  /// No description provided for @reminderFinancialChannelTitle.
  ///
  /// In zh, this message translates to:
  /// **'账单与预算提醒'**
  String get reminderFinancialChannelTitle;

  /// No description provided for @reminderFinancialChannelDescription.
  ///
  /// In zh, this message translates to:
  /// **'信用账户账单日、还款日和账期预算提醒'**
  String get reminderFinancialChannelDescription;

  /// No description provided for @reminderTestButton.
  ///
  /// In zh, this message translates to:
  /// **'发送测试通知'**
  String get reminderTestButton;

  /// No description provided for @reminderDelayedTestButton.
  ///
  /// In zh, this message translates to:
  /// **'1 分钟后测试提醒'**
  String get reminderDelayedTestButton;

  /// No description provided for @reminderDelayedTestTitle.
  ///
  /// In zh, this message translates to:
  /// **'账单与预算提醒测试'**
  String get reminderDelayedTestTitle;

  /// No description provided for @reminderDelayedTestScheduled.
  ///
  /// In zh, this message translates to:
  /// **'已安排 1 分钟后的测试提醒，可以返回桌面或锁屏等待。'**
  String get reminderDelayedTestScheduled;

  /// No description provided for @reminderDelayedTestInexact.
  ///
  /// In zh, this message translates to:
  /// **'已安排约 1 分钟后的测试提醒，系统可能延迟发送。'**
  String get reminderDelayedTestInexact;

  /// No description provided for @reminderDelayedTestFailed.
  ///
  /// In zh, this message translates to:
  /// **'未能安排测试提醒。请确认系统已开启「账单与预算提醒」通知后重试。'**
  String get reminderDelayedTestFailed;

  /// No description provided for @reminderTestBody.
  ///
  /// In zh, this message translates to:
  /// **'这是一条测试通知——能看到它就说明通知功能正常。'**
  String get reminderTestBody;

  /// No description provided for @reminderTestSent.
  ///
  /// In zh, this message translates to:
  /// **'已发送测试通知，请下拉通知栏查看。若收不到每日提醒，多为系统后台限制：请在系统设置里为本应用允许通知，并加入省电 / 自启动白名单。'**
  String get reminderTestSent;

  /// No description provided for @backupFileTypeLabel.
  ///
  /// In zh, this message translates to:
  /// **'备份文件'**
  String get backupFileTypeLabel;

  /// No description provided for @cropAdjustHint.
  ///
  /// In zh, this message translates to:
  /// **'调整图片位置'**
  String get cropAdjustHint;

  /// No description provided for @cropDone.
  ///
  /// In zh, this message translates to:
  /// **'完成裁剪'**
  String get cropDone;

  /// No description provided for @zoomLabel.
  ///
  /// In zh, this message translates to:
  /// **'缩放'**
  String get zoomLabel;

  /// No description provided for @horizontalLabel.
  ///
  /// In zh, this message translates to:
  /// **'水平'**
  String get horizontalLabel;

  /// No description provided for @verticalLabel.
  ///
  /// In zh, this message translates to:
  /// **'垂直'**
  String get verticalLabel;

  /// No description provided for @resetLabel.
  ///
  /// In zh, this message translates to:
  /// **'重置'**
  String get resetLabel;

  /// No description provided for @saveFailed.
  ///
  /// In zh, this message translates to:
  /// **'保存失败，请重试'**
  String get saveFailed;

  /// No description provided for @appLog.
  ///
  /// In zh, this message translates to:
  /// **'软件日志'**
  String get appLog;

  /// No description provided for @appLogSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'记录错误与关键事件，反馈问题时可复制发给开发者'**
  String get appLogSubtitle;

  /// No description provided for @appLogEmpty.
  ///
  /// In zh, this message translates to:
  /// **'暂无日志记录'**
  String get appLogEmpty;

  /// No description provided for @appLogCopyAll.
  ///
  /// In zh, this message translates to:
  /// **'复制全部'**
  String get appLogCopyAll;

  /// No description provided for @appLogCopied.
  ///
  /// In zh, this message translates to:
  /// **'已复制到剪贴板'**
  String get appLogCopied;

  /// No description provided for @appLogClear.
  ///
  /// In zh, this message translates to:
  /// **'清空日志'**
  String get appLogClear;

  /// No description provided for @appLogClearConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要清空全部日志吗？'**
  String get appLogClearConfirm;

  /// No description provided for @appLogCount.
  ///
  /// In zh, this message translates to:
  /// **'共 {count} 条记录'**
  String appLogCount(int count);

  /// No description provided for @cleartextWarnTitle.
  ///
  /// In zh, this message translates to:
  /// **'明文传输风险'**
  String get cleartextWarnTitle;

  /// No description provided for @cleartextWarnBody.
  ///
  /// In zh, this message translates to:
  /// **'该地址使用未加密的 http，你的密钥/账号密码会以明文发送，可能被同一网络或链路上的第三方窃取。仅在你信任该网络（如本地/自建服务）时继续。'**
  String get cleartextWarnBody;

  /// No description provided for @cleartextWarnContinue.
  ///
  /// In zh, this message translates to:
  /// **'仍要保存'**
  String get cleartextWarnContinue;

  /// No description provided for @reminderPermissionDenied.
  ///
  /// In zh, this message translates to:
  /// **'通知权限被拒，提醒将不会显示。请在系统设置中允许通知后重试。'**
  String get reminderPermissionDenied;

  /// No description provided for @backingUp.
  ///
  /// In zh, this message translates to:
  /// **'备份中…'**
  String get backingUp;

  /// No description provided for @aiErrNotConfigured.
  ///
  /// In zh, this message translates to:
  /// **'AI 未配置：请先填写请求地址、API Key 与模型'**
  String get aiErrNotConfigured;

  /// No description provided for @aiErrNotSupported.
  ///
  /// In zh, this message translates to:
  /// **'当前平台不支持 AI 请求'**
  String get aiErrNotSupported;

  /// No description provided for @aiErrTimeout.
  ///
  /// In zh, this message translates to:
  /// **'请求超时，请检查网络或稍后重试'**
  String get aiErrTimeout;

  /// No description provided for @aiErrNetwork.
  ///
  /// In zh, this message translates to:
  /// **'无法连接到服务器'**
  String get aiErrNetwork;

  /// No description provided for @aiErrTls.
  ///
  /// In zh, this message translates to:
  /// **'TLS 握手失败，请检查请求地址是否为 https'**
  String get aiErrTls;

  /// No description provided for @aiErrBadUrl.
  ///
  /// In zh, this message translates to:
  /// **'请求地址无效，请检查基础地址格式'**
  String get aiErrBadUrl;

  /// No description provided for @aiErrAuthFailed.
  ///
  /// In zh, this message translates to:
  /// **'API Key 无效或无权访问，请检查密钥'**
  String get aiErrAuthFailed;

  /// No description provided for @aiErrNotFound.
  ///
  /// In zh, this message translates to:
  /// **'接口不存在，请检查请求地址与模型名'**
  String get aiErrNotFound;

  /// No description provided for @aiErrRateLimited.
  ///
  /// In zh, this message translates to:
  /// **'请求过于频繁或额度不足'**
  String get aiErrRateLimited;

  /// No description provided for @aiErrServer.
  ///
  /// In zh, this message translates to:
  /// **'服务器返回错误'**
  String get aiErrServer;

  /// No description provided for @aiErrBadResponse.
  ///
  /// In zh, this message translates to:
  /// **'无法解析服务器响应'**
  String get aiErrBadResponse;

  /// No description provided for @aiErrUpstream.
  ///
  /// In zh, this message translates to:
  /// **'服务器返回错误'**
  String get aiErrUpstream;

  /// No description provided for @aiErrUnknown.
  ///
  /// In zh, this message translates to:
  /// **'请求失败'**
  String get aiErrUnknown;

  /// No description provided for @budgetTitle.
  ///
  /// In zh, this message translates to:
  /// **'预算'**
  String get budgetTitle;

  /// No description provided for @budgetInheritChip.
  ///
  /// In zh, this message translates to:
  /// **'沿用默认 {amount}'**
  String budgetInheritChip(String amount);

  /// No description provided for @budgetOverrideScopeMonth.
  ///
  /// In zh, this message translates to:
  /// **'本月'**
  String get budgetOverrideScopeMonth;

  /// No description provided for @budgetOverrideScopePeriod.
  ///
  /// In zh, this message translates to:
  /// **'本期'**
  String get budgetOverrideScopePeriod;

  /// No description provided for @budgetOverrideChip.
  ///
  /// In zh, this message translates to:
  /// **'{scope}单独设置 · 点此调整'**
  String budgetOverrideChip(String scope);

  /// No description provided for @budgetSetChip.
  ///
  /// In zh, this message translates to:
  /// **'点此设置{scope}预算'**
  String budgetSetChip(String scope);

  /// No description provided for @budgetSettingsSectionOverall.
  ///
  /// In zh, this message translates to:
  /// **'总预算与周期'**
  String get budgetSettingsSectionOverall;

  /// No description provided for @budgetSettingsSectionCategory.
  ///
  /// In zh, this message translates to:
  /// **'分类默认预算'**
  String get budgetSettingsSectionCategory;

  /// No description provided for @defaultMonthlyBudgetTitle.
  ///
  /// In zh, this message translates to:
  /// **'默认月预算'**
  String get defaultMonthlyBudgetTitle;

  /// No description provided for @defaultMonthlyBudgetDesc.
  ///
  /// In zh, this message translates to:
  /// **'每月自动沿用，可在各月单独调整'**
  String get defaultMonthlyBudgetDesc;

  /// No description provided for @setDefaultMonthlyBudgetTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置默认月预算'**
  String get setDefaultMonthlyBudgetTitle;

  /// No description provided for @defaultCategoryBudgetTitle.
  ///
  /// In zh, this message translates to:
  /// **'默认分类预算'**
  String get defaultCategoryBudgetTitle;

  /// No description provided for @defaultCategoryBudgetDesc.
  ///
  /// In zh, this message translates to:
  /// **'设一次每月自动沿用；点分类设置默认额度'**
  String get defaultCategoryBudgetDesc;

  /// No description provided for @setDefaultCategoryBudgetTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置{category}默认预算'**
  String setDefaultCategoryBudgetTitle(String category);

  /// No description provided for @budgetClearAction.
  ///
  /// In zh, this message translates to:
  /// **'清空预算'**
  String get budgetClearAction;

  /// No description provided for @budgetOverrideSheetTitle.
  ///
  /// In zh, this message translates to:
  /// **'{subject} · {period}'**
  String budgetOverrideSheetTitle(String subject, String period);

  /// No description provided for @budgetOverrideSetAmount.
  ///
  /// In zh, this message translates to:
  /// **'单独设置{scope}额度'**
  String budgetOverrideSetAmount(String scope);

  /// No description provided for @budgetOverrideAdjustAmount.
  ///
  /// In zh, this message translates to:
  /// **'调整{scope}额度'**
  String budgetOverrideAdjustAmount(String scope);

  /// No description provided for @budgetOverrideRestore.
  ///
  /// In zh, this message translates to:
  /// **'恢复默认（沿用 {amount}）'**
  String budgetOverrideRestore(String amount);

  /// No description provided for @budgetOverrideClear.
  ///
  /// In zh, this message translates to:
  /// **'清除{scope}单独设置'**
  String budgetOverrideClear(String scope);

  /// No description provided for @budgetOverrideAmountTitle.
  ///
  /// In zh, this message translates to:
  /// **'设置{scope}预算'**
  String budgetOverrideAmountTitle(String scope);

  /// No description provided for @budgetCycleNotSet.
  ///
  /// In zh, this message translates to:
  /// **'未设置'**
  String get budgetCycleNotSet;

  /// No description provided for @commonClear.
  ///
  /// In zh, this message translates to:
  /// **'清除'**
  String get commonClear;

  /// No description provided for @currencySearchHint.
  ///
  /// In zh, this message translates to:
  /// **'搜索代码、名称或符号'**
  String get currencySearchHint;

  /// No description provided for @currencySearchEmpty.
  ///
  /// In zh, this message translates to:
  /// **'没有找到货币'**
  String get currencySearchEmpty;

  /// No description provided for @currencySearchEmptyDesc.
  ///
  /// In zh, this message translates to:
  /// **'请尝试输入 ISO 代码或其他名称。'**
  String get currencySearchEmptyDesc;

  /// No description provided for @currencyPickerMeta.
  ///
  /// In zh, this message translates to:
  /// **'符号 {symbol} · {digits} 位小数'**
  String currencyPickerMeta(String symbol, int digits);

  /// No description provided for @ledgerBaseCurrency.
  ///
  /// In zh, this message translates to:
  /// **'账本本位币'**
  String get ledgerBaseCurrency;

  /// No description provided for @ledgerBaseCurrencyDesc.
  ///
  /// In zh, this message translates to:
  /// **'预算、统计和总资产将统一以此货币展示。'**
  String get ledgerBaseCurrencyDesc;

  /// No description provided for @selectBaseCurrency.
  ///
  /// In zh, this message translates to:
  /// **'选择账本本位币'**
  String get selectBaseCurrency;

  /// No description provided for @selectAccountCurrency.
  ///
  /// In zh, this message translates to:
  /// **'选择账户币种'**
  String get selectAccountCurrency;

  /// No description provided for @selectRateCurrency.
  ///
  /// In zh, this message translates to:
  /// **'选择要维护汇率的货币'**
  String get selectRateCurrency;

  /// No description provided for @ledgerCurrencyLocked.
  ///
  /// In zh, this message translates to:
  /// **'这个账本已有财务数据，本位币已锁定。如需其他本位币，请新建账本。'**
  String get ledgerCurrencyLocked;

  /// No description provided for @ledgerCurrencyLockedShort.
  ///
  /// In zh, this message translates to:
  /// **'已有财务数据，已锁定'**
  String get ledgerCurrencyLockedShort;

  /// No description provided for @ledgerCurrencyChangeTitle.
  ///
  /// In zh, this message translates to:
  /// **'更改本位币？'**
  String get ledgerCurrencyChangeTitle;

  /// No description provided for @ledgerCurrencyChangeMessage.
  ///
  /// In zh, this message translates to:
  /// **'空账本将改用 {code}（{name}）；现有零余额账户也会一并改为该币种。'**
  String ledgerCurrencyChangeMessage(String code, String name);

  /// No description provided for @legacyCurrencySetupTitle.
  ///
  /// In zh, this message translates to:
  /// **'确认现有金额的币种'**
  String get legacyCurrencySetupTitle;

  /// No description provided for @legacyCurrencySetupDesc.
  ///
  /// In zh, this message translates to:
  /// **'这是升级前创建的账本。请先确认现有数字原本代表哪种货币，确认后才能添加外币账户和汇率。'**
  String get legacyCurrencySetupDesc;

  /// No description provided for @legacyCurrencyStart.
  ///
  /// In zh, this message translates to:
  /// **'开始确认'**
  String get legacyCurrencyStart;

  /// No description provided for @legacyCurrencyConfirmCurrent.
  ///
  /// In zh, this message translates to:
  /// **'现有金额就是 {code}'**
  String legacyCurrencyConfirmCurrent(String code);

  /// No description provided for @legacyCurrencyChooseAnother.
  ///
  /// In zh, this message translates to:
  /// **'现有金额其实是其他币种'**
  String get legacyCurrencyChooseAnother;

  /// No description provided for @legacyCurrencyConfirmTitle.
  ///
  /// In zh, this message translates to:
  /// **'把现有金额解释为 {code}？'**
  String legacyCurrencyConfirmTitle(String code);

  /// No description provided for @legacyCurrencyConfirmMessage.
  ///
  /// In zh, this message translates to:
  /// **'将更新 {accounts} 个账户、{entries} 笔交易、{rules} 条周期规则和 {budgets} 项预算设置。所有数值保持不变，只把币种标签解释为 {code}；确认后不可再次重解释。'**
  String legacyCurrencyConfirmMessage(
    int accounts,
    int entries,
    int rules,
    int budgets,
    String code,
  );

  /// No description provided for @legacyCurrencyApply.
  ///
  /// In zh, this message translates to:
  /// **'确认并应用'**
  String get legacyCurrencyApply;

  /// No description provided for @legacyCurrencySaved.
  ///
  /// In zh, this message translates to:
  /// **'已将现有金额解释为 {code}'**
  String legacyCurrencySaved(String code);

  /// No description provided for @accountBalanceCurrencyLabel.
  ///
  /// In zh, this message translates to:
  /// **'初始余额（{code}）'**
  String accountBalanceCurrencyLabel(String code);

  /// No description provided for @accountCurrencyLocked.
  ///
  /// In zh, this message translates to:
  /// **'账户已有余额、信用额度或交易记录，币种已锁定。'**
  String get accountCurrencyLocked;

  /// No description provided for @entryCurrencyLockedByRefund.
  ///
  /// In zh, this message translates to:
  /// **'交易已有退款，原币不可修改。请先处理关联退款。'**
  String get entryCurrencyLockedByRefund;

  /// No description provided for @entrySaveValidationFailed.
  ///
  /// In zh, this message translates to:
  /// **'交易金额、币种或关联数据不完整，请检查后重试。'**
  String get entrySaveValidationFailed;

  /// No description provided for @importValidationFailed.
  ///
  /// In zh, this message translates to:
  /// **'导入数据的金额、币种或关联关系不完整，未写入任何账目。'**
  String get importValidationFailed;

  /// No description provided for @entryConversionRateTrace.
  ///
  /// In zh, this message translates to:
  /// **'使用 {date} 生效的本地汇率{status}'**
  String entryConversionRateTrace(String date, String status);

  /// No description provided for @assetValuationRateTrace.
  ///
  /// In zh, this message translates to:
  /// **'资产估值最旧汇率：{date}{status}'**
  String assetValuationRateTrace(String date, String status);

  /// No description provided for @homeRecurringRatePending.
  ///
  /// In zh, this message translates to:
  /// **'{count} 条周期记账等待汇率'**
  String homeRecurringRatePending(int count);

  /// No description provided for @homeRecurringRatePendingDesc.
  ///
  /// In zh, this message translates to:
  /// **'缺少 {codes}，点按前往处理'**
  String homeRecurringRatePendingDesc(String codes);

  /// No description provided for @balanceAdjustMissingRate.
  ///
  /// In zh, this message translates to:
  /// **'缺少 {code} 对本位币的有效汇率，无法生成余额调整交易。'**
  String balanceAdjustMissingRate(String code);

  /// No description provided for @currencyRatesTitle.
  ///
  /// In zh, this message translates to:
  /// **'货币与汇率'**
  String get currencyRatesTitle;

  /// No description provided for @currencyRatesHelpTitle.
  ///
  /// In zh, this message translates to:
  /// **'汇率说明'**
  String get currencyRatesHelpTitle;

  /// No description provided for @currencyRatesOfflineDesc.
  ///
  /// In zh, this message translates to:
  /// **'汇率保存在本机，可手动维护或启用 Frankfurter 每日更新。已填写折算金额的交易按保存值统计；其余按最新汇率统计，资产负债也按最新汇率估值。'**
  String get currencyRatesOfflineDesc;

  /// No description provided for @exchangeRateCurrencies.
  ///
  /// In zh, this message translates to:
  /// **'外币汇率'**
  String get exchangeRateCurrencies;

  /// No description provided for @exchangeRateAdd.
  ///
  /// In zh, this message translates to:
  /// **'添加汇率'**
  String get exchangeRateAdd;

  /// No description provided for @exchangeRateEmpty.
  ///
  /// In zh, this message translates to:
  /// **'还没有外币汇率'**
  String get exchangeRateEmpty;

  /// No description provided for @exchangeRateEmptyDesc.
  ///
  /// In zh, this message translates to:
  /// **'添加外币后，按日期维护它对账本本位币的汇率。'**
  String get exchangeRateEmptyDesc;

  /// No description provided for @exchangeRateEquation.
  ///
  /// In zh, this message translates to:
  /// **'1 {currency} = {rate} {base}'**
  String exchangeRateEquation(String currency, String rate, String base);

  /// No description provided for @exchangeRateNotSet.
  ///
  /// In zh, this message translates to:
  /// **'尚未设置汇率'**
  String get exchangeRateNotSet;

  /// No description provided for @creditRepayMissingRateHint.
  ///
  /// In zh, this message translates to:
  /// **'尚未设置汇率：可直接点上面的「转出金额」填入银行实际扣款金额，也可以先维护汇率。'**
  String get creditRepayMissingRateHint;

  /// No description provided for @exchangeRateDateAndStatus.
  ///
  /// In zh, this message translates to:
  /// **'{date} · {status}'**
  String exchangeRateDateAndStatus(String date, String status);

  /// No description provided for @exchangeRateStale.
  ///
  /// In zh, this message translates to:
  /// **'可能已过期'**
  String get exchangeRateStale;

  /// No description provided for @exchangeRateSourceManual.
  ///
  /// In zh, this message translates to:
  /// **'手动维护'**
  String get exchangeRateSourceManual;

  /// No description provided for @exchangeRateSourceImported.
  ///
  /// In zh, this message translates to:
  /// **'导入'**
  String get exchangeRateSourceImported;

  /// No description provided for @exchangeRateHistory.
  ///
  /// In zh, this message translates to:
  /// **'{currency} 汇率历史'**
  String exchangeRateHistory(String currency);

  /// No description provided for @exchangeRateAgainst.
  ///
  /// In zh, this message translates to:
  /// **'相对 {base}'**
  String exchangeRateAgainst(String base);

  /// No description provided for @exchangeRateHistoryEmpty.
  ///
  /// In zh, this message translates to:
  /// **'还没有历史记录'**
  String get exchangeRateHistoryEmpty;

  /// No description provided for @exchangeRateHistoryEmptyDesc.
  ///
  /// In zh, this message translates to:
  /// **'点击右上角加号添加第一条生效汇率。'**
  String get exchangeRateHistoryEmptyDesc;

  /// No description provided for @exchangeRateDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除这条汇率？'**
  String get exchangeRateDeleteTitle;

  /// No description provided for @exchangeRateDeleteMessage.
  ///
  /// In zh, this message translates to:
  /// **'已保存交易不会改变，但资产估值或待生成的周期交易之后可能缺少汇率。'**
  String get exchangeRateDeleteMessage;

  /// No description provided for @exchangeRateEffectiveDate.
  ///
  /// In zh, this message translates to:
  /// **'选择汇率生效日期'**
  String get exchangeRateEffectiveDate;

  /// No description provided for @exchangeRateInputTitle.
  ///
  /// In zh, this message translates to:
  /// **'1 {currency} 等于多少 {base}'**
  String exchangeRateInputTitle(String currency, String base);

  /// No description provided for @exchangeRateSaved.
  ///
  /// In zh, this message translates to:
  /// **'汇率已保存'**
  String get exchangeRateSaved;

  /// No description provided for @entryCurrencyLabel.
  ///
  /// In zh, this message translates to:
  /// **'交易币种'**
  String get entryCurrencyLabel;

  /// No description provided for @entryCurrencyPickTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择交易币种'**
  String get entryCurrencyPickTitle;

  /// No description provided for @entryOriginalAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'原币金额'**
  String get entryOriginalAmountLabel;

  /// No description provided for @entryAccountAmountExpense.
  ///
  /// In zh, this message translates to:
  /// **'账户实际扣款'**
  String get entryAccountAmountExpense;

  /// No description provided for @entryAccountAmountIncome.
  ///
  /// In zh, this message translates to:
  /// **'账户实际入账'**
  String get entryAccountAmountIncome;

  /// No description provided for @entryLedgerAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'计入账本'**
  String get entryLedgerAmountLabel;

  /// No description provided for @entryTransferOutAmount.
  ///
  /// In zh, this message translates to:
  /// **'转出金额'**
  String get entryTransferOutAmount;

  /// No description provided for @entryTransferInAmount.
  ///
  /// In zh, this message translates to:
  /// **'转入金额'**
  String get entryTransferInAmount;

  /// No description provided for @entryRateLabel.
  ///
  /// In zh, this message translates to:
  /// **'换算汇率'**
  String get entryRateLabel;

  /// No description provided for @entryRateEquation.
  ///
  /// In zh, this message translates to:
  /// **'1 {source} = {rate} {target}'**
  String entryRateEquation(String source, String rate, String target);

  /// No description provided for @entryRateEditTitle.
  ///
  /// In zh, this message translates to:
  /// **'1 {source} 等于多少 {target}'**
  String entryRateEditTitle(String source, String target);

  /// No description provided for @entryMissingRate.
  ///
  /// In zh, this message translates to:
  /// **'缺少 {currencies} 的本地汇率，请填写实际金额或先维护汇率'**
  String entryMissingRate(String currencies);

  /// No description provided for @entryRememberRate.
  ///
  /// In zh, this message translates to:
  /// **'记住为当日汇率'**
  String get entryRememberRate;

  /// No description provided for @entryRememberRateHint.
  ///
  /// In zh, this message translates to:
  /// **'默认关闭；开启后会把本单折算价保存到当前账本的汇率表。'**
  String get entryRememberRateHint;

  /// No description provided for @entryConversionSummary.
  ///
  /// In zh, this message translates to:
  /// **'金额摘要'**
  String get entryConversionSummary;

  /// No description provided for @entryConversionSourceRateTable.
  ///
  /// In zh, this message translates to:
  /// **'未填写折算金额的收支在统计时按最新汇率换算；原币和账户实际金额保持不变。'**
  String get entryConversionSourceRateTable;

  /// No description provided for @entryConversionSourceManual.
  ///
  /// In zh, this message translates to:
  /// **'已手动填写的折算金额固定用于统计；账户余额仍按实际入账币种计算。'**
  String get entryConversionSourceManual;

  /// No description provided for @entryAmountInputTitle.
  ///
  /// In zh, this message translates to:
  /// **'填写 {label}（{currency}）'**
  String entryAmountInputTitle(String label, String currency);

  /// No description provided for @entryCurrencySaveMissing.
  ///
  /// In zh, this message translates to:
  /// **'请先补齐跨币种交易所需的实际金额'**
  String get entryCurrencySaveMissing;

  /// No description provided for @refundAccountAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'账户实际到账'**
  String get refundAccountAmountLabel;

  /// No description provided for @refundBaseAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'本位币冲抵额'**
  String get refundBaseAmountLabel;

  /// No description provided for @refundCurrencyLockedHint.
  ///
  /// In zh, this message translates to:
  /// **'退款原币沿用原支出，不可更改。'**
  String get refundCurrencyLockedHint;

  /// No description provided for @recurringRatePolicyLabel.
  ///
  /// In zh, this message translates to:
  /// **'跨币种换算'**
  String get recurringRatePolicyLabel;

  /// No description provided for @recurringRatePolicyLatest.
  ///
  /// In zh, this message translates to:
  /// **'每次使用最新本地汇率'**
  String get recurringRatePolicyLatest;

  /// No description provided for @recurringRatePolicyFixed.
  ///
  /// In zh, this message translates to:
  /// **'固定当前金额'**
  String get recurringRatePolicyFixed;

  /// No description provided for @recurringMissingRate.
  ///
  /// In zh, this message translates to:
  /// **'待补汇率'**
  String get recurringMissingRate;

  /// No description provided for @recurringMissingRateCount.
  ///
  /// In zh, this message translates to:
  /// **'有 {count} 条规则因缺少汇率等待补记'**
  String recurringMissingRateCount(int count);

  /// No description provided for @recurringRetryNow.
  ///
  /// In zh, this message translates to:
  /// **'立即补记'**
  String get recurringRetryNow;

  /// No description provided for @recurringGeneratedCount.
  ///
  /// In zh, this message translates to:
  /// **'已补记 {count} 笔交易'**
  String recurringGeneratedCount(int count);

  /// No description provided for @recurringGenerateFailed.
  ///
  /// In zh, this message translates to:
  /// **'补记失败，请重试'**
  String get recurringGenerateFailed;

  /// No description provided for @assetValuationMissing.
  ///
  /// In zh, this message translates to:
  /// **'有 {count} 个账户待设置汇率'**
  String assetValuationMissing(int count);

  /// No description provided for @assetValuationMissingDesc.
  ///
  /// In zh, this message translates to:
  /// **'缺少 {currencies} 对本位币的汇率，暂不显示不完整的资产总额。'**
  String assetValuationMissingDesc(String currencies);

  /// No description provided for @assetTrendMissingRate.
  ///
  /// In zh, this message translates to:
  /// **'历史资产走势缺少汇率，补齐相应日期的本地汇率后显示。'**
  String get assetTrendMissingRate;

  /// No description provided for @widgetRateMissing.
  ///
  /// In zh, this message translates to:
  /// **'汇率缺失'**
  String get widgetRateMissing;

  /// No description provided for @baseCurrencyAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'本位币 {currency}'**
  String baseCurrencyAmountLabel(String currency);

  /// No description provided for @importSaveExchangeRates.
  ///
  /// In zh, this message translates to:
  /// **'保存导入汇率'**
  String get importSaveExchangeRates;

  /// No description provided for @importSaveExchangeRatesHint.
  ///
  /// In zh, this message translates to:
  /// **'默认关闭；开启后只保存最终纳入交易使用的当日汇率。'**
  String get importSaveExchangeRatesHint;

  /// No description provided for @aiTitleSummary.
  ///
  /// In zh, this message translates to:
  /// **'{range} · 收支汇总'**
  String aiTitleSummary(String range);

  /// No description provided for @aiTitleCategoryRanking.
  ///
  /// In zh, this message translates to:
  /// **'{range} · {type}分类排行'**
  String aiTitleCategoryRanking(String range, String type);

  /// No description provided for @aiTitleTagRanking.
  ///
  /// In zh, this message translates to:
  /// **'{range} · {type}标签排行'**
  String aiTitleTagRanking(String range, String type);

  /// No description provided for @aiTitleTransactions.
  ///
  /// In zh, this message translates to:
  /// **'交易明细（{count} 笔）'**
  String aiTitleTransactions(int count);

  /// No description provided for @aiTitleLargestTransactions.
  ///
  /// In zh, this message translates to:
  /// **'{range} · {extreme}{type} Top {count}'**
  String aiTitleLargestTransactions(
    String range,
    String extreme,
    String type,
    int count,
  );

  /// No description provided for @aiTitleTrend.
  ///
  /// In zh, this message translates to:
  /// **'{range} · {type}趋势'**
  String aiTitleTrend(String range, String type);

  /// No description provided for @aiTitleCompare.
  ///
  /// In zh, this message translates to:
  /// **'{label} · 环比与同比'**
  String aiTitleCompare(String label);

  /// No description provided for @aiTitleCreditCards.
  ///
  /// In zh, this message translates to:
  /// **'信用卡 / 信用账户'**
  String get aiTitleCreditCards;

  /// No description provided for @aiTitleBudgetExecution.
  ///
  /// In zh, this message translates to:
  /// **'{period} · 预算执行'**
  String aiTitleBudgetExecution(String period);

  /// No description provided for @aiStatNet.
  ///
  /// In zh, this message translates to:
  /// **'净额'**
  String get aiStatNet;

  /// No description provided for @aiStatSpent.
  ///
  /// In zh, this message translates to:
  /// **'已花'**
  String get aiStatSpent;

  /// No description provided for @aiStatTotalLiabilities.
  ///
  /// In zh, this message translates to:
  /// **'总负债'**
  String get aiStatTotalLiabilities;

  /// No description provided for @aiStatLastYearMonthExpense.
  ///
  /// In zh, this message translates to:
  /// **'去年同月支出'**
  String get aiStatLastYearMonthExpense;

  /// No description provided for @aiStatLastMonthIncome.
  ///
  /// In zh, this message translates to:
  /// **'上月收入'**
  String get aiStatLastMonthIncome;

  /// No description provided for @aiStatLastYearMonthIncome.
  ///
  /// In zh, this message translates to:
  /// **'去年同月收入'**
  String get aiStatLastYearMonthIncome;

  /// No description provided for @aiHeaderCurrency.
  ///
  /// In zh, this message translates to:
  /// **'币种'**
  String get aiHeaderCurrency;

  /// No description provided for @aiHeaderBalance.
  ///
  /// In zh, this message translates to:
  /// **'余额'**
  String get aiHeaderBalance;

  /// No description provided for @aiHeaderCurrentDebt.
  ///
  /// In zh, this message translates to:
  /// **'当前欠款'**
  String get aiHeaderCurrentDebt;

  /// No description provided for @aiExtremeMax.
  ///
  /// In zh, this message translates to:
  /// **'最大'**
  String get aiExtremeMax;

  /// No description provided for @aiExtremeMin.
  ///
  /// In zh, this message translates to:
  /// **'最小'**
  String get aiExtremeMin;

  /// No description provided for @aiGranularityMonthly.
  ///
  /// In zh, this message translates to:
  /// **'按月'**
  String get aiGranularityMonthly;

  /// No description provided for @aiGranularityDaily.
  ///
  /// In zh, this message translates to:
  /// **'按天'**
  String get aiGranularityDaily;

  /// No description provided for @aiOverBudget.
  ///
  /// In zh, this message translates to:
  /// **'已超支'**
  String get aiOverBudget;

  /// No description provided for @aiNoBudgetAttention.
  ///
  /// In zh, this message translates to:
  /// **'没有超支或接近上限的分类。'**
  String get aiNoBudgetAttention;

  /// No description provided for @aiNoAccounts.
  ///
  /// In zh, this message translates to:
  /// **'当前账本还没有账户。'**
  String get aiNoAccounts;

  /// No description provided for @aiNoCreditAccounts.
  ///
  /// In zh, this message translates to:
  /// **'当前账本没有信用类账户。'**
  String get aiNoCreditAccounts;

  /// No description provided for @aiNoBudgetData.
  ///
  /// In zh, this message translates to:
  /// **'当前账本没有预算数据。'**
  String get aiNoBudgetData;

  /// No description provided for @aiNoMatchingTransactions.
  ///
  /// In zh, this message translates to:
  /// **'没有符合条件的交易。'**
  String get aiNoMatchingTransactions;

  /// No description provided for @aiNoBaseline.
  ///
  /// In zh, this message translates to:
  /// **'基期为 0，无法计算比例'**
  String get aiNoBaseline;

  /// No description provided for @aiMonthYearLabel.
  ///
  /// In zh, this message translates to:
  /// **'{year} 年 {month} 月'**
  String aiMonthYearLabel(int year, int month);

  /// No description provided for @aiBudgetPeriodLabel.
  ///
  /// In zh, this message translates to:
  /// **'{year} 年 {month} 月预算期'**
  String aiBudgetPeriodLabel(int year, int month);

  /// No description provided for @aiSepSemicolon.
  ///
  /// In zh, this message translates to:
  /// **'；'**
  String get aiSepSemicolon;

  /// No description provided for @aiSepComma.
  ///
  /// In zh, this message translates to:
  /// **'，'**
  String get aiSepComma;

  /// No description provided for @aiSepEnum.
  ///
  /// In zh, this message translates to:
  /// **'、'**
  String get aiSepEnum;

  /// No description provided for @aiSummaryLine.
  ///
  /// In zh, this message translates to:
  /// **'{range} 收入 {income}（{incomeCount} 笔），支出 {expense}（{expenseCount} 笔），净额 {net}。'**
  String aiSummaryLine(
    String range,
    String income,
    int incomeCount,
    String expense,
    int expenseCount,
    String net,
  );

  /// No description provided for @aiRankingRowLine.
  ///
  /// In zh, this message translates to:
  /// **'{label} {amount}（{percent}%，{count} 笔）'**
  String aiRankingRowLine(
    String label,
    String amount,
    String percent,
    int count,
  );

  /// No description provided for @aiNoRecords.
  ///
  /// In zh, this message translates to:
  /// **'{range} 没有{type}记录。'**
  String aiNoRecords(String range, String type);

  /// No description provided for @aiNoTagRecords.
  ///
  /// In zh, this message translates to:
  /// **'{range} 没有带标签的{type}记录。'**
  String aiNoTagRecords(String range, String type);

  /// No description provided for @aiCategoryRankingSummary.
  ///
  /// In zh, this message translates to:
  /// **'{range} {type}分类排行：{detail}'**
  String aiCategoryRankingSummary(String range, String type, String detail);

  /// No description provided for @aiTagRankingSummary.
  ///
  /// In zh, this message translates to:
  /// **'{range} {type}标签排行：{detail}'**
  String aiTagRankingSummary(String range, String type, String detail);

  /// No description provided for @aiFoundTransactions.
  ///
  /// In zh, this message translates to:
  /// **'找到 {count} 笔交易：{detail}'**
  String aiFoundTransactions(int count, String detail);

  /// No description provided for @aiEntryNote.
  ///
  /// In zh, this message translates to:
  /// **'（{note}）'**
  String aiEntryNote(String note);

  /// No description provided for @aiLargestSummary.
  ///
  /// In zh, this message translates to:
  /// **'{range} {extreme}的 {count} 笔{type}：{detail}'**
  String aiLargestSummary(
    String range,
    String extreme,
    int count,
    String type,
    String detail,
  );

  /// No description provided for @aiTrendSummary.
  ///
  /// In zh, this message translates to:
  /// **'{range} {type}趋势（{granularity}，{count} 个点，合计 {total}）：{points}'**
  String aiTrendSummary(
    String range,
    String type,
    String granularity,
    int count,
    String total,
    String points,
  );

  /// No description provided for @aiCompareSummary.
  ///
  /// In zh, this message translates to:
  /// **'{label} 支出 {expense}（环比 {expenseMom}，同比 {expenseYoy}）；收入 {income}（环比 {incomeMom}，同比 {incomeYoy}）。'**
  String aiCompareSummary(
    String label,
    String expense,
    String expenseMom,
    String expenseYoy,
    String income,
    String incomeMom,
    String incomeYoy,
  );

  /// No description provided for @aiAccountsSummary.
  ///
  /// In zh, this message translates to:
  /// **'共 {count} 个账户：{accounts}。{total}。'**
  String aiAccountsSummary(int count, String accounts, String total);

  /// No description provided for @aiAssetsTotalLine.
  ///
  /// In zh, this message translates to:
  /// **'计入资产的账户合计 {amount}'**
  String aiAssetsTotalLine(String amount);

  /// No description provided for @aiTotalMissingRateLine.
  ///
  /// In zh, this message translates to:
  /// **'合计因缺汇率无法给出（缺 {codes}）'**
  String aiTotalMissingRateLine(String codes);

  /// No description provided for @aiMissingRatesNetWorth.
  ///
  /// In zh, this message translates to:
  /// **'有账户缺少汇率（{codes}），无法给出总资产与净资产；请先在「{page}」补齐。'**
  String aiMissingRatesNetWorth(String codes, String page);

  /// No description provided for @aiNetWorthSummary.
  ///
  /// In zh, this message translates to:
  /// **'总资产 {assets}，总负债 {liabilities}，净资产 {net}。'**
  String aiNetWorthSummary(String assets, String liabilities, String net);

  /// No description provided for @aiCardDebtLine.
  ///
  /// In zh, this message translates to:
  /// **'{name} 当前欠款 {amount} {currency}'**
  String aiCardDebtLine(String name, String amount, String currency);

  /// No description provided for @aiCardAvailableLine.
  ///
  /// In zh, this message translates to:
  /// **'，可用额度 {amount}'**
  String aiCardAvailableLine(String amount);

  /// No description provided for @aiCardBillLine.
  ///
  /// In zh, this message translates to:
  /// **'，本期账单 {amount}'**
  String aiCardBillLine(String amount);

  /// No description provided for @aiCardDueLine.
  ///
  /// In zh, this message translates to:
  /// **'，{day} 号还款（{due}）'**
  String aiCardDueLine(int day, String due);

  /// No description provided for @aiBudgetNotSet.
  ///
  /// In zh, this message translates to:
  /// **'{period} 还没有设置预算；本期已支出 {amount}。'**
  String aiBudgetNotSet(String period, String amount);

  /// No description provided for @aiBudgetAttention.
  ///
  /// In zh, this message translates to:
  /// **'需要关注：{items}。'**
  String aiBudgetAttention(String items);

  /// No description provided for @aiBudgetAttentionRow.
  ///
  /// In zh, this message translates to:
  /// **'{label} {spent}/{budget}（{status}）'**
  String aiBudgetAttentionRow(
    String label,
    String spent,
    String budget,
    String status,
  );

  /// No description provided for @aiDailyRemainingLine.
  ///
  /// In zh, this message translates to:
  /// **'，剩余日均 {amount}'**
  String aiDailyRemainingLine(String amount);

  /// No description provided for @aiBudgetSummary.
  ///
  /// In zh, this message translates to:
  /// **'{period} 预算 {budget}，已花 {spent}，剩余 {remaining}{daily}。{attention}'**
  String aiBudgetSummary(
    String period,
    String budget,
    String spent,
    String remaining,
    String daily,
    String attention,
  );

  /// No description provided for @creditAccountEditTitle.
  ///
  /// In zh, this message translates to:
  /// **'信用主体设置'**
  String get creditAccountEditTitle;

  /// No description provided for @creditAccountNameLabel.
  ///
  /// In zh, this message translates to:
  /// **'信用主体名称'**
  String get creditAccountNameLabel;

  /// No description provided for @creditInstitutionLabel.
  ///
  /// In zh, this message translates to:
  /// **'银行或机构'**
  String get creditInstitutionLabel;

  /// No description provided for @creditAccountParentLabel.
  ///
  /// In zh, this message translates to:
  /// **'所属信用主体'**
  String get creditAccountParentLabel;

  /// No description provided for @creditAccountCreateNew.
  ///
  /// In zh, this message translates to:
  /// **'新建信用主体'**
  String get creditAccountCreateNew;

  /// No description provided for @creditAccountSaved.
  ///
  /// In zh, this message translates to:
  /// **'信用主体已保存'**
  String get creditAccountSaved;

  /// No description provided for @creditChildAccountsSummary.
  ///
  /// In zh, this message translates to:
  /// **'{count} 个币种子账户 · {currencies}'**
  String creditChildAccountsSummary(int count, String currencies);

  /// No description provided for @creditDueRuleLabel.
  ///
  /// In zh, this message translates to:
  /// **'还款规则'**
  String get creditDueRuleLabel;

  /// No description provided for @creditDueRuleFixedDay.
  ///
  /// In zh, this message translates to:
  /// **'次月固定日'**
  String get creditDueRuleFixedDay;

  /// No description provided for @creditDueRuleDaysAfter.
  ///
  /// In zh, this message translates to:
  /// **'账单日后若干天'**
  String get creditDueRuleDaysAfter;

  /// No description provided for @creditDaysAfterStatementLabel.
  ///
  /// In zh, this message translates to:
  /// **'账单日后天数'**
  String get creditDaysAfterStatementLabel;

  /// No description provided for @creditDaysAfterStatement.
  ///
  /// In zh, this message translates to:
  /// **'账单日后 {days} 天'**
  String creditDaysAfterStatement(int days);

  /// No description provided for @creditCycleBudgetLabel.
  ///
  /// In zh, this message translates to:
  /// **'本账期预算'**
  String get creditCycleBudgetLabel;

  /// 首页信用账户摘要的标题，count 为当前账本信用主体数量。
  ///
  /// In zh, this message translates to:
  /// **'信用账户 · {count} 个'**
  String homeCreditAccountsCount(int count);

  /// 展开首页信用账户摘要中的全部账户。
  ///
  /// In zh, this message translates to:
  /// **'查看全部'**
  String get homeCreditExpand;

  /// 收起首页信用账户摘要，仅显示前两条。
  ///
  /// In zh, this message translates to:
  /// **'收起'**
  String get homeCreditCollapse;

  /// No description provided for @creditCycleSetupHint.
  ///
  /// In zh, this message translates to:
  /// **'设置账单日与还款规则后显示账期概览'**
  String get creditCycleSetupHint;

  /// No description provided for @creditCycleRange.
  ///
  /// In zh, this message translates to:
  /// **'当前账期 {start} - {end}'**
  String creditCycleRange(String start, String end);

  /// No description provided for @creditCycleMissingRate.
  ///
  /// In zh, this message translates to:
  /// **'部分子账户缺少汇率，合计暂不展示'**
  String get creditCycleMissingRate;

  /// No description provided for @creditCycleNetSpending.
  ///
  /// In zh, this message translates to:
  /// **'本账期净消费'**
  String get creditCycleNetSpending;

  /// No description provided for @creditCycleCurrentDebt.
  ///
  /// In zh, this message translates to:
  /// **'本账期当前欠款'**
  String get creditCycleCurrentDebt;

  /// No description provided for @creditCycleTotalDebt.
  ///
  /// In zh, this message translates to:
  /// **'当前总欠款'**
  String get creditCycleTotalDebt;

  /// No description provided for @creditNextStatement.
  ///
  /// In zh, this message translates to:
  /// **'下次出账'**
  String get creditNextStatement;

  /// No description provided for @creditDueDateLabel.
  ///
  /// In zh, this message translates to:
  /// **'到期还款'**
  String get creditDueDateLabel;

  /// No description provided for @creditCycleBudgetProgress.
  ///
  /// In zh, this message translates to:
  /// **'预算 {spent} / {budget}'**
  String creditCycleBudgetProgress(String spent, String budget);

  /// No description provided for @creditCycleBudgetOver.
  ///
  /// In zh, this message translates to:
  /// **'已超 {amount}'**
  String creditCycleBudgetOver(String amount);

  /// No description provided for @commonRefresh.
  ///
  /// In zh, this message translates to:
  /// **'刷新'**
  String get commonRefresh;

  /// No description provided for @commonAdd.
  ///
  /// In zh, this message translates to:
  /// **'新增'**
  String get commonAdd;

  /// No description provided for @autoCaptureTitle.
  ///
  /// In zh, this message translates to:
  /// **'自动记账与智能识别'**
  String get autoCaptureTitle;

  /// No description provided for @autoCaptureTileTitle.
  ///
  /// In zh, this message translates to:
  /// **'自动记账'**
  String get autoCaptureTileTitle;

  /// No description provided for @autoCaptureShort.
  ///
  /// In zh, this message translates to:
  /// **'自动识别'**
  String get autoCaptureShort;

  /// No description provided for @autoCaptureSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'原始事件先保存，确认后再成为正式交易'**
  String get autoCaptureSubtitle;

  /// No description provided for @autoCapturePendingSummary.
  ///
  /// In zh, this message translates to:
  /// **'{count} 笔待处理'**
  String autoCapturePendingSummary(int count);

  /// No description provided for @autoCaptureTodayRecognized.
  ///
  /// In zh, this message translates to:
  /// **'今日识别'**
  String get autoCaptureTodayRecognized;

  /// No description provided for @autoCaptureTodayCaptured.
  ///
  /// In zh, this message translates to:
  /// **'今日捕获'**
  String get autoCaptureTodayCaptured;

  /// No description provided for @autoCaptureNoCapture.
  ///
  /// In zh, this message translates to:
  /// **'尚未捕获原始事件'**
  String get autoCaptureNoCapture;

  /// No description provided for @autoCaptureLastCaptured.
  ///
  /// In zh, this message translates to:
  /// **'最近捕获：{date} {time}'**
  String autoCaptureLastCaptured(String date, String time);

  /// No description provided for @autoCapturePostedCount.
  ///
  /// In zh, this message translates to:
  /// **'自动入账'**
  String get autoCapturePostedCount;

  /// No description provided for @autoCapturePendingCount.
  ///
  /// In zh, this message translates to:
  /// **'待确认'**
  String get autoCapturePendingCount;

  /// No description provided for @autoCaptureDuplicateCount.
  ///
  /// In zh, this message translates to:
  /// **'疑似重复'**
  String get autoCaptureDuplicateCount;

  /// No description provided for @autoCaptureUnrecognizedCount.
  ///
  /// In zh, this message translates to:
  /// **'未识别'**
  String get autoCaptureUnrecognizedCount;

  /// No description provided for @autoCaptureDiagnosticsTitle.
  ///
  /// In zh, this message translates to:
  /// **'采集诊断'**
  String get autoCaptureDiagnosticsTitle;

  /// No description provided for @autoCaptureDiagnosticNotificationAccess.
  ///
  /// In zh, this message translates to:
  /// **'通知使用权'**
  String get autoCaptureDiagnosticNotificationAccess;

  /// No description provided for @autoCaptureDiagnosticListener.
  ///
  /// In zh, this message translates to:
  /// **'监听服务状态'**
  String get autoCaptureDiagnosticListener;

  /// No description provided for @autoCaptureDiagnosticNativeSwitch.
  ///
  /// In zh, this message translates to:
  /// **'原生采集开关'**
  String get autoCaptureDiagnosticNativeSwitch;

  /// No description provided for @autoCaptureDiagnosticListenAll.
  ///
  /// In zh, this message translates to:
  /// **'覆盖全部来源'**
  String get autoCaptureDiagnosticListenAll;

  /// No description provided for @autoCaptureDiagnosticNativeQueue.
  ///
  /// In zh, this message translates to:
  /// **'原生待消费队列'**
  String get autoCaptureDiagnosticNativeQueue;

  /// No description provided for @autoCaptureDiagnosticAuthorized.
  ///
  /// In zh, this message translates to:
  /// **'已授权'**
  String get autoCaptureDiagnosticAuthorized;

  /// No description provided for @autoCaptureDiagnosticNotAuthorized.
  ///
  /// In zh, this message translates to:
  /// **'未授权'**
  String get autoCaptureDiagnosticNotAuthorized;

  /// No description provided for @autoCaptureDiagnosticConnected.
  ///
  /// In zh, this message translates to:
  /// **'已连接'**
  String get autoCaptureDiagnosticConnected;

  /// No description provided for @autoCaptureDiagnosticDisconnected.
  ///
  /// In zh, this message translates to:
  /// **'未连接'**
  String get autoCaptureDiagnosticDisconnected;

  /// No description provided for @autoCaptureDiagnosticEnabled.
  ///
  /// In zh, this message translates to:
  /// **'开启'**
  String get autoCaptureDiagnosticEnabled;

  /// No description provided for @autoCaptureDiagnosticDisabled.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get autoCaptureDiagnosticDisabled;

  /// No description provided for @autoCaptureDiagnosticUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'不可用'**
  String get autoCaptureDiagnosticUnavailable;

  /// No description provided for @autoCaptureDiagnosticQueueCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 条'**
  String autoCaptureDiagnosticQueueCount(int count);

  /// No description provided for @autoCaptureDiagnosticReconnect.
  ///
  /// In zh, this message translates to:
  /// **'尝试重连'**
  String get autoCaptureDiagnosticReconnect;

  /// No description provided for @autoCaptureDiagnosticReconnectFailed.
  ///
  /// In zh, this message translates to:
  /// **'系统未接受重连请求，请到“通知使用权”中关闭后重新允许 Veri Fin'**
  String get autoCaptureDiagnosticReconnectFailed;

  /// No description provided for @autoCaptureNativeConfigSyncFailed.
  ///
  /// In zh, this message translates to:
  /// **'设置已保存，但原生采集开关同步失败；请刷新诊断后重试'**
  String get autoCaptureNativeConfigSyncFailed;

  /// No description provided for @autoCaptureDiagnosticRecentNotification.
  ///
  /// In zh, this message translates to:
  /// **'最近一次系统通知'**
  String get autoCaptureDiagnosticRecentNotification;

  /// No description provided for @autoCaptureDiagnosticNoNotification.
  ///
  /// In zh, this message translates to:
  /// **'尚未收到可诊断的系统通知'**
  String get autoCaptureDiagnosticNoNotification;

  /// No description provided for @autoCaptureDiagnosticUnknownSource.
  ///
  /// In zh, this message translates to:
  /// **'未知来源'**
  String get autoCaptureDiagnosticUnknownSource;

  /// No description provided for @autoCaptureDiagnosticTextExtraction.
  ///
  /// In zh, this message translates to:
  /// **'正文提取'**
  String get autoCaptureDiagnosticTextExtraction;

  /// No description provided for @autoCaptureDiagnosticFinancialFilter.
  ///
  /// In zh, this message translates to:
  /// **'金融过滤'**
  String get autoCaptureDiagnosticFinancialFilter;

  /// No description provided for @autoCaptureDiagnosticQueueResult.
  ///
  /// In zh, this message translates to:
  /// **'入队结果'**
  String get autoCaptureDiagnosticQueueResult;

  /// No description provided for @autoCaptureDiagnosticOutcome.
  ///
  /// In zh, this message translates to:
  /// **'处理结果'**
  String get autoCaptureDiagnosticOutcome;

  /// No description provided for @autoCaptureDiagnosticSucceeded.
  ///
  /// In zh, this message translates to:
  /// **'成功'**
  String get autoCaptureDiagnosticSucceeded;

  /// No description provided for @autoCaptureDiagnosticFailed.
  ///
  /// In zh, this message translates to:
  /// **'失败'**
  String get autoCaptureDiagnosticFailed;

  /// No description provided for @autoCaptureDiagnosticPassed.
  ///
  /// In zh, this message translates to:
  /// **'通过'**
  String get autoCaptureDiagnosticPassed;

  /// No description provided for @autoCaptureDiagnosticRejected.
  ///
  /// In zh, this message translates to:
  /// **'未通过'**
  String get autoCaptureDiagnosticRejected;

  /// No description provided for @autoCaptureDiagnosticEnqueued.
  ///
  /// In zh, this message translates to:
  /// **'成功'**
  String get autoCaptureDiagnosticEnqueued;

  /// No description provided for @autoCaptureDiagnosticDuplicate.
  ///
  /// In zh, this message translates to:
  /// **'已去重'**
  String get autoCaptureDiagnosticDuplicate;

  /// No description provided for @autoCaptureDiagnosticNotRun.
  ///
  /// In zh, this message translates to:
  /// **'未执行'**
  String get autoCaptureDiagnosticNotRun;

  /// No description provided for @autoCaptureDiagnosticOutcomeNativeDisabled.
  ///
  /// In zh, this message translates to:
  /// **'原生开关关闭'**
  String get autoCaptureDiagnosticOutcomeNativeDisabled;

  /// No description provided for @autoCaptureDiagnosticOutcomeSourceBlocked.
  ///
  /// In zh, this message translates to:
  /// **'来源不在监听范围'**
  String get autoCaptureDiagnosticOutcomeSourceBlocked;

  /// No description provided for @autoCaptureDiagnosticOutcomeTextUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'标准通知字段没有正文'**
  String get autoCaptureDiagnosticOutcomeTextUnavailable;

  /// No description provided for @autoCaptureDiagnosticOutcomeFinancialRejected.
  ///
  /// In zh, this message translates to:
  /// **'缺少数字或交易关键词'**
  String get autoCaptureDiagnosticOutcomeFinancialRejected;

  /// No description provided for @autoCaptureDiagnosticOutcomeQueued.
  ///
  /// In zh, this message translates to:
  /// **'已写入原生队列'**
  String get autoCaptureDiagnosticOutcomeQueued;

  /// No description provided for @autoCaptureDiagnosticOutcomeDuplicate.
  ///
  /// In zh, this message translates to:
  /// **'重复通知，未重复入队'**
  String get autoCaptureDiagnosticOutcomeDuplicate;

  /// No description provided for @autoCaptureDiagnosticOutcomeQueueWriteFailed.
  ///
  /// In zh, this message translates to:
  /// **'原生队列保存失败'**
  String get autoCaptureDiagnosticOutcomeQueueWriteFailed;

  /// No description provided for @autoCaptureSourcesTitle.
  ///
  /// In zh, this message translates to:
  /// **'采集与安全边界'**
  String get autoCaptureSourcesTitle;

  /// No description provided for @autoCaptureNotificationTitle.
  ///
  /// In zh, this message translates to:
  /// **'支付通知监听'**
  String get autoCaptureNotificationTitle;

  /// No description provided for @autoCaptureNotificationDesc.
  ///
  /// In zh, this message translates to:
  /// **'监听已选支付来源；通知先保存为原始事件'**
  String get autoCaptureNotificationDesc;

  /// No description provided for @autoCaptureNotificationPermissionNeeded.
  ///
  /// In zh, this message translates to:
  /// **'需要在系统“通知使用权”中授权'**
  String get autoCaptureNotificationPermissionNeeded;

  /// No description provided for @autoCaptureSmsTitle.
  ///
  /// In zh, this message translates to:
  /// **'消费短信补充'**
  String get autoCaptureSmsTitle;

  /// No description provided for @autoCaptureSmsDesc.
  ///
  /// In zh, this message translates to:
  /// **'可选，仅接收开启后的新短信，不读取历史短信'**
  String get autoCaptureSmsDesc;

  /// No description provided for @autoCaptureSmsUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'Google Play 渠道不包含短信权限，请使用通知监听或 GitHub 版本'**
  String get autoCaptureSmsUnavailable;

  /// No description provided for @autoCaptureSmsPermissionDenied.
  ///
  /// In zh, this message translates to:
  /// **'未获得短信权限，短信补充保持关闭'**
  String get autoCaptureSmsPermissionDenied;

  /// No description provided for @autoCaptureAppSourcesTitle.
  ///
  /// In zh, this message translates to:
  /// **'通知来源与账户类型'**
  String get autoCaptureAppSourcesTitle;

  /// No description provided for @autoCaptureAppSourcesDesc.
  ///
  /// In zh, this message translates to:
  /// **'选择允许或排除的 APP，并设置识别使用的账户类型。'**
  String get autoCaptureAppSourcesDesc;

  /// No description provided for @autoCaptureAllowedMode.
  ///
  /// In zh, this message translates to:
  /// **'仅识别所选 APP'**
  String get autoCaptureAllowedMode;

  /// No description provided for @autoCaptureExcludedMode.
  ///
  /// In zh, this message translates to:
  /// **'识别全部，排除所选 APP'**
  String get autoCaptureExcludedMode;

  /// No description provided for @autoCaptureAllowedModeHint.
  ///
  /// In zh, this message translates to:
  /// **'勾选允许识别的 APP。未选择任何 APP 时，不识别通知。'**
  String get autoCaptureAllowedModeHint;

  /// No description provided for @autoCaptureExcludedModeHint.
  ///
  /// In zh, this message translates to:
  /// **'勾选不参与识别的 APP。其余通知仍需通过交易内容筛选。'**
  String get autoCaptureExcludedModeHint;

  /// No description provided for @autoCaptureAccountTypeHint.
  ///
  /// In zh, this message translates to:
  /// **'账户类型仅用于当前账本内匹配。多个同类账户需要账户名或卡尾号等信息，无法唯一匹配时保留待复核。'**
  String get autoCaptureAccountTypeHint;

  /// No description provided for @autoCaptureAppsSearch.
  ///
  /// In zh, this message translates to:
  /// **'搜索应用名称或包名'**
  String get autoCaptureAppsSearch;

  /// No description provided for @autoCaptureAppsReadFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法读取已安装应用，可重试；已配置的来源仍可编辑。'**
  String get autoCaptureAppsReadFailed;

  /// No description provided for @autoCaptureAppsVisibilityHint.
  ///
  /// In zh, this message translates to:
  /// **'显示有桌面入口的已安装应用及已知通知来源。部分系统应用受 Android 可见性限制。'**
  String get autoCaptureAppsVisibilityHint;

  /// No description provided for @autoCaptureAppNotVisible.
  ///
  /// In zh, this message translates to:
  /// **'已知来源 · 当前未读取到应用'**
  String get autoCaptureAppNotVisible;

  /// No description provided for @autoCaptureAppsEmpty.
  ///
  /// In zh, this message translates to:
  /// **'没有匹配的应用'**
  String get autoCaptureAppsEmpty;

  /// No description provided for @autoCaptureAccountTypeAuto.
  ///
  /// In zh, this message translates to:
  /// **'自动匹配'**
  String get autoCaptureAccountTypeAuto;

  /// No description provided for @autoCaptureAppAccountType.
  ///
  /// In zh, this message translates to:
  /// **'识别账户类型'**
  String get autoCaptureAppAccountType;

  /// No description provided for @autoCaptureAllowedAppsCount.
  ///
  /// In zh, this message translates to:
  /// **'允许 {count} 个 APP'**
  String autoCaptureAllowedAppsCount(int count);

  /// No description provided for @autoCaptureExcludedAppsCount.
  ///
  /// In zh, this message translates to:
  /// **'排除 {count} 个 APP'**
  String autoCaptureExcludedAppsCount(int count);

  /// No description provided for @autoCaptureListenAllTitle.
  ///
  /// In zh, this message translates to:
  /// **'覆盖银行等全部来源'**
  String get autoCaptureListenAllTitle;

  /// No description provided for @autoCaptureListenAllDesc.
  ///
  /// In zh, this message translates to:
  /// **'开启后可覆盖银行 App；读取所有通知后仍先做金融关键词过滤，隐私范围更大'**
  String get autoCaptureListenAllDesc;

  /// No description provided for @autoCaptureAiAssistTitle.
  ///
  /// In zh, this message translates to:
  /// **'AI 补充识别'**
  String get autoCaptureAiAssistTitle;

  /// No description provided for @autoCaptureAiAssistDesc.
  ///
  /// In zh, this message translates to:
  /// **'本地规则不足时发送原文到你配置的 AI；结果始终待确认，不会自动入账'**
  String get autoCaptureAiAssistDesc;

  /// No description provided for @autoCaptureAiAssistNotConfigured.
  ///
  /// In zh, this message translates to:
  /// **'请先在 AI 设置中配置请求地址、密钥和模型'**
  String get autoCaptureAiAssistNotConfigured;

  /// No description provided for @autoCaptureAiAssistedLabel.
  ///
  /// In zh, this message translates to:
  /// **'AI 已补充'**
  String get autoCaptureAiAssistedLabel;

  /// No description provided for @autoCaptureAutoPostTitle.
  ///
  /// In zh, this message translates to:
  /// **'高置信度自动入账'**
  String get autoCaptureAutoPostTitle;

  /// No description provided for @autoCaptureAutoPostDesc.
  ///
  /// In zh, this message translates to:
  /// **'金额、账户、类型和分类都明确时才自动创建交易'**
  String get autoCaptureAutoPostDesc;

  /// No description provided for @autoCaptureRulesTitle.
  ///
  /// In zh, this message translates to:
  /// **'自动识别规则'**
  String get autoCaptureRulesTitle;

  /// No description provided for @autoCaptureRulesSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'本地规则优先于历史学习与后续 AI 补充'**
  String get autoCaptureRulesSubtitle;

  /// No description provided for @autoCaptureRulesEmpty.
  ///
  /// In zh, this message translates to:
  /// **'还没有规则。点右上角新增一条可解释的确定性规则。'**
  String get autoCaptureRulesEmpty;

  /// No description provided for @autoCaptureQueueTitle.
  ///
  /// In zh, this message translates to:
  /// **'待处理与最近自动入账'**
  String get autoCaptureQueueTitle;

  /// No description provided for @autoCaptureReplayRecent.
  ///
  /// In zh, this message translates to:
  /// **'回放最近事件'**
  String get autoCaptureReplayRecent;

  /// No description provided for @entryPostDate.
  ///
  /// In zh, this message translates to:
  /// **'银行记账日'**
  String get entryPostDate;

  /// No description provided for @entryPostingDate.
  ///
  /// In zh, this message translates to:
  /// **'入账日期（选填）'**
  String get entryPostingDate;

  /// No description provided for @entryPostingDateUnset.
  ///
  /// In zh, this message translates to:
  /// **'未填写，按消费时间计算'**
  String get entryPostingDateUnset;

  /// No description provided for @entryPostingTime.
  ///
  /// In zh, this message translates to:
  /// **'入账时间（选填）'**
  String get entryPostingTime;

  /// No description provided for @entryPostingTimeUnset.
  ///
  /// In zh, this message translates to:
  /// **'未记录具体时间'**
  String get entryPostingTimeUnset;

  /// No description provided for @entryPostingDateClear.
  ///
  /// In zh, this message translates to:
  /// **'清除入账日期'**
  String get entryPostingDateClear;

  /// No description provided for @entryPostingTimeClear.
  ///
  /// In zh, this message translates to:
  /// **'仅保留入账日期'**
  String get entryPostingTimeClear;

  /// No description provided for @entryPostingDateHint.
  ///
  /// In zh, this message translates to:
  /// **'账单优先按入账日期和时间计算；未填写时按消费时间。银行已确认的账期仍优先。'**
  String get entryPostingDateHint;

  /// No description provided for @entryPostingPrecision.
  ///
  /// In zh, this message translates to:
  /// **'入账时间精度'**
  String get entryPostingPrecision;

  /// No description provided for @entryTimePrecisionDate.
  ///
  /// In zh, this message translates to:
  /// **'仅日期'**
  String get entryTimePrecisionDate;

  /// No description provided for @entryTimePrecisionMinute.
  ///
  /// In zh, this message translates to:
  /// **'精确到分钟'**
  String get entryTimePrecisionMinute;

  /// No description provided for @entryTimePrecisionSecond.
  ///
  /// In zh, this message translates to:
  /// **'精确到秒'**
  String get entryTimePrecisionSecond;

  /// No description provided for @statementPostBillRefund.
  ///
  /// In zh, this message translates to:
  /// **'出账后退款'**
  String get statementPostBillRefund;

  /// No description provided for @statementCorrectPaid.
  ///
  /// In zh, this message translates to:
  /// **'修正实际已还金额（不含退款）'**
  String get statementCorrectPaid;

  /// No description provided for @statementPaidCorrected.
  ///
  /// In zh, this message translates to:
  /// **'实际已还金额已修正，退款仍单独冲抵'**
  String get statementPaidCorrected;

  /// No description provided for @statementPaidCorrectionRejected.
  ///
  /// In zh, this message translates to:
  /// **'修正失败：金额不能低于已有还款分配'**
  String get statementPaidCorrectionRejected;

  /// No description provided for @entryTimeSource.
  ///
  /// In zh, this message translates to:
  /// **'交易时间来源'**
  String get entryTimeSource;

  /// No description provided for @entryPostingSource.
  ///
  /// In zh, this message translates to:
  /// **'银行记账日来源'**
  String get entryPostingSource;

  /// No description provided for @entryAmountSource.
  ///
  /// In zh, this message translates to:
  /// **'金额核准来源'**
  String get entryAmountSource;

  /// No description provided for @entryMerchantSource.
  ///
  /// In zh, this message translates to:
  /// **'商户来源'**
  String get entryMerchantSource;

  /// No description provided for @autoCaptureReplayResult.
  ///
  /// In zh, this message translates to:
  /// **'已重新解析 {count} 条事件'**
  String autoCaptureReplayResult(int count);

  /// No description provided for @autoCaptureQueueEmpty.
  ///
  /// In zh, this message translates to:
  /// **'暂时没有待处理事件'**
  String get autoCaptureQueueEmpty;

  /// No description provided for @autoCaptureReview.
  ///
  /// In zh, this message translates to:
  /// **'复核记账'**
  String get autoCaptureReview;

  /// No description provided for @autoCaptureMerge.
  ///
  /// In zh, this message translates to:
  /// **'合并已有交易'**
  String get autoCaptureMerge;

  /// No description provided for @autoCaptureUndo.
  ///
  /// In zh, this message translates to:
  /// **'撤销自动入账'**
  String get autoCaptureUndo;

  /// No description provided for @autoCaptureRetry.
  ///
  /// In zh, this message translates to:
  /// **'重新解析'**
  String get autoCaptureRetry;

  /// No description provided for @autoCaptureIgnore.
  ///
  /// In zh, this message translates to:
  /// **'忽略'**
  String get autoCaptureIgnore;

  /// No description provided for @autoCaptureMisidentified.
  ///
  /// In zh, this message translates to:
  /// **'标记误识别'**
  String get autoCaptureMisidentified;

  /// No description provided for @autoCaptureSelectVisible.
  ///
  /// In zh, this message translates to:
  /// **'全选当前列表'**
  String get autoCaptureSelectVisible;

  /// No description provided for @autoCaptureBatchMisidentified.
  ///
  /// In zh, this message translates to:
  /// **'批量误识别'**
  String get autoCaptureBatchMisidentified;

  /// No description provided for @autoCaptureBatchDelete.
  ///
  /// In zh, this message translates to:
  /// **'批量删除'**
  String get autoCaptureBatchDelete;

  /// No description provided for @autoCaptureBatchMisidentifiedTitle.
  ///
  /// In zh, this message translates to:
  /// **'批量标记误识别？'**
  String get autoCaptureBatchMisidentifiedTitle;

  /// No description provided for @autoCaptureBatchMisidentifiedMessage.
  ///
  /// In zh, this message translates to:
  /// **'将所选 {count} 条事件标记为误识别并移出待处理列表。原文保留，已生成的交易不变。'**
  String autoCaptureBatchMisidentifiedMessage(int count);

  /// No description provided for @autoCaptureBatchDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'批量删除识别记录？'**
  String get autoCaptureBatchDeleteTitle;

  /// No description provided for @autoCaptureBatchDeleteMessage.
  ///
  /// In zh, this message translates to:
  /// **'删除所选 {count} 条识别记录及原文，无法恢复。已生成的交易不受影响。'**
  String autoCaptureBatchDeleteMessage(int count);

  /// No description provided for @autoCaptureBatchMisidentifiedResult.
  ///
  /// In zh, this message translates to:
  /// **'已标记 {count} 条误识别事件'**
  String autoCaptureBatchMisidentifiedResult(int count);

  /// No description provided for @autoCaptureBatchDeleteResult.
  ///
  /// In zh, this message translates to:
  /// **'已删除 {count} 条识别记录'**
  String autoCaptureBatchDeleteResult(int count);

  /// No description provided for @autoCaptureBatchChanged.
  ///
  /// In zh, this message translates to:
  /// **'所选记录已发生变化，请重新选择'**
  String get autoCaptureBatchChanged;

  /// No description provided for @autoCaptureNeedsMoreInfo.
  ///
  /// In zh, this message translates to:
  /// **'暂不能生成记账草稿，请检查通知原文或补充规则后重试'**
  String get autoCaptureNeedsMoreInfo;

  /// No description provided for @autoCaptureConfirmRefundTitle.
  ///
  /// In zh, this message translates to:
  /// **'确认创建退款？'**
  String get autoCaptureConfirmRefundTitle;

  /// No description provided for @autoCaptureConfirmRefundMessage.
  ///
  /// In zh, this message translates to:
  /// **'将把这条事件关联到所选原支出并创建已到账退款。请确认金额、账户和原消费均正确。'**
  String get autoCaptureConfirmRefundMessage;

  /// No description provided for @autoCaptureSelectRefundExpenseTitle.
  ///
  /// In zh, this message translates to:
  /// **'选择原消费'**
  String get autoCaptureSelectRefundExpenseTitle;

  /// No description provided for @autoCaptureSelectRefundExpenseHint.
  ///
  /// In zh, this message translates to:
  /// **'请选择这笔退款对应的原消费；确认后会冲减该笔支出的净额。'**
  String get autoCaptureSelectRefundExpenseHint;

  /// No description provided for @autoCaptureNoRefundExpenseCandidate.
  ///
  /// In zh, this message translates to:
  /// **'没有可关联的原消费，请确认目标账本中已记录原交易，且剩余可退金额足够。'**
  String get autoCaptureNoRefundExpenseCandidate;

  /// No description provided for @autoCaptureRuleCreateTitle.
  ///
  /// In zh, this message translates to:
  /// **'新增自动识别规则'**
  String get autoCaptureRuleCreateTitle;

  /// No description provided for @autoCaptureRuleEditTitle.
  ///
  /// In zh, this message translates to:
  /// **'编辑自动识别规则'**
  String get autoCaptureRuleEditTitle;

  /// No description provided for @autoCaptureRuleName.
  ///
  /// In zh, this message translates to:
  /// **'规则名称'**
  String get autoCaptureRuleName;

  /// No description provided for @autoCaptureRuleConditions.
  ///
  /// In zh, this message translates to:
  /// **'匹配条件（同时满足）'**
  String get autoCaptureRuleConditions;

  /// No description provided for @autoCaptureRuleActions.
  ///
  /// In zh, this message translates to:
  /// **'命中后执行'**
  String get autoCaptureRuleActions;

  /// No description provided for @autoCaptureRuleSourceKind.
  ///
  /// In zh, this message translates to:
  /// **'来源通道'**
  String get autoCaptureRuleSourceKind;

  /// No description provided for @autoCaptureRuleSourceId.
  ///
  /// In zh, this message translates to:
  /// **'来源包名或短信号码（可选）'**
  String get autoCaptureRuleSourceId;

  /// No description provided for @autoCaptureRuleKeyword.
  ///
  /// In zh, this message translates to:
  /// **'原文包含关键词'**
  String get autoCaptureRuleKeyword;

  /// No description provided for @autoCaptureRuleCardLast4.
  ///
  /// In zh, this message translates to:
  /// **'卡号后四位'**
  String get autoCaptureRuleCardLast4;

  /// No description provided for @autoCaptureRuleAmount.
  ///
  /// In zh, this message translates to:
  /// **'精确金额'**
  String get autoCaptureRuleAmount;

  /// No description provided for @autoCaptureRuleMatchKind.
  ///
  /// In zh, this message translates to:
  /// **'已识别类型'**
  String get autoCaptureRuleMatchKind;

  /// No description provided for @autoCaptureRuleSetKind.
  ///
  /// In zh, this message translates to:
  /// **'设置交易类型'**
  String get autoCaptureRuleSetKind;

  /// No description provided for @autoCaptureRuleAccount.
  ///
  /// In zh, this message translates to:
  /// **'设置账户'**
  String get autoCaptureRuleAccount;

  /// No description provided for @autoCaptureRuleToAccount.
  ///
  /// In zh, this message translates to:
  /// **'设置转入账户'**
  String get autoCaptureRuleToAccount;

  /// No description provided for @autoCaptureRuleCategory.
  ///
  /// In zh, this message translates to:
  /// **'设置分类'**
  String get autoCaptureRuleCategory;

  /// No description provided for @autoCaptureRuleTags.
  ///
  /// In zh, this message translates to:
  /// **'设置项目/场景标签'**
  String get autoCaptureRuleTags;

  /// No description provided for @autoCaptureRuleMerchant.
  ///
  /// In zh, this message translates to:
  /// **'规范商户名称'**
  String get autoCaptureRuleMerchant;

  /// No description provided for @autoCaptureRuleAny.
  ///
  /// In zh, this message translates to:
  /// **'不限制'**
  String get autoCaptureRuleAny;

  /// No description provided for @autoCaptureRuleNoChange.
  ///
  /// In zh, this message translates to:
  /// **'不修改'**
  String get autoCaptureRuleNoChange;

  /// No description provided for @autoCaptureRuleInvalid.
  ///
  /// In zh, this message translates to:
  /// **'请至少填写一个匹配条件和一个执行动作'**
  String get autoCaptureRuleInvalid;

  /// No description provided for @autoCaptureRuleDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除自动识别规则？'**
  String get autoCaptureRuleDeleteTitle;

  /// No description provided for @autoCaptureRuleDeleteMessage.
  ///
  /// In zh, this message translates to:
  /// **'删除后不会改写已经处理的事件，但后续事件不再应用这条规则。'**
  String get autoCaptureRuleDeleteMessage;

  /// No description provided for @autoCaptureSourceNotification.
  ///
  /// In zh, this message translates to:
  /// **'通知'**
  String get autoCaptureSourceNotification;

  /// No description provided for @autoCaptureSourceSms.
  ///
  /// In zh, this message translates to:
  /// **'短信'**
  String get autoCaptureSourceSms;

  /// No description provided for @autoCaptureSourceShared.
  ///
  /// In zh, this message translates to:
  /// **'分享文本'**
  String get autoCaptureSourceShared;

  /// No description provided for @autoCaptureSourceManual.
  ///
  /// In zh, this message translates to:
  /// **'手动导入'**
  String get autoCaptureSourceManual;

  /// No description provided for @autoCaptureKindCreditRepayment.
  ///
  /// In zh, this message translates to:
  /// **'信用卡还款'**
  String get autoCaptureKindCreditRepayment;

  /// No description provided for @autoCaptureKindCreditLineRepayment.
  ///
  /// In zh, this message translates to:
  /// **'花呗/白条还款'**
  String get autoCaptureKindCreditLineRepayment;

  /// No description provided for @autoCaptureKindCashback.
  ///
  /// In zh, this message translates to:
  /// **'红包/返现'**
  String get autoCaptureKindCashback;

  /// No description provided for @autoCaptureKindUnknown.
  ///
  /// In zh, this message translates to:
  /// **'未知'**
  String get autoCaptureKindUnknown;

  /// No description provided for @attentionCenterTitle.
  ///
  /// In zh, this message translates to:
  /// **'异常处理中心'**
  String get attentionCenterTitle;

  /// No description provided for @attentionCenterSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'集中查看并处理需要核对的账务数据'**
  String get attentionCenterSubtitle;

  /// No description provided for @attentionCenterShort.
  ///
  /// In zh, this message translates to:
  /// **'异常治理'**
  String get attentionCenterShort;

  /// No description provided for @attentionCenterPendingCount.
  ///
  /// In zh, this message translates to:
  /// **'待处理 {count}'**
  String attentionCenterPendingCount(int count);

  /// No description provided for @reminderEnabledAt.
  ///
  /// In zh, this message translates to:
  /// **'已开启 · {time}'**
  String reminderEnabledAt(String time);

  /// No description provided for @attentionCenterEmptyTitle.
  ///
  /// In zh, this message translates to:
  /// **'暂无待处理异常'**
  String get attentionCenterEmptyTitle;

  /// No description provided for @attentionCenterEmptyDescription.
  ///
  /// In zh, this message translates to:
  /// **'交易、汇率、正式账单和自动识别数据目前没有发现明确问题。'**
  String get attentionCenterEmptyDescription;

  /// No description provided for @attentionIssueAmountConflict.
  ///
  /// In zh, this message translates to:
  /// **'金额冲突'**
  String get attentionIssueAmountConflict;

  /// No description provided for @attentionIssueDuplicateTransaction.
  ///
  /// In zh, this message translates to:
  /// **'疑似重复'**
  String get attentionIssueDuplicateTransaction;

  /// No description provided for @attentionIssueUnmatchedRefund.
  ///
  /// In zh, this message translates to:
  /// **'待匹配退款'**
  String get attentionIssueUnmatchedRefund;

  /// No description provided for @attentionIssueUnallocatedRepayment.
  ///
  /// In zh, this message translates to:
  /// **'还款未关联账单'**
  String get attentionIssueUnallocatedRepayment;

  /// No description provided for @attentionIssueMissingExchangeRate.
  ///
  /// In zh, this message translates to:
  /// **'缺失汇率'**
  String get attentionIssueMissingExchangeRate;

  /// No description provided for @attentionIssueBankOnlyTransaction.
  ///
  /// In zh, this message translates to:
  /// **'正式来源仅有'**
  String get attentionIssueBankOnlyTransaction;

  /// No description provided for @attentionIssueLocalOnlyTransaction.
  ///
  /// In zh, this message translates to:
  /// **'本地流水仅有'**
  String get attentionIssueLocalOnlyTransaction;

  /// No description provided for @attentionIssueLowConfidenceCapture.
  ///
  /// In zh, this message translates to:
  /// **'低置信度识别'**
  String get attentionIssueLowConfidenceCapture;

  /// No description provided for @attentionIssueCaptureReview.
  ///
  /// In zh, this message translates to:
  /// **'自动识别待确认'**
  String get attentionIssueCaptureReview;

  /// No description provided for @attentionIssueCaptureFailure.
  ///
  /// In zh, this message translates to:
  /// **'自动识别失败'**
  String get attentionIssueCaptureFailure;

  /// No description provided for @attentionIssueAmountConflictDetail.
  ///
  /// In zh, this message translates to:
  /// **'正式来源金额与本地记录不一致'**
  String get attentionIssueAmountConflictDetail;

  /// No description provided for @attentionIssueDuplicateDetail.
  ///
  /// In zh, this message translates to:
  /// **'与已有交易高度相似，需要确认是否合并'**
  String get attentionIssueDuplicateDetail;

  /// No description provided for @attentionIssueRefundDetail.
  ///
  /// In zh, this message translates to:
  /// **'退款尚未找到可靠的原支出关系'**
  String get attentionIssueRefundDetail;

  /// No description provided for @attentionIssueRepaymentDetail.
  ///
  /// In zh, this message translates to:
  /// **'仍有还款金额未归属到正式账单'**
  String get attentionIssueRepaymentDetail;

  /// No description provided for @attentionIssueMissingRateDetail.
  ///
  /// In zh, this message translates to:
  /// **'影响 {count} 个账户或到期周期规则'**
  String attentionIssueMissingRateDetail(int count);

  /// No description provided for @attentionIssueBankOnlyDetail.
  ///
  /// In zh, this message translates to:
  /// **'正式来源有记录，本地流水缺失'**
  String get attentionIssueBankOnlyDetail;

  /// No description provided for @attentionIssueLocalOnlyDetail.
  ///
  /// In zh, this message translates to:
  /// **'本地有流水，正式来源未找到对应记录'**
  String get attentionIssueLocalOnlyDetail;

  /// No description provided for @attentionIssueLowConfidenceDetail.
  ///
  /// In zh, this message translates to:
  /// **'关键信息置信度较低，不会自动入账'**
  String get attentionIssueLowConfidenceDetail;

  /// No description provided for @attentionIssueCaptureReviewDetail.
  ///
  /// In zh, this message translates to:
  /// **'自动识别结果需要人工核对'**
  String get attentionIssueCaptureReviewDetail;

  /// No description provided for @attentionIssueCaptureFailureDetail.
  ///
  /// In zh, this message translates to:
  /// **'事件原文已保留，可在自动识别页重试'**
  String get attentionIssueCaptureFailureDetail;

  /// No description provided for @attentionCapturedEventFallback.
  ///
  /// In zh, this message translates to:
  /// **'自动识别记录'**
  String get attentionCapturedEventFallback;

  /// No description provided for @attentionMissingRateTitle.
  ///
  /// In zh, this message translates to:
  /// **'{code} 汇率'**
  String attentionMissingRateTitle(String code);

  /// No description provided for @attentionAllocateRepaymentTitle.
  ///
  /// In zh, this message translates to:
  /// **'关联还款到正式账单？'**
  String get attentionAllocateRepaymentTitle;

  /// No description provided for @attentionAllocateRepaymentMessage.
  ///
  /// In zh, this message translates to:
  /// **'将按到期日由早到晚自动分配这笔还款，超出已出账待还的部分仍保持未分配。'**
  String get attentionAllocateRepaymentMessage;

  /// No description provided for @attentionAllocateRepaymentAction.
  ///
  /// In zh, this message translates to:
  /// **'自动关联'**
  String get attentionAllocateRepaymentAction;

  /// No description provided for @attentionAllocateRepaymentSuccess.
  ///
  /// In zh, this message translates to:
  /// **'已关联到未结清账单'**
  String get attentionAllocateRepaymentSuccess;

  /// No description provided for @attentionAllocateRepaymentNoChange.
  ///
  /// In zh, this message translates to:
  /// **'没有可分配的未结清账单'**
  String get attentionAllocateRepaymentNoChange;

  /// No description provided for @restorePreviewTitle.
  ///
  /// In zh, this message translates to:
  /// **'确认恢复预览'**
  String get restorePreviewTitle;

  /// No description provided for @restorePreviewSummary.
  ///
  /// In zh, this message translates to:
  /// **'将恢复 {entries} 笔交易、{accounts} 个账户、{statements} 张正式账单。'**
  String restorePreviewSummary(int entries, int accounts, int statements);

  /// No description provided for @restorePreviewAccount.
  ///
  /// In zh, this message translates to:
  /// **'{name}：{amount}'**
  String restorePreviewAccount(String name, String amount);

  /// No description provided for @restorePreviewIssues.
  ///
  /// In zh, this message translates to:
  /// **'缺失账户：{missing}；悬空退款：{orphan}。'**
  String restorePreviewIssues(int missing, int orphan);

  /// No description provided for @restorePreviewLegacyRefund.
  ///
  /// In zh, this message translates to:
  /// **'旧版标量退款将在恢复时迁移为独立条目，已计入上方预测。'**
  String get restorePreviewLegacyRefund;

  /// No description provided for @sourceEvidenceSourceId.
  ///
  /// In zh, this message translates to:
  /// **'来源'**
  String get sourceEvidenceSourceId;

  /// No description provided for @sourceEvidenceTransactionId.
  ///
  /// In zh, this message translates to:
  /// **'来源交易号'**
  String get sourceEvidenceTransactionId;

  /// No description provided for @sourceEvidenceTransactionDate.
  ///
  /// In zh, this message translates to:
  /// **'来源交易时间'**
  String get sourceEvidenceTransactionDate;

  /// No description provided for @sourceEvidencePostingDate.
  ///
  /// In zh, this message translates to:
  /// **'来源记账日'**
  String get sourceEvidencePostingDate;

  /// No description provided for @sourceEvidenceAmount.
  ///
  /// In zh, this message translates to:
  /// **'来源金额'**
  String get sourceEvidenceAmount;

  /// No description provided for @sourceEvidenceMerchant.
  ///
  /// In zh, this message translates to:
  /// **'来源商户'**
  String get sourceEvidenceMerchant;

  /// No description provided for @entryAuditTitle.
  ///
  /// In zh, this message translates to:
  /// **'修改历史'**
  String get entryAuditTitle;

  /// 展开一条修改历史的字段明细。
  ///
  /// In zh, this message translates to:
  /// **'展开'**
  String get entryAuditExpand;

  /// 收起一条修改历史的字段明细，保留操作摘要和时间。
  ///
  /// In zh, this message translates to:
  /// **'收起'**
  String get entryAuditCollapse;

  /// No description provided for @entryAuditActorUser.
  ///
  /// In zh, this message translates to:
  /// **'用户'**
  String get entryAuditActorUser;

  /// No description provided for @entryAuditActorCapture.
  ///
  /// In zh, this message translates to:
  /// **'自动采集'**
  String get entryAuditActorCapture;

  /// No description provided for @entryAuditActorImport.
  ///
  /// In zh, this message translates to:
  /// **'账单导入'**
  String get entryAuditActorImport;

  /// No description provided for @entryAuditActorStatement.
  ///
  /// In zh, this message translates to:
  /// **'正式账单'**
  String get entryAuditActorStatement;

  /// No description provided for @entryAuditActorSystem.
  ///
  /// In zh, this message translates to:
  /// **'系统'**
  String get entryAuditActorSystem;

  /// No description provided for @entryAuditCreated.
  ///
  /// In zh, this message translates to:
  /// **'创建交易'**
  String get entryAuditCreated;

  /// No description provided for @entryAuditEdited.
  ///
  /// In zh, this message translates to:
  /// **'修改交易'**
  String get entryAuditEdited;

  /// No description provided for @entryAuditReconciled.
  ///
  /// In zh, this message translates to:
  /// **'核准交易'**
  String get entryAuditReconciled;

  /// No description provided for @entryAuditRefundChanged.
  ///
  /// In zh, this message translates to:
  /// **'修改退款'**
  String get entryAuditRefundChanged;

  /// No description provided for @entryAuditAmount.
  ///
  /// In zh, this message translates to:
  /// **'交易金额'**
  String get entryAuditAmount;

  /// No description provided for @entryAuditAccountAmount.
  ///
  /// In zh, this message translates to:
  /// **'账户金额'**
  String get entryAuditAccountAmount;

  /// No description provided for @entryAuditToAccountAmount.
  ///
  /// In zh, this message translates to:
  /// **'转入金额'**
  String get entryAuditToAccountAmount;

  /// No description provided for @entryAuditBaseAmount.
  ///
  /// In zh, this message translates to:
  /// **'本位币金额'**
  String get entryAuditBaseAmount;

  /// No description provided for @entryAuditConversionSource.
  ///
  /// In zh, this message translates to:
  /// **'换算来源'**
  String get entryAuditConversionSource;

  /// No description provided for @entryAuditAccount.
  ///
  /// In zh, this message translates to:
  /// **'付款账户'**
  String get entryAuditAccount;

  /// No description provided for @entryAuditToAccount.
  ///
  /// In zh, this message translates to:
  /// **'收款账户'**
  String get entryAuditToAccount;

  /// No description provided for @entryAuditNote.
  ///
  /// In zh, this message translates to:
  /// **'备注'**
  String get entryAuditNote;

  /// No description provided for @entryAuditTime.
  ///
  /// In zh, this message translates to:
  /// **'交易时间'**
  String get entryAuditTime;

  /// No description provided for @entryAuditPrecision.
  ///
  /// In zh, this message translates to:
  /// **'时间精度'**
  String get entryAuditPrecision;

  /// No description provided for @entryAuditPostDate.
  ///
  /// In zh, this message translates to:
  /// **'记账日'**
  String get entryAuditPostDate;

  /// No description provided for @entryAuditBillingCycle.
  ///
  /// In zh, this message translates to:
  /// **'账期'**
  String get entryAuditBillingCycle;

  /// No description provided for @entryAuditTags.
  ///
  /// In zh, this message translates to:
  /// **'标签'**
  String get entryAuditTags;

  /// No description provided for @entryAuditFee.
  ///
  /// In zh, this message translates to:
  /// **'手续费'**
  String get entryAuditFee;

  /// No description provided for @entryAuditRefundOf.
  ///
  /// In zh, this message translates to:
  /// **'原消费'**
  String get entryAuditRefundOf;

  /// No description provided for @entryAuditSettledAt.
  ///
  /// In zh, this message translates to:
  /// **'退款到账时间'**
  String get entryAuditSettledAt;

  /// No description provided for @entryAuditSources.
  ///
  /// In zh, this message translates to:
  /// **'来源记录'**
  String get entryAuditSources;

  /// No description provided for @referenceAmountLabel.
  ///
  /// In zh, this message translates to:
  /// **'折算金额（可选）'**
  String get referenceAmountLabel;

  /// No description provided for @referenceAmountHint.
  ///
  /// In zh, this message translates to:
  /// **'填写银行实际折算额后固定用于统计；留空时流水仅显示原币，统计使用最新汇率。'**
  String get referenceAmountHint;

  /// No description provided for @exchangeRateValue.
  ///
  /// In zh, this message translates to:
  /// **'汇率 {value}'**
  String exchangeRateValue(Object value);

  /// No description provided for @creditChildren.
  ///
  /// In zh, this message translates to:
  /// **'币种子账户'**
  String get creditChildren;

  /// No description provided for @creditParentTransactions.
  ///
  /// In zh, this message translates to:
  /// **'全部子账户流水'**
  String get creditParentTransactions;

  /// No description provided for @creditParentPick.
  ///
  /// In zh, this message translates to:
  /// **'按交易币种自动匹配'**
  String get creditParentPick;

  /// No description provided for @entryPostingAccount.
  ///
  /// In zh, this message translates to:
  /// **'入账账户'**
  String get entryPostingAccount;

  /// 记账页入账账户入口：自动匹配的实际账户币种
  ///
  /// In zh, this message translates to:
  /// **'自动（{currency}）'**
  String entryPostingAutomatic(String currency);

  /// No description provided for @creditCreateCurrency.
  ///
  /// In zh, this message translates to:
  /// **'该父账户还没有 {currency} 子账户，是否创建？'**
  String creditCreateCurrency(Object currency);

  /// No description provided for @creditRepaymentScope.
  ///
  /// In zh, this message translates to:
  /// **'还款范围'**
  String get creditRepaymentScope;

  /// No description provided for @creditRepaymentCurrent.
  ///
  /// In zh, this message translates to:
  /// **'当前待还金额'**
  String get creditRepaymentCurrent;

  /// No description provided for @creditRepaymentAll.
  ///
  /// In zh, this message translates to:
  /// **'全部待还金额'**
  String get creditRepaymentAll;

  /// No description provided for @creditRepaymentReferenceRequired.
  ///
  /// In zh, this message translates to:
  /// **'部分还款需要补齐还款范围内未结清外币消费的折算金额。当前账单全额结清可直接还款；超出当前账单的部分仍需补齐。'**
  String get creditRepaymentReferenceRequired;

  /// No description provided for @creditFillReference.
  ///
  /// In zh, this message translates to:
  /// **'去补齐折算金额'**
  String get creditFillReference;

  /// No description provided for @creditRepaymentEditBatch.
  ///
  /// In zh, this message translates to:
  /// **'此记录属于统一还款。修改时将一并替换该次全部币种的还款。'**
  String get creditRepaymentEditBatch;

  /// No description provided for @creditDeleteBatch.
  ///
  /// In zh, this message translates to:
  /// **'删除此记录会一并撤销本次统一还款的全部币种分配和扣款。'**
  String get creditDeleteBatch;

  /// No description provided for @creditChildAmount.
  ///
  /// In zh, this message translates to:
  /// **'{currency} 实际还款'**
  String creditChildAmount(Object currency);

  /// No description provided for @creditSourceTotal.
  ///
  /// In zh, this message translates to:
  /// **'实际扣款总额'**
  String get creditSourceTotal;

  /// No description provided for @creditHierarchyReview.
  ///
  /// In zh, this message translates to:
  /// **'旧账户配置存在冲突，未自动归并。可在信用主体设置中选择同一父账户后处理。'**
  String get creditHierarchyReview;

  /// No description provided for @automaticExchangeRates.
  ///
  /// In zh, this message translates to:
  /// **'自动更新汇率'**
  String get automaticExchangeRates;

  /// No description provided for @automaticExchangeRatesHint.
  ///
  /// In zh, this message translates to:
  /// **'Frankfurter 每日参考汇率；开启后每天打开应用时更新。仅发送币种，不发送账目。手填的同日汇率优先。'**
  String get automaticExchangeRatesHint;

  /// No description provided for @refreshExchangeRates.
  ///
  /// In zh, this message translates to:
  /// **'立即更新汇率'**
  String get refreshExchangeRates;

  /// No description provided for @exchangeRatesOnline.
  ///
  /// In zh, this message translates to:
  /// **'联网参考汇率'**
  String get exchangeRatesOnline;

  /// No description provided for @exchangeRatesSynced.
  ///
  /// In zh, this message translates to:
  /// **'最近同步：{date}'**
  String exchangeRatesSynced(Object date);

  /// No description provided for @exchangeRatesSyncFailed.
  ///
  /// In zh, this message translates to:
  /// **'汇率更新失败，继续使用本地缓存。'**
  String get exchangeRatesSyncFailed;

  /// No description provided for @statisticsMissingRates.
  ///
  /// In zh, this message translates to:
  /// **'缺少 {currencies} 汇率，汇总暂不完整。请补充汇率后查看。'**
  String statisticsMissingRates(Object currencies);

  /// No description provided for @clearReferenceAmount.
  ///
  /// In zh, this message translates to:
  /// **'清除折算金额'**
  String get clearReferenceAmount;

  /// No description provided for @creditNetValue.
  ///
  /// In zh, this message translates to:
  /// **'按账本本币估值'**
  String get creditNetValue;

  /// No description provided for @creditLinkParent.
  ///
  /// In zh, this message translates to:
  /// **'父账户'**
  String get creditLinkParent;

  /// No description provided for @creditMoveParent.
  ///
  /// In zh, this message translates to:
  /// **'归入已有父账户'**
  String get creditMoveParent;

  /// No description provided for @creditMoveParentConflict.
  ///
  /// In zh, this message translates to:
  /// **'币种或账单配置冲突，无法归并。请先核对账户设置。'**
  String get creditMoveParentConflict;

  /// No description provided for @creditRepaymentNoDebt.
  ///
  /// In zh, this message translates to:
  /// **'当前没有可还款的欠款。'**
  String get creditRepaymentNoDebt;

  /// No description provided for @creditRepaymentTooMuch.
  ///
  /// In zh, this message translates to:
  /// **'还款金额不能超过该币种实际欠款。'**
  String get creditRepaymentTooMuch;

  /// No description provided for @creditAddCurrencyChild.
  ///
  /// In zh, this message translates to:
  /// **'新增币种子账户'**
  String get creditAddCurrencyChild;

  /// No description provided for @creditCurrencyChildAdded.
  ///
  /// In zh, this message translates to:
  /// **'已新增 {currency} 子账户'**
  String creditCurrencyChildAdded(String currency);

  /// No description provided for @assetTrendMissingRateDetails.
  ///
  /// In zh, this message translates to:
  /// **'缺少 {currency} 在 {date} 或之前的历史汇率。请在“货币与汇率”中补充；自动更新不会补齐历史数据。'**
  String assetTrendMissingRateDetails(String currency, String date);

  /// No description provided for @accountParentLabel.
  ///
  /// In zh, this message translates to:
  /// **'所属主账户'**
  String get accountParentLabel;

  /// No description provided for @accountParentCreateNew.
  ///
  /// In zh, this message translates to:
  /// **'新建主账户'**
  String get accountParentCreateNew;

  /// No description provided for @accountParentSettings.
  ///
  /// In zh, this message translates to:
  /// **'主账户设置'**
  String get accountParentSettings;

  /// No description provided for @accountParentNameLabel.
  ///
  /// In zh, this message translates to:
  /// **'主账户名称'**
  String get accountParentNameLabel;

  /// No description provided for @accountParentEnable.
  ///
  /// In zh, this message translates to:
  /// **'启用多币种子账户'**
  String get accountParentEnable;

  /// No description provided for @accountPrimaryCurrency.
  ///
  /// In zh, this message translates to:
  /// **'主账户币种'**
  String get accountPrimaryCurrency;

  /// No description provided for @accountParentValuation.
  ///
  /// In zh, this message translates to:
  /// **'按主账户币种估值'**
  String get accountParentValuation;

  /// No description provided for @accountCurrencyChildExists.
  ///
  /// In zh, this message translates to:
  /// **'该主账户已包含此币种，请选择其他币种。'**
  String get accountCurrencyChildExists;

  /// No description provided for @notificationCaptureLogTitle.
  ///
  /// In zh, this message translates to:
  /// **'通知捕获日志'**
  String get notificationCaptureLogTitle;

  /// No description provided for @notificationCaptureLogPrivacy.
  ///
  /// In zh, this message translates to:
  /// **'日志仅保存在本机，保留最近 3 天。允许来源的通知均保存系统提供的文字，包括未通过交易筛选的通知；未允许或已排除的来源不保存正文。源应用未提供的内容无法补齐，日志不会改变识别或入账结果。'**
  String get notificationCaptureLogPrivacy;

  /// No description provided for @notificationCaptureLogEmpty.
  ///
  /// In zh, this message translates to:
  /// **'最近 3 天暂无捕获日志'**
  String get notificationCaptureLogEmpty;

  /// No description provided for @notificationCaptureLogEmptyHint.
  ///
  /// In zh, this message translates to:
  /// **'开启支付通知监听后，新收到的通知处理结果会显示在这里。'**
  String get notificationCaptureLogEmptyHint;

  /// No description provided for @notificationCaptureLogReadFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法读取通知捕获日志，请重试。'**
  String get notificationCaptureLogReadFailed;

  /// No description provided for @notificationCaptureLogRetry.
  ///
  /// In zh, this message translates to:
  /// **'重试'**
  String get notificationCaptureLogRetry;

  /// No description provided for @notificationCaptureLogLoadMore.
  ///
  /// In zh, this message translates to:
  /// **'加载更早日志'**
  String get notificationCaptureLogLoadMore;

  /// No description provided for @notificationCaptureLogClearTitle.
  ///
  /// In zh, this message translates to:
  /// **'清空捕获日志？'**
  String get notificationCaptureLogClearTitle;

  /// No description provided for @notificationCaptureLogClearMessage.
  ///
  /// In zh, this message translates to:
  /// **'仅删除通知捕获日志，不会删除待确认事件及其原文，也不会删除账目。清空后无法恢复。'**
  String get notificationCaptureLogClearMessage;

  /// No description provided for @notificationCaptureLogCleared.
  ///
  /// In zh, this message translates to:
  /// **'捕获日志已清空'**
  String get notificationCaptureLogCleared;

  /// No description provided for @notificationCaptureLogClearFailed.
  ///
  /// In zh, this message translates to:
  /// **'清空失败，日志仍保留，请重试。'**
  String get notificationCaptureLogClearFailed;

  /// No description provided for @notificationCaptureLogRecordedAt.
  ///
  /// In zh, this message translates to:
  /// **'捕获时间'**
  String get notificationCaptureLogRecordedAt;

  /// No description provided for @notificationCaptureLogOccurredAt.
  ///
  /// In zh, this message translates to:
  /// **'通知时间'**
  String get notificationCaptureLogOccurredAt;

  /// No description provided for @notificationCaptureLogSourceId.
  ///
  /// In zh, this message translates to:
  /// **'来源应用包名'**
  String get notificationCaptureLogSourceId;

  /// No description provided for @notificationCaptureLogRawText.
  ///
  /// In zh, this message translates to:
  /// **'通知原文'**
  String get notificationCaptureLogRawText;

  /// No description provided for @notificationCaptureLogUnavailableText.
  ///
  /// In zh, this message translates to:
  /// **'系统未提供可读取的通知文字。'**
  String get notificationCaptureLogUnavailableText;

  /// No description provided for @notificationCaptureLogPartialText.
  ///
  /// In zh, this message translates to:
  /// **'部分内容未能读取或已达到保存上限。'**
  String get notificationCaptureLogPartialText;

  /// No description provided for @notificationCaptureLogLegacyText.
  ///
  /// In zh, this message translates to:
  /// **'旧记录，可能仅含部分通知文字。'**
  String get notificationCaptureLogLegacyText;

  /// No description provided for @notificationCaptureLogNoBody.
  ///
  /// In zh, this message translates to:
  /// **'此结果未保留通知正文，仅记录处理状态。'**
  String get notificationCaptureLogNoBody;

  /// No description provided for @notificationCaptureLogDetails.
  ///
  /// In zh, this message translates to:
  /// **'查看详情与原文'**
  String get notificationCaptureLogDetails;

  /// No description provided for @notificationCaptureLogCollapse.
  ///
  /// In zh, this message translates to:
  /// **'收起详情'**
  String get notificationCaptureLogCollapse;

  /// No description provided for @notificationCaptureLogEntryHint.
  ///
  /// In zh, this message translates to:
  /// **'保留 3 天'**
  String get notificationCaptureLogEntryHint;

  /// No description provided for @investTitle.
  ///
  /// In zh, this message translates to:
  /// **'证券投资'**
  String get investTitle;

  /// No description provided for @investEnable.
  ///
  /// In zh, this message translates to:
  /// **'启用证券持仓'**
  String get investEnable;

  /// No description provided for @investOpeningHoldingTitle.
  ///
  /// In zh, this message translates to:
  /// **'期初持仓'**
  String get investOpeningHoldingTitle;

  /// No description provided for @investOpeningHoldingQuantity.
  ///
  /// In zh, this message translates to:
  /// **'期初数量'**
  String get investOpeningHoldingQuantity;

  /// No description provided for @investOpeningOptionTitle.
  ///
  /// In zh, this message translates to:
  /// **'期初期权持仓'**
  String get investOpeningOptionTitle;

  /// No description provided for @investOpeningOptionHint.
  ///
  /// In zh, this message translates to:
  /// **'录入期初已持有的合约。总成本填写多头实际总成本或空头净开仓所得，不再扣减或增加现金；留空表示未知。'**
  String get investOpeningOptionHint;

  /// No description provided for @investOpeningPortfolioHint.
  ///
  /// In zh, this message translates to:
  /// **'填写同一期初时刻的现金和已有持仓，可添加多只股票、基金和期权。现金只填实际现金余额（含冻结资金），不包含持仓市值；添加持仓不会再次扣款。全部核对后一起保存。'**
  String get investOpeningPortfolioHint;

  /// No description provided for @investOpeningEmpty.
  ///
  /// In zh, this message translates to:
  /// **'尚未添加期初持仓。可逐项添加，也可仅填写现金后启用。'**
  String get investOpeningEmpty;

  /// No description provided for @investOpeningAddStock.
  ///
  /// In zh, this message translates to:
  /// **'添加股票'**
  String get investOpeningAddStock;

  /// No description provided for @investOpeningAddOption.
  ///
  /// In zh, this message translates to:
  /// **'添加期权'**
  String get investOpeningAddOption;

  /// No description provided for @investOpeningAddFund.
  ///
  /// In zh, this message translates to:
  /// **'添加基金'**
  String get investOpeningAddFund;

  /// No description provided for @investOpeningRemove.
  ///
  /// In zh, this message translates to:
  /// **'移除'**
  String get investOpeningRemove;

  /// No description provided for @investOpeningDuplicate.
  ///
  /// In zh, this message translates to:
  /// **'此证券的相同方向已录入，请编辑已有条目，不要重复添加。'**
  String get investOpeningDuplicate;

  /// No description provided for @investOpeningContractConflict.
  ///
  /// In zh, this message translates to:
  /// **'同一期权的合约规格不一致，请核对已有条目。'**
  String get investOpeningContractConflict;

  /// No description provided for @investOpeningPriceConflict.
  ///
  /// In zh, this message translates to:
  /// **'同一证券的多空持仓须使用一致的参考价，请核对已有条目。'**
  String get investOpeningPriceConflict;

  /// No description provided for @investOpeningMarginConflict.
  ///
  /// In zh, this message translates to:
  /// **'同一期权的多空持仓共用一份冻结保证金，请填写一致的总冻结额。'**
  String get investOpeningMarginConflict;

  /// No description provided for @investSetupHint.
  ///
  /// In zh, this message translates to:
  /// **'请确认期初现金。若原余额包含股票，请将现金与持仓分别填写，避免重复计入。'**
  String get investSetupHint;

  /// No description provided for @investCash.
  ///
  /// In zh, this message translates to:
  /// **'现金'**
  String get investCash;

  /// No description provided for @investNetValue.
  ///
  /// In zh, this message translates to:
  /// **'参考净值'**
  String get investNetValue;

  /// No description provided for @investMarketValue.
  ///
  /// In zh, this message translates to:
  /// **'持仓净值'**
  String get investMarketValue;

  /// No description provided for @investPositionMarketValue.
  ///
  /// In zh, this message translates to:
  /// **'持仓市值'**
  String get investPositionMarketValue;

  /// No description provided for @investRealized.
  ///
  /// In zh, this message translates to:
  /// **'已实现盈亏'**
  String get investRealized;

  /// No description provided for @investUnrealized.
  ///
  /// In zh, this message translates to:
  /// **'未实现盈亏'**
  String get investUnrealized;

  /// No description provided for @investIncome.
  ///
  /// In zh, this message translates to:
  /// **'净股息、分红与费用'**
  String get investIncome;

  /// No description provided for @investPositions.
  ///
  /// In zh, this message translates to:
  /// **'持仓'**
  String get investPositions;

  /// No description provided for @investSortOriginal.
  ///
  /// In zh, this message translates to:
  /// **'默认顺序'**
  String get investSortOriginal;

  /// No description provided for @investSortMarketValueDesc.
  ///
  /// In zh, this message translates to:
  /// **'市值降序'**
  String get investSortMarketValueDesc;

  /// No description provided for @investSortMarketValueAsc.
  ///
  /// In zh, this message translates to:
  /// **'市值升序'**
  String get investSortMarketValueAsc;

  /// No description provided for @investSortUnrealizedDesc.
  ///
  /// In zh, this message translates to:
  /// **'盈亏金额降序'**
  String get investSortUnrealizedDesc;

  /// No description provided for @investSortUnrealizedAsc.
  ///
  /// In zh, this message translates to:
  /// **'盈亏金额升序'**
  String get investSortUnrealizedAsc;

  /// No description provided for @investRecords.
  ///
  /// In zh, this message translates to:
  /// **'投资记录'**
  String get investRecords;

  /// No description provided for @investNewTrade.
  ///
  /// In zh, this message translates to:
  /// **'记录股票交易'**
  String get investNewTrade;

  /// No description provided for @investEmpty.
  ///
  /// In zh, this message translates to:
  /// **'暂无证券持仓'**
  String get investEmpty;

  /// No description provided for @investManualHint.
  ///
  /// In zh, this message translates to:
  /// **'当前使用手填参考价。行情验证只查询公开数据，不自动改写成交或估值。'**
  String get investManualHint;

  /// No description provided for @investSymbol.
  ///
  /// In zh, this message translates to:
  /// **'证券代码'**
  String get investSymbol;

  /// No description provided for @investName.
  ///
  /// In zh, this message translates to:
  /// **'证券名称'**
  String get investName;

  /// No description provided for @investMarket.
  ///
  /// In zh, this message translates to:
  /// **'市场'**
  String get investMarket;

  /// No description provided for @investMarketUS.
  ///
  /// In zh, this message translates to:
  /// **'美股'**
  String get investMarketUS;

  /// No description provided for @investMarketCN.
  ///
  /// In zh, this message translates to:
  /// **'A 股'**
  String get investMarketCN;

  /// No description provided for @investMarketHK.
  ///
  /// In zh, this message translates to:
  /// **'港股'**
  String get investMarketHK;

  /// No description provided for @investBuy.
  ///
  /// In zh, this message translates to:
  /// **'买入'**
  String get investBuy;

  /// No description provided for @investSell.
  ///
  /// In zh, this message translates to:
  /// **'卖出'**
  String get investSell;

  /// No description provided for @investShort.
  ///
  /// In zh, this message translates to:
  /// **'卖空'**
  String get investShort;

  /// No description provided for @investCover.
  ///
  /// In zh, this message translates to:
  /// **'回补'**
  String get investCover;

  /// No description provided for @investDividend.
  ///
  /// In zh, this message translates to:
  /// **'股息'**
  String get investDividend;

  /// No description provided for @investFee.
  ///
  /// In zh, this message translates to:
  /// **'费用'**
  String get investFee;

  /// No description provided for @investSplit.
  ///
  /// In zh, this message translates to:
  /// **'拆股 / 合股'**
  String get investSplit;

  /// No description provided for @investTransferIn.
  ///
  /// In zh, this message translates to:
  /// **'持仓转入'**
  String get investTransferIn;

  /// No description provided for @investTransferOut.
  ///
  /// In zh, this message translates to:
  /// **'持仓转出'**
  String get investTransferOut;

  /// No description provided for @investQuantity.
  ///
  /// In zh, this message translates to:
  /// **'数量（股）'**
  String get investQuantity;

  /// No description provided for @investFundQuantity.
  ///
  /// In zh, this message translates to:
  /// **'数量（份）'**
  String get investFundQuantity;

  /// No description provided for @investFundOpeningQuantity.
  ///
  /// In zh, this message translates to:
  /// **'期初份额（可留空）'**
  String get investFundOpeningQuantity;

  /// No description provided for @investFundNewTrade.
  ///
  /// In zh, this message translates to:
  /// **'记录基金交易'**
  String get investFundNewTrade;

  /// No description provided for @investFundDistribution.
  ///
  /// In zh, this message translates to:
  /// **'分红'**
  String get investFundDistribution;

  /// No description provided for @investFundMarketUS.
  ///
  /// In zh, this message translates to:
  /// **'美国基金'**
  String get investFundMarketUS;

  /// No description provided for @investFundMarketCN.
  ///
  /// In zh, this message translates to:
  /// **'内地基金'**
  String get investFundMarketCN;

  /// No description provided for @investFundMarketHK.
  ///
  /// In zh, this message translates to:
  /// **'香港基金'**
  String get investFundMarketHK;

  /// No description provided for @investPrice.
  ///
  /// In zh, this message translates to:
  /// **'成交价'**
  String get investPrice;

  /// No description provided for @investTotalAmount.
  ///
  /// In zh, this message translates to:
  /// **'总额'**
  String get investTotalAmount;

  /// No description provided for @investSplitNew.
  ///
  /// In zh, this message translates to:
  /// **'新股数'**
  String get investSplitNew;

  /// No description provided for @investSplitOld.
  ///
  /// In zh, this message translates to:
  /// **'原股数'**
  String get investSplitOld;

  /// No description provided for @investFees.
  ///
  /// In zh, this message translates to:
  /// **'手续费 / 税费'**
  String get investFees;

  /// No description provided for @investReference.
  ///
  /// In zh, this message translates to:
  /// **'手填参考价'**
  String get investReference;

  /// No description provided for @investCost.
  ///
  /// In zh, this message translates to:
  /// **'剩余总成本'**
  String get investCost;

  /// No description provided for @investUnknown.
  ///
  /// In zh, this message translates to:
  /// **'未知 / 不完整'**
  String get investUnknown;

  /// No description provided for @investLong.
  ///
  /// In zh, this message translates to:
  /// **'多头'**
  String get investLong;

  /// No description provided for @investShortPosition.
  ///
  /// In zh, this message translates to:
  /// **'空头'**
  String get investShortPosition;

  /// No description provided for @investOpeningCash.
  ///
  /// In zh, this message translates to:
  /// **'期初现金'**
  String get investOpeningCash;

  /// No description provided for @investOpeningQuantity.
  ///
  /// In zh, this message translates to:
  /// **'期初持仓数量（可留空）'**
  String get investOpeningQuantity;

  /// No description provided for @investOpeningCost.
  ///
  /// In zh, this message translates to:
  /// **'期初总成本（留空表示未知）'**
  String get investOpeningCost;

  /// No description provided for @investOpeningUnitCost.
  ///
  /// In zh, this message translates to:
  /// **'期初单位成本'**
  String get investOpeningUnitCost;

  /// No description provided for @investOpeningUnitCostHint.
  ///
  /// In zh, this message translates to:
  /// **'填写每股／每份的平均成本，总成本按持仓数量自动计算；留空表示未知。'**
  String get investOpeningUnitCostHint;

  /// No description provided for @investAverageUnitCost.
  ///
  /// In zh, this message translates to:
  /// **'每股平均成本'**
  String get investAverageUnitCost;

  /// No description provided for @investClearHolding.
  ///
  /// In zh, this message translates to:
  /// **'清除持仓'**
  String get investClearHolding;

  /// No description provided for @investDeleteOpeningHolding.
  ///
  /// In zh, this message translates to:
  /// **'删除期初持仓'**
  String get investDeleteOpeningHolding;

  /// 删除持仓的范围与现金预览说明
  ///
  /// In zh, this message translates to:
  /// **'{name}\n将删除当前账户中该证券的全部多头、空头及历史记录：\n期初 {openingCount} 条，投资交易 {eventCount} 条，基金申购 {subscriptionCount} 笔（含付款、确认及退款）。\n现金：{before} → {after}\n已有现金核对保持不变，其余现金和盈亏按剩余记录重算。其他证券及账户不会被清除。此操作不可撤销。'**
  String investClearHoldingConfirm(
    String name,
    int openingCount,
    int eventCount,
    int subscriptionCount,
    String before,
    String after,
  );

  /// 删除持仓的范围与现金预览说明
  ///
  /// In zh, this message translates to:
  /// **'删除 {name} 的{direction}期初持仓（{openingCount} 条）。后续交易继续保留并重算。\n现金：{before} → {after}\n未保存的成本草稿不会保存。此操作不可撤销。'**
  String investDeleteOpeningConfirm(
    String name,
    String direction,
    int openingCount,
    String before,
    String after,
  );

  /// No description provided for @investRemoveTransferBlocked.
  ///
  /// In zh, this message translates to:
  /// **'该证券有关联的跨账户转移，暂不支持单独删除，以免改变另一账户的持仓。'**
  String get investRemoveTransferBlocked;

  /// No description provided for @investRemoveSettlementBlocked.
  ///
  /// In zh, this message translates to:
  /// **'该证券涉及期权实物交割，暂不支持单独删除，以免改变关联股票或期权的记录。'**
  String get investRemoveSettlementBlocked;

  /// No description provided for @investRemoveHistoryBlocked.
  ///
  /// In zh, this message translates to:
  /// **'删除会使后续持仓数量或现金不足，未作任何修改。请先核对相关交易。'**
  String get investRemoveHistoryBlocked;

  /// No description provided for @investHoldingRemoveFailed.
  ///
  /// In zh, this message translates to:
  /// **'未删除：资料已变化或保存失败，请重新打开确认后重试。'**
  String get investHoldingRemoveFailed;

  /// No description provided for @investHoldingRemoved.
  ///
  /// In zh, this message translates to:
  /// **'已删除持仓记录'**
  String get investHoldingRemoved;

  /// No description provided for @investCorrectOpeningCost.
  ///
  /// In zh, this message translates to:
  /// **'更正期初持仓'**
  String get investCorrectOpeningCost;

  /// No description provided for @investOpeningShares.
  ///
  /// In zh, this message translates to:
  /// **'期初股数'**
  String get investOpeningShares;

  /// No description provided for @investOpeningTotalCost.
  ///
  /// In zh, this message translates to:
  /// **'期初总成本'**
  String get investOpeningTotalCost;

  /// No description provided for @investCorrectOpeningCostHint.
  ///
  /// In zh, this message translates to:
  /// **'核对期初股数和每股平均成本，总成本按两者计算；成本留空表示未知。保存后重放后续交易，重算剩余持仓和盈亏，现金及成交记录不变。若数量不足以覆盖后续卖出、转出或交割，将拒绝保存。已有历史估值需重新核对。'**
  String get investCorrectOpeningCostHint;

  /// No description provided for @investOpeningQuantityInvalid.
  ///
  /// In zh, this message translates to:
  /// **'请输入大于零的期初股数，最多十二位整数、八位小数。移除期初持仓请使用删除入口。'**
  String get investOpeningQuantityInvalid;

  /// No description provided for @investUnitCostInvalid.
  ///
  /// In zh, this message translates to:
  /// **'请输入非负的每股成本，最多八位小数，并检查总成本是否超出支持范围。'**
  String get investUnitCostInvalid;

  /// No description provided for @investCostChanged.
  ///
  /// In zh, this message translates to:
  /// **'持仓资料已变化，请返回后重新打开期初持仓更正。当前草稿尚未保存。'**
  String get investCostChanged;

  /// No description provided for @investCostCorrectionFailed.
  ///
  /// In zh, this message translates to:
  /// **'期初持仓未保存。请检查数量和成本是否影响后续卖出、转出或交割；保存失败时原记录保持不变。'**
  String get investCostCorrectionFailed;

  /// No description provided for @investFinance.
  ///
  /// In zh, this message translates to:
  /// **'已确认此账户允许真实融资 / 负现金'**
  String get investFinance;

  /// No description provided for @investSaveError.
  ///
  /// In zh, this message translates to:
  /// **'未保存：请核对数字、币种、现金、期初日期及后续持仓数量。'**
  String get investSaveError;

  /// No description provided for @marketNoSecurities.
  ///
  /// In zh, this message translates to:
  /// **'尚未录入证券，暂无行情资料。录入证券交易或已有持仓后，可在这里查看。'**
  String get marketNoSecurities;

  /// No description provided for @marketSettings.
  ///
  /// In zh, this message translates to:
  /// **'联网与刷新'**
  String get marketSettings;

  /// No description provided for @marketHoldings.
  ///
  /// In zh, this message translates to:
  /// **'证券参考行情'**
  String get marketHoldings;

  /// No description provided for @marketEmptyHoldings.
  ///
  /// In zh, this message translates to:
  /// **'暂无需要展示的持仓行情。记录证券交易或已有持仓后，可在这里查看报价并选择估值依据。'**
  String get marketEmptyHoldings;

  /// No description provided for @marketReferencePrice.
  ///
  /// In zh, this message translates to:
  /// **'当前参考报价'**
  String get marketReferencePrice;

  /// No description provided for @investSearchOnline.
  ///
  /// In zh, this message translates to:
  /// **'联网搜索证券'**
  String get investSearchOnline;

  /// No description provided for @investSearchOnlineConsent.
  ///
  /// In zh, this message translates to:
  /// **'点击后仅向腾讯发送输入的证券代码或名称，服务方可见 IP；不发送账户、持仓或金额。结果仅补全代码和名称，请核对证券名称、市场及品种。'**
  String get investSearchOnlineConsent;

  /// No description provided for @investSearchOnlineFailed.
  ///
  /// In zh, this message translates to:
  /// **'证券资料查询失败，请稍后重试或手动填写。'**
  String get investSearchOnlineFailed;

  /// No description provided for @investSearchNoResults.
  ///
  /// In zh, this message translates to:
  /// **'未找到匹配证券，可继续手动填写。'**
  String get investSearchNoResults;

  /// No description provided for @investDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除此投资记录'**
  String get investDelete;

  /// No description provided for @investDeleteHint.
  ///
  /// In zh, this message translates to:
  /// **'删除后将重算成本、现金及后续持仓。跨账户转移须整体处理。'**
  String get investDeleteHint;

  /// No description provided for @investDate.
  ///
  /// In zh, this message translates to:
  /// **'成交时间'**
  String get investDate;

  /// No description provided for @investNote.
  ///
  /// In zh, this message translates to:
  /// **'备注'**
  String get investNote;

  /// No description provided for @investSplitHint.
  ///
  /// In zh, this message translates to:
  /// **'拆股时：数量填新股数、价格填旧股数；总成本不变，参考价另行确认。股息/费用时：价格填实际总额。'**
  String get investSplitHint;

  /// No description provided for @investOpeningDate.
  ///
  /// In zh, this message translates to:
  /// **'期初生效时间'**
  String get investOpeningDate;

  /// No description provided for @investReprice.
  ///
  /// In zh, this message translates to:
  /// **'修改参考价'**
  String get investReprice;

  /// No description provided for @investTransfer.
  ///
  /// In zh, this message translates to:
  /// **'转移持仓'**
  String get investTransfer;

  /// No description provided for @investTarget.
  ///
  /// In zh, this message translates to:
  /// **'转入账户'**
  String get investTarget;

  /// No description provided for @investCostEdit.
  ///
  /// In zh, this message translates to:
  /// **'补充期初成本'**
  String get investCostEdit;

  /// No description provided for @investCashCheck.
  ///
  /// In zh, this message translates to:
  /// **'核对现金'**
  String get investCashCheck;

  /// No description provided for @investCashHint.
  ///
  /// In zh, this message translates to:
  /// **'只校准现金，不改写股票数量与成本。'**
  String get investCashHint;

  /// No description provided for @investShortHint.
  ///
  /// In zh, this message translates to:
  /// **'空头有回补义务，收到卖空款不会立即增加净资产。'**
  String get investShortHint;

  /// No description provided for @investEnableOpening.
  ///
  /// In zh, this message translates to:
  /// **'启用与期初'**
  String get investEnableOpening;

  /// No description provided for @investCurrency.
  ///
  /// In zh, this message translates to:
  /// **'结算币种'**
  String get investCurrency;

  /// No description provided for @investTransferHint.
  ///
  /// In zh, this message translates to:
  /// **'两端必须是同账本同币种的已启用投资账户。'**
  String get investTransferHint;

  /// No description provided for @investSave.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get investSave;

  /// No description provided for @investNoQuotes.
  ///
  /// In zh, this message translates to:
  /// **'参考价缺失，净值不完整'**
  String get investNoQuotes;

  /// No description provided for @investEventType.
  ///
  /// In zh, this message translates to:
  /// **'操作类型'**
  String get investEventType;

  /// No description provided for @investReferenceConsent.
  ///
  /// In zh, this message translates to:
  /// **'新证券以本次确认的参考价估值，后续可手动修改。'**
  String get investReferenceConsent;

  /// No description provided for @investCurrentCash.
  ///
  /// In zh, this message translates to:
  /// **'当前账面现金'**
  String get investCurrentCash;

  /// No description provided for @investNoOptions.
  ///
  /// In zh, this message translates to:
  /// **'支持股票与期权手工记账；公开行情仍只作来源验证。'**
  String get investNoOptions;

  /// No description provided for @investFetchedAt.
  ///
  /// In zh, this message translates to:
  /// **'抓取时间'**
  String get investFetchedAt;

  /// No description provided for @optionTitle.
  ///
  /// In zh, this message translates to:
  /// **'期权交易与结算'**
  String get optionTitle;

  /// No description provided for @optionCall.
  ///
  /// In zh, this message translates to:
  /// **'认购'**
  String get optionCall;

  /// No description provided for @optionPut.
  ///
  /// In zh, this message translates to:
  /// **'认沽'**
  String get optionPut;

  /// No description provided for @optionPhysical.
  ///
  /// In zh, this message translates to:
  /// **'实物行权 / 指派'**
  String get optionPhysical;

  /// No description provided for @optionCashSettlement.
  ///
  /// In zh, this message translates to:
  /// **'现金交割'**
  String get optionCashSettlement;

  /// No description provided for @optionUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'非标准 / 待补全'**
  String get optionUnsupported;

  /// No description provided for @optionBuyOpen.
  ///
  /// In zh, this message translates to:
  /// **'买入开仓'**
  String get optionBuyOpen;

  /// No description provided for @optionSellClose.
  ///
  /// In zh, this message translates to:
  /// **'卖出平仓'**
  String get optionSellClose;

  /// No description provided for @optionSellOpen.
  ///
  /// In zh, this message translates to:
  /// **'卖出开仓'**
  String get optionSellOpen;

  /// No description provided for @optionBuyClose.
  ///
  /// In zh, this message translates to:
  /// **'买入平仓'**
  String get optionBuyClose;

  /// No description provided for @optionExpire.
  ///
  /// In zh, this message translates to:
  /// **'确认无价值到期'**
  String get optionExpire;

  /// No description provided for @optionMargin.
  ///
  /// In zh, this message translates to:
  /// **'冻结保证金'**
  String get optionMargin;

  /// No description provided for @optionMarginAfter.
  ///
  /// In zh, this message translates to:
  /// **'确认操作后冻结总额（留空不变，填 0 释放）'**
  String get optionMarginAfter;

  /// No description provided for @optionMarginHint.
  ///
  /// In zh, this message translates to:
  /// **'冻结额仍在现金内，可用参考现金仅为现金减冻结额，不代表券商购买力；平仓不会自动释放。'**
  String get optionMarginHint;

  /// No description provided for @optionAvailableCash.
  ///
  /// In zh, this message translates to:
  /// **'可用参考现金'**
  String get optionAvailableCash;

  /// No description provided for @optionManualHint.
  ///
  /// In zh, this message translates to:
  /// **'手工记录实际期权账务。合约代码、到期日、乘数及交割资料须自行核对；不会从行情页自动创建。'**
  String get optionManualHint;

  /// No description provided for @optionSelect.
  ///
  /// In zh, this message translates to:
  /// **'选择已有合约'**
  String get optionSelect;

  /// No description provided for @optionCode.
  ///
  /// In zh, this message translates to:
  /// **'完整合约代码'**
  String get optionCode;

  /// No description provided for @optionUnderlying.
  ///
  /// In zh, this message translates to:
  /// **'标的股票代码'**
  String get optionUnderlying;

  /// No description provided for @optionUnderlyingName.
  ///
  /// In zh, this message translates to:
  /// **'标的股票名称'**
  String get optionUnderlyingName;

  /// No description provided for @optionExpiry.
  ///
  /// In zh, this message translates to:
  /// **'合约到期交易日'**
  String get optionExpiry;

  /// No description provided for @optionStrike.
  ///
  /// In zh, this message translates to:
  /// **'行权价（身份资料）'**
  String get optionStrike;

  /// No description provided for @optionMultiplier.
  ///
  /// In zh, this message translates to:
  /// **'权利金乘数（每张）'**
  String get optionMultiplier;

  /// No description provided for @optionDeliverableShares.
  ///
  /// In zh, this message translates to:
  /// **'每张实际交割股数'**
  String get optionDeliverableShares;

  /// No description provided for @optionExerciseCash.
  ///
  /// In zh, this message translates to:
  /// **'每张行权现金总额'**
  String get optionExerciseCash;

  /// No description provided for @optionSpecification.
  ///
  /// In zh, this message translates to:
  /// **'规格核对依据 / 待补事项'**
  String get optionSpecification;

  /// No description provided for @optionSpecConfirmed.
  ///
  /// In zh, this message translates to:
  /// **'已核对结算方式、交割规格及原币金额'**
  String get optionSpecConfirmed;

  /// No description provided for @optionContracts.
  ///
  /// In zh, this message translates to:
  /// **'数量（张，正整数）'**
  String get optionContracts;

  /// No description provided for @optionPremium.
  ///
  /// In zh, this message translates to:
  /// **'每单位权利金'**
  String get optionPremium;

  /// No description provided for @optionActualSettlement.
  ///
  /// In zh, this message translates to:
  /// **'实际现金交割总额'**
  String get optionActualSettlement;

  /// No description provided for @optionSettlementConfirmed.
  ///
  /// In zh, this message translates to:
  /// **'已确认实际结算 / 无价值到期结果'**
  String get optionSettlementConfirmed;

  /// No description provided for @optionUncoveredConsent.
  ///
  /// In zh, this message translates to:
  /// **'认购被指派时允许不足部分形成股票空头，并承担回补义务'**
  String get optionUncoveredConsent;

  /// No description provided for @optionUnderlyingReference.
  ///
  /// In zh, this message translates to:
  /// **'交割后股票的手填参考价'**
  String get optionUnderlyingReference;

  /// No description provided for @optionPreview.
  ///
  /// In zh, this message translates to:
  /// **'预览结算后现金与持仓'**
  String get optionPreview;

  /// No description provided for @optionAdjustmentHint.
  ///
  /// In zh, this message translates to:
  /// **'权利金乘数、交割股数和行权现金分别填写；调整合约不能用行权价乘股数猜结算额。'**
  String get optionAdjustmentHint;

  /// No description provided for @optionVerifySpec.
  ///
  /// In zh, this message translates to:
  /// **'核对合约规格'**
  String get optionVerifySpec;

  /// No description provided for @optionSpecOnlyHint.
  ///
  /// In zh, this message translates to:
  /// **'只补全规格，不生成成交或现金；已有定价身份及已结算交割参数不可改写。'**
  String get optionSpecOnlyHint;

  /// No description provided for @optionPending.
  ///
  /// In zh, this message translates to:
  /// **'待确认：到期、规格未核实或标的调整；持仓仍保留'**
  String get optionPending;

  /// No description provided for @optionValidationError.
  ///
  /// In zh, this message translates to:
  /// **'未保存或无法预览。请核对正整数张数、完整合约与乘数、结算确认、持仓/现金、参考价和后续事件；不支持的交割结构会保留待处理。'**
  String get optionValidationError;

  /// No description provided for @marketTitle.
  ///
  /// In zh, this message translates to:
  /// **'参考行情'**
  String get marketTitle;

  /// No description provided for @marketEnable.
  ///
  /// In zh, this message translates to:
  /// **'开启参考行情联网'**
  String get marketEnable;

  /// No description provided for @marketAutomatic.
  ///
  /// In zh, this message translates to:
  /// **'应用前台每 5 分钟自动刷新'**
  String get marketAutomatic;

  /// No description provided for @marketRefresh.
  ///
  /// In zh, this message translates to:
  /// **'刷新参考行情'**
  String get marketRefresh;

  /// No description provided for @marketConsent.
  ///
  /// In zh, this message translates to:
  /// **'开启后仅向已装配的来源发送证券/合约代码，服务方可见 IP；不发送数量、成本、账户、余额或备注。自动刷新在应用前台且解锁时检查当前账本持仓及已保存美股期权，退后台或锁屏暂停。'**
  String get marketConsent;

  /// No description provided for @marketGatePending.
  ///
  /// In zh, this message translates to:
  /// **'来源尚未通过自动估值门禁，继续使用手填参考价。'**
  String get marketGatePending;

  /// No description provided for @marketResearchConsent.
  ///
  /// In zh, this message translates to:
  /// **'开启后向腾讯发送股票代码，向招商发送公开基金标识和页面语言，向 Nasdaq 发送期权标的、合约代码和到期日，无需账户或密钥。服务方可见 IP；不发送持仓数量、成本、账本账户、余额或备注。自动刷新仅在应用前台且已解锁时检查当前账本持仓及已保存美股期权。'**
  String get marketResearchConsent;

  /// No description provided for @marketResearchNote.
  ///
  /// In zh, this message translates to:
  /// **'可获取已支持股票参考价、招商美元货币市场基金 B 类日净值及 Nasdaq 美股期权参考价；每只证券单独选择是否用于估值。期权报价时间未知时会明确标注，抓取时刻不代表成交时刻；不能保证所有合约都有价格。期权查询失败或无价时使用原手填后备价，参考收益不生成收入流水。'**
  String get marketResearchNote;

  /// No description provided for @marketSourceResearch.
  ///
  /// In zh, this message translates to:
  /// **'公开参考来源'**
  String get marketSourceResearch;

  /// No description provided for @marketSourceConnected.
  ///
  /// In zh, this message translates to:
  /// **'已接入'**
  String get marketSourceConnected;

  /// No description provided for @marketSecurityUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'当前来源尚不支持此证券，继续使用手填参考价。'**
  String get marketSecurityUnsupported;

  /// No description provided for @marketQuoteOlderThanOneDay.
  ///
  /// In zh, this message translates to:
  /// **'报价距今已超过24小时，可能来自休市前。采用行情估值时仍使用此报价，请核对报价时间。'**
  String get marketQuoteOlderThanOneDay;

  /// No description provided for @marketOptionUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'请核对完整美股合约代码与合约资料，无需配置密钥。暂不支持的合约继续手填；TEST 示例不会联网查询。'**
  String get marketOptionUnsupported;

  /// No description provided for @marketSourceReview.
  ///
  /// In zh, this message translates to:
  /// **'来源使用条件与字段核对'**
  String get marketSourceReview;

  /// No description provided for @marketUseForValuation.
  ///
  /// In zh, this message translates to:
  /// **'使用合格行情估值（关闭为持续手填）'**
  String get marketUseForValuation;

  /// No description provided for @marketSaveFailed.
  ///
  /// In zh, this message translates to:
  /// **'行情设置未保存或来源不可用，请保留手填参考价。'**
  String get marketSaveFailed;

  /// No description provided for @marketManualFallback.
  ///
  /// In zh, this message translates to:
  /// **'手填后备参考价'**
  String get marketManualFallback;

  /// No description provided for @marketNoQuote.
  ///
  /// In zh, this message translates to:
  /// **'暂无合格报价，使用手填后备价。'**
  String get marketNoQuote;

  /// No description provided for @marketReady.
  ///
  /// In zh, this message translates to:
  /// **'本次合格报价已缓存'**
  String get marketReady;

  /// No description provided for @marketUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'此来源/品种暂不可用，保留原参考价'**
  String get marketUnavailable;

  /// No description provided for @marketFailed.
  ///
  /// In zh, this message translates to:
  /// **'部分行情获取失败或无有效价格；期权使用手填后备价，其他来源保留有效缓存。'**
  String get marketFailed;

  /// No description provided for @marketCooldown.
  ///
  /// In zh, this message translates to:
  /// **'尚未到此账户的自动刷新时间，可手动刷新'**
  String get marketCooldown;

  /// No description provided for @marketNotCached.
  ///
  /// In zh, this message translates to:
  /// **'本次报价未缓存，当前结果仅在内存可用'**
  String get marketNotCached;

  /// No description provided for @marketIdle.
  ///
  /// In zh, this message translates to:
  /// **'尚未刷新；联网默认关闭'**
  String get marketIdle;

  /// No description provided for @marketAttempt.
  ///
  /// In zh, this message translates to:
  /// **'最近尝试'**
  String get marketAttempt;

  /// No description provided for @marketNextRefresh.
  ///
  /// In zh, this message translates to:
  /// **'最早下次自动刷新'**
  String get marketNextRefresh;

  /// No description provided for @marketQuoteTime.
  ///
  /// In zh, this message translates to:
  /// **'来源报价时间'**
  String get marketQuoteTime;

  /// No description provided for @marketQuoteTimeUnknown.
  ///
  /// In zh, this message translates to:
  /// **'报价时间未知'**
  String get marketQuoteTimeUnknown;

  /// No description provided for @marketNavDate.
  ///
  /// In zh, this message translates to:
  /// **'净值日期'**
  String get marketNavDate;

  /// No description provided for @marketStateUnknown.
  ///
  /// In zh, this message translates to:
  /// **'交易状态或延迟未确认；缓存不代表实时'**
  String get marketStateUnknown;

  /// No description provided for @marketEffectiveHint.
  ///
  /// In zh, this message translates to:
  /// **'参考净值使用行情缓存及手填后备价；报价不改变真实成交、持仓数量或现金。'**
  String get marketEffectiveHint;

  /// No description provided for @marketEffectivePrice.
  ///
  /// In zh, this message translates to:
  /// **'行情参考价'**
  String get marketEffectivePrice;

  /// No description provided for @marketSetManual.
  ///
  /// In zh, this message translates to:
  /// **'改为手填参考价'**
  String get marketSetManual;

  /// No description provided for @investHistory.
  ///
  /// In zh, this message translates to:
  /// **'历史估值'**
  String get investHistory;

  /// No description provided for @investHistoryCapture.
  ///
  /// In zh, this message translates to:
  /// **'保存当前估值依据'**
  String get investHistoryCapture;

  /// No description provided for @investHistorySaved.
  ///
  /// In zh, this message translates to:
  /// **'已保存当前估值依据'**
  String get investHistorySaved;

  /// No description provided for @investHistoryHint.
  ///
  /// In zh, this message translates to:
  /// **'主动保存的估值依据保留当时价格与汇率，独立于基金自动参考历史。缺失日期不补值；补录或修改此前账务后，受影响的观察点需重新核对。'**
  String get investHistoryHint;

  /// No description provided for @investHistoryEmpty.
  ///
  /// In zh, this message translates to:
  /// **'尚无主动保存的估值依据。保存当前观察点后可在这里查看。'**
  String get investHistoryEmpty;

  /// No description provided for @investHistoryGap.
  ///
  /// In zh, this message translates to:
  /// **'部分历史日期缺少有效价格、汇率或估值依据，无法绘制完整趋势。请在投资账户的历史估值中查看已保存的观察点。'**
  String get investHistoryGap;

  /// No description provided for @investHistoryInvalid.
  ///
  /// In zh, this message translates to:
  /// **'账务已修订或价格依据不完整，此观察点不可用于历史汇总。'**
  String get investHistoryInvalid;

  /// No description provided for @investHistoryBase.
  ///
  /// In zh, this message translates to:
  /// **'保存时本位币净值'**
  String get investHistoryBase;

  /// No description provided for @investHistoryRate.
  ///
  /// In zh, this message translates to:
  /// **'保存时参考汇率'**
  String get investHistoryRate;

  /// No description provided for @investLongValue.
  ///
  /// In zh, this message translates to:
  /// **'多头持仓价值'**
  String get investLongValue;

  /// No description provided for @investShortObligation.
  ///
  /// In zh, this message translates to:
  /// **'空头持仓义务'**
  String get investShortObligation;

  /// No description provided for @marketOpen.
  ///
  /// In zh, this message translates to:
  /// **'来源标记：交易中'**
  String get marketOpen;

  /// No description provided for @marketClosed.
  ///
  /// In zh, this message translates to:
  /// **'来源标记：休市'**
  String get marketClosed;

  /// No description provided for @marketHalted.
  ///
  /// In zh, this message translates to:
  /// **'来源标记：暂停交易'**
  String get marketHalted;

  /// No description provided for @marketDelayKnown.
  ///
  /// In zh, this message translates to:
  /// **'来源声明延迟：{minutes} 分钟'**
  String marketDelayKnown(int minutes);

  /// No description provided for @investHistorySingleObservation.
  ///
  /// In zh, this message translates to:
  /// **'已保存 1 个观察点；至少保存 2 个有效观察点后显示趋势。'**
  String get investHistorySingleObservation;

  /// No description provided for @investSecurityDetails.
  ///
  /// In zh, this message translates to:
  /// **'证券资料'**
  String get investSecurityDetails;

  /// No description provided for @investTradeDetails.
  ///
  /// In zh, this message translates to:
  /// **'交易资料'**
  String get investTradeDetails;

  /// No description provided for @investContractTerms.
  ///
  /// In zh, this message translates to:
  /// **'合约条款'**
  String get investContractTerms;

  /// No description provided for @investValuationBasis.
  ///
  /// In zh, this message translates to:
  /// **'估值依据'**
  String get investValuationBasis;

  /// No description provided for @marketAwaitingReview.
  ///
  /// In zh, this message translates to:
  /// **'待核对'**
  String get marketAwaitingReview;

  /// No description provided for @optionRightType.
  ///
  /// In zh, this message translates to:
  /// **'期权类型'**
  String get optionRightType;

  /// No description provided for @investCashShare.
  ///
  /// In zh, this message translates to:
  /// **'现金占比'**
  String get investCashShare;

  /// No description provided for @investHoldingsShare.
  ///
  /// In zh, this message translates to:
  /// **'持仓占比'**
  String get investHoldingsShare;

  /// No description provided for @investShortShare.
  ///
  /// In zh, this message translates to:
  /// **'空头义务占比'**
  String get investShortShare;

  /// No description provided for @investAllocationHint.
  ///
  /// In zh, this message translates to:
  /// **'占比按本账户总资产计算。'**
  String get investAllocationHint;

  /// No description provided for @investAllocationLiabilityHint.
  ///
  /// In zh, this message translates to:
  /// **'占比以正现金、多头持仓和申购在途资产之和计算；空头义务和融资计入负债。'**
  String get investAllocationLiabilityHint;

  /// No description provided for @fundOperations.
  ///
  /// In zh, this message translates to:
  /// **'基金操作'**
  String get fundOperations;

  /// No description provided for @fundBuyByAmount.
  ///
  /// In zh, this message translates to:
  /// **'按金额买入'**
  String get fundBuyByAmount;

  /// No description provided for @fundRecordHolding.
  ///
  /// In zh, this message translates to:
  /// **'录入已有持仓'**
  String get fundRecordHolding;

  /// No description provided for @fundAcquireEvent.
  ///
  /// In zh, this message translates to:
  /// **'申购确认'**
  String get fundAcquireEvent;

  /// No description provided for @fundHoldingBaselineEvent.
  ///
  /// In zh, this message translates to:
  /// **'持仓基准'**
  String get fundHoldingBaselineEvent;

  /// No description provided for @fundChoose.
  ///
  /// In zh, this message translates to:
  /// **'选择基金'**
  String get fundChoose;

  /// No description provided for @fundCmsUsdName.
  ///
  /// In zh, this message translates to:
  /// **'招商美元货币市场基金 B 类'**
  String get fundCmsUsdName;

  /// No description provided for @fundNoEligible.
  ///
  /// In zh, this message translates to:
  /// **'当前账户还没有可选基金，可手动新增同币种的香港或内地基金。'**
  String get fundNoEligible;

  /// No description provided for @fundAddManually.
  ///
  /// In zh, this message translates to:
  /// **'手动新增基金'**
  String get fundAddManually;

  /// No description provided for @fundEditIdentity.
  ///
  /// In zh, this message translates to:
  /// **'编辑基金资料'**
  String get fundEditIdentity;

  /// No description provided for @fundCode.
  ///
  /// In zh, this message translates to:
  /// **'基金代码 / ISIN'**
  String get fundCode;

  /// No description provided for @fundName.
  ///
  /// In zh, this message translates to:
  /// **'基金名称（含份额类别）'**
  String get fundName;

  /// No description provided for @fundIdentityDraftHint.
  ///
  /// In zh, this message translates to:
  /// **'填写基金代码、名称及市场，币种与当前账户一致。这里先保留为草稿，回到申购或已有持仓页面保存后才录入。'**
  String get fundIdentityDraftHint;

  /// No description provided for @fundIdentityInvalid.
  ///
  /// In zh, this message translates to:
  /// **'请填写有效的基金代码和名称。代码限 64 位字母、数字、点、下划线或短横线，名称不超过 160 字。'**
  String get fundIdentityInvalid;

  /// No description provided for @fundSearchOnline.
  ///
  /// In zh, this message translates to:
  /// **'按 ISIN 联网查基金'**
  String get fundSearchOnline;

  /// No description provided for @fundSearchConsent.
  ///
  /// In zh, this message translates to:
  /// **'点击后按 ISIN 查询老虎社区的公开基金资料，必要时补查已有官方资料。服务方可见 ISIN 及 IP，不发送账户、持仓或金额。查询不限定基金公司；第三方资料请与券商记录核对，确认名称、份额类别、币种和来源后再填入。'**
  String get fundSearchConsent;

  /// No description provided for @fundSearchNoResults.
  ///
  /// In zh, this message translates to:
  /// **'未查到这个 ISIN 的基金资料，可继续手动填写。公开资料服务可能尚未收录。'**
  String get fundSearchNoResults;

  /// No description provided for @fundSearchChooseResult.
  ///
  /// In zh, this message translates to:
  /// **'已找到公开基金资料。请核对下方各项信息，确认后才会填入草稿。'**
  String get fundSearchChooseResult;

  /// No description provided for @fundSearchFailed.
  ///
  /// In zh, this message translates to:
  /// **'基金资料查询失败，请稍后重试或继续手动填写。'**
  String get fundSearchFailed;

  /// No description provided for @fundSearchInvalidIsin.
  ///
  /// In zh, this message translates to:
  /// **'请输入有效的 12 位 ISIN，包含正确的末位校验数字。'**
  String get fundSearchInvalidIsin;

  /// No description provided for @fundSearchResultTitle.
  ///
  /// In zh, this message translates to:
  /// **'核对查询结果'**
  String get fundSearchResultTitle;

  /// No description provided for @fundSearchShareClass.
  ///
  /// In zh, this message translates to:
  /// **'份额类别'**
  String get fundSearchShareClass;

  /// No description provided for @fundSearchNotProvided.
  ///
  /// In zh, this message translates to:
  /// **'来源未提供'**
  String get fundSearchNotProvided;

  /// No description provided for @fundSearchCopySource.
  ///
  /// In zh, this message translates to:
  /// **'复制来源链接'**
  String get fundSearchCopySource;

  /// No description provided for @fundSearchCopyFailed.
  ///
  /// In zh, this message translates to:
  /// **'链接复制失败，可长按来源网址复制。'**
  String get fundSearchCopyFailed;

  /// No description provided for @fundSearchConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确认并填入'**
  String get fundSearchConfirm;

  /// No description provided for @fundSearchConfirmed.
  ///
  /// In zh, this message translates to:
  /// **'已按确认结果填入草稿，保存后返回申购或已有持仓页面。'**
  String get fundSearchConfirmed;

  /// No description provided for @fundSearchIncomplete.
  ///
  /// In zh, this message translates to:
  /// **'来源资料不完整或无法用于当前表单，暂不能直接填入。请查看来源核对后手动填写。'**
  String get fundSearchIncomplete;

  /// No description provided for @fundSearchMarketHint.
  ///
  /// In zh, this message translates to:
  /// **'当前选择的市场为“{market}”，请按券商资料核对。查询不会根据 ISIN 前缀替你选择市场。'**
  String fundSearchMarketHint(String market);

  /// No description provided for @fundSearchCurrencyMismatch.
  ///
  /// In zh, this message translates to:
  /// **'这类份额使用 {fundCurrency}，当前账户使用 {accountCurrency}，不能填入此账户。请切换到对应币种账户。'**
  String fundSearchCurrencyMismatch(
    String fundCurrency,
    String accountCurrency,
  );

  /// No description provided for @fundIdentityDraftTitle.
  ///
  /// In zh, this message translates to:
  /// **'基金资料草稿'**
  String get fundIdentityDraftTitle;

  /// No description provided for @fundManualNavHint.
  ///
  /// In zh, this message translates to:
  /// **'资料查询不提供成交净值或自动收益。净值、实际份额与收益起算请按券商记录填写；万份收益和七日年化不能当作单位净值。'**
  String get fundManualNavHint;

  /// No description provided for @fundCashAmount.
  ///
  /// In zh, this message translates to:
  /// **'总扣款金额（含费用）'**
  String get fundCashAmount;

  /// No description provided for @fundRequestFee.
  ///
  /// In zh, this message translates to:
  /// **'总扣款中包含的费用'**
  String get fundRequestFee;

  /// No description provided for @fundEstimatedNav.
  ///
  /// In zh, this message translates to:
  /// **'估算净值（可留空，不用于确认成交）'**
  String get fundEstimatedNav;

  /// No description provided for @fundConfirmedNav.
  ///
  /// In zh, this message translates to:
  /// **'券商确认净值'**
  String get fundConfirmedNav;

  /// No description provided for @fundHoldingNav.
  ///
  /// In zh, this message translates to:
  /// **'持仓基准净值'**
  String get fundHoldingNav;

  /// No description provided for @fundConfirmedQuantityOptional.
  ///
  /// In zh, this message translates to:
  /// **'券商确认份额（可填写以核对参考份额）'**
  String get fundConfirmedQuantityOptional;

  /// No description provided for @fundEstimatedQuantity.
  ///
  /// In zh, this message translates to:
  /// **'自动计算的参考份额'**
  String get fundEstimatedQuantity;

  /// No description provided for @fundUsedQuantity.
  ///
  /// In zh, this message translates to:
  /// **'本次采用份额'**
  String get fundUsedQuantity;

  /// No description provided for @fundRequestedAt.
  ///
  /// In zh, this message translates to:
  /// **'申请时间'**
  String get fundRequestedAt;

  /// No description provided for @fundPaidAt.
  ///
  /// In zh, this message translates to:
  /// **'实际扣款时间'**
  String get fundPaidAt;

  /// No description provided for @fundAlreadyPaid.
  ///
  /// In zh, this message translates to:
  /// **'已经实际扣款'**
  String get fundAlreadyPaid;

  /// No description provided for @fundExpectedConfirmationDate.
  ///
  /// In zh, this message translates to:
  /// **'预计确认日（仅作提醒）'**
  String get fundExpectedConfirmationDate;

  /// No description provided for @fundHasExpectedConfirmationDate.
  ///
  /// In zh, this message translates to:
  /// **'填写预计确认日'**
  String get fundHasExpectedConfirmationDate;

  /// No description provided for @fundConfirmedAt.
  ///
  /// In zh, this message translates to:
  /// **'实际确认时间'**
  String get fundConfirmedAt;

  /// No description provided for @fundNavDate.
  ///
  /// In zh, this message translates to:
  /// **'确认净值对应日（香港日期）'**
  String get fundNavDate;

  /// No description provided for @fundEarningStartDate.
  ///
  /// In zh, this message translates to:
  /// **'收益起算日（香港日期）'**
  String get fundEarningStartDate;

  /// No description provided for @fundAccrualRule.
  ///
  /// In zh, this message translates to:
  /// **'收益归属规则'**
  String get fundAccrualRule;

  /// No description provided for @fundAccrualDealNavDate.
  ///
  /// In zh, this message translates to:
  /// **'按实际成交净值日'**
  String get fundAccrualDealNavDate;

  /// No description provided for @fundAccrualExplicitStartDate.
  ///
  /// In zh, this message translates to:
  /// **'按独立起算日（原口径）'**
  String get fundAccrualExplicitStartDate;

  /// No description provided for @fundDealNavBasisDate.
  ///
  /// In zh, this message translates to:
  /// **'成交净值基准日（香港日期）'**
  String get fundDealNavBasisDate;

  /// No description provided for @fundDealNavDateHint.
  ///
  /// In zh, this message translates to:
  /// **'招商美元货币市场基金 B 类以实际成交净值日形成持仓基准，之后的净值变化归入对应公布区间；确认通知晚到不会推迟收益归属。成交日仅形成基准，费用与成交差额另行列示。香港日日末仅用于日级记录，不代表实际成交时刻。请填写实际成交净值及日期，不用最新净值替代。'**
  String get fundDealNavDateHint;

  /// No description provided for @fundLegacyAccrualHint.
  ///
  /// In zh, this message translates to:
  /// **'此记录沿用独立起算日。核对实际成交净值、份额及日期后，可切换为成交净值日口径并重新勾选核对；未保存前不会改动旧记录。'**
  String get fundLegacyAccrualHint;

  /// No description provided for @fundConfirmationCheck.
  ///
  /// In zh, this message translates to:
  /// **'已核对券商份额、净值、金额差额及各日期'**
  String get fundConfirmationCheck;

  /// No description provided for @fundSubmissionHint.
  ///
  /// In zh, this message translates to:
  /// **'申请不等于成交。按实际扣款时间扣现金，并列为待确认申购款；网上净值仅供估算，不会自动确认个人申购。'**
  String get fundSubmissionHint;

  /// No description provided for @fundConfirmationHint.
  ///
  /// In zh, this message translates to:
  /// **'请填写券商确认结果。确认日、净值日和收益起算日分别保存；收益起算前仍列为待生效资产，不提前生成收益。'**
  String get fundConfirmationHint;

  /// No description provided for @fundOpeningHint.
  ///
  /// In zh, this message translates to:
  /// **'填写核对时刻的实际份额、总成本和对应净值，系统自动计算未实现盈亏。基准替换该基金此时的份额和成本，不再扣现金或生成收入；之后的交易继续重算。'**
  String get fundOpeningHint;

  /// No description provided for @fundNetAmount.
  ///
  /// In zh, this message translates to:
  /// **'净申购金额'**
  String get fundNetAmount;

  /// No description provided for @fundTargetMarketValue.
  ///
  /// In zh, this message translates to:
  /// **'成本加录入浮盈的市值'**
  String get fundTargetMarketValue;

  /// No description provided for @fundQuantityValue.
  ///
  /// In zh, this message translates to:
  /// **'采用份额按净值估值'**
  String get fundQuantityValue;

  /// No description provided for @fundAmountDifference.
  ///
  /// In zh, this message translates to:
  /// **'目标金额减份额估值的差额'**
  String get fundAmountDifference;

  /// No description provided for @fundQuantityInferredHint.
  ///
  /// In zh, this message translates to:
  /// **'由申购金额反推的份额是参考值，请核对券商确认份额；差额不会改写实际扣款或成本。'**
  String get fundQuantityInferredHint;

  /// No description provided for @fundMismatchHint.
  ///
  /// In zh, this message translates to:
  /// **'确认份额与输入金额存在差额，请先核对。保存后仍保留实际金额，浮盈不会被记为收入。'**
  String get fundMismatchHint;

  /// No description provided for @fundNoPreview.
  ///
  /// In zh, this message translates to:
  /// **'填写有效金额和对应净值后显示参考份额。尚未确认的申请可以不填净值。'**
  String get fundNoPreview;

  /// No description provided for @fundPendingTitle.
  ///
  /// In zh, this message translates to:
  /// **'基金申购与在途资金'**
  String get fundPendingTitle;

  /// No description provided for @fundStatusUnpaid.
  ///
  /// In zh, this message translates to:
  /// **'待扣款'**
  String get fundStatusUnpaid;

  /// No description provided for @fundStatusPending.
  ///
  /// In zh, this message translates to:
  /// **'已扣款，待确认'**
  String get fundStatusPending;

  /// No description provided for @fundStatusScheduled.
  ///
  /// In zh, this message translates to:
  /// **'已确认，待生效'**
  String get fundStatusScheduled;

  /// No description provided for @fundStatusEffective.
  ///
  /// In zh, this message translates to:
  /// **'已确认并生效'**
  String get fundStatusEffective;

  /// No description provided for @fundStatusRefundPending.
  ///
  /// In zh, this message translates to:
  /// **'已取消，待退款'**
  String get fundStatusRefundPending;

  /// No description provided for @fundStatusRefunded.
  ///
  /// In zh, this message translates to:
  /// **'已退款'**
  String get fundStatusRefunded;

  /// No description provided for @fundStatusCancelled.
  ///
  /// In zh, this message translates to:
  /// **'已取消，未扣款'**
  String get fundStatusCancelled;

  /// No description provided for @fundRecordPayment.
  ///
  /// In zh, this message translates to:
  /// **'补录扣款或修改申请'**
  String get fundRecordPayment;

  /// No description provided for @fundConfirmSubscription.
  ///
  /// In zh, this message translates to:
  /// **'录入确认结果'**
  String get fundConfirmSubscription;

  /// No description provided for @fundEditConfirmation.
  ///
  /// In zh, this message translates to:
  /// **'核对确认结果'**
  String get fundEditConfirmation;

  /// No description provided for @fundCancelSubscription.
  ///
  /// In zh, this message translates to:
  /// **'取消申购或录入退款'**
  String get fundCancelSubscription;

  /// No description provided for @fundRefundReceived.
  ///
  /// In zh, this message translates to:
  /// **'退款已经实际到账'**
  String get fundRefundReceived;

  /// No description provided for @fundCancelledAt.
  ///
  /// In zh, this message translates to:
  /// **'实际取消时间'**
  String get fundCancelledAt;

  /// No description provided for @fundRefundedAt.
  ///
  /// In zh, this message translates to:
  /// **'实际退款到账时间'**
  String get fundRefundedAt;

  /// No description provided for @fundRefundAmount.
  ///
  /// In zh, this message translates to:
  /// **'实际退款金额'**
  String get fundRefundAmount;

  /// No description provided for @fundSaveCancellation.
  ///
  /// In zh, this message translates to:
  /// **'保存取消／退款结果'**
  String get fundSaveCancellation;

  /// No description provided for @fundCancelHint.
  ///
  /// In zh, this message translates to:
  /// **'已扣款但退款未到账时仍保留待退款资产，不能把未退金额当损失。已确认申购不能在这里取消，请按实际情况记录卖出。'**
  String get fundCancelHint;

  /// No description provided for @fundDeleteRequest.
  ///
  /// In zh, this message translates to:
  /// **'删除未扣款申请'**
  String get fundDeleteRequest;

  /// No description provided for @fundDeleteRequestHint.
  ///
  /// In zh, this message translates to:
  /// **'仅删除尚未扣款、尚未确认的申请。已经发生的扣款和确认不能通过删除申请抹除。'**
  String get fundDeleteRequestHint;

  /// No description provided for @fundHoldingCost.
  ///
  /// In zh, this message translates to:
  /// **'已有持仓总成本'**
  String get fundHoldingCost;

  /// No description provided for @fundHoldingQuantity.
  ///
  /// In zh, this message translates to:
  /// **'实际持有份额（必填）'**
  String get fundHoldingQuantity;

  /// No description provided for @fundHoldingMarketValue.
  ///
  /// In zh, this message translates to:
  /// **'按填写净值估算的市值'**
  String get fundHoldingMarketValue;

  /// No description provided for @fundCalculatedUnrealized.
  ///
  /// In zh, this message translates to:
  /// **'自动计算的未实现盈亏'**
  String get fundCalculatedUnrealized;

  /// No description provided for @fundHoldingCalculationHint.
  ///
  /// In zh, this message translates to:
  /// **'基准盈亏 = 实际份额 × 对应净值 − 总成本，不另记收入。已有的当前参考价继续保留，可在参考行情中更新。'**
  String get fundHoldingCalculationHint;

  /// No description provided for @fundHoldingNoPreview.
  ///
  /// In zh, this message translates to:
  /// **'填写总成本、实际份额和对应净值后，自动显示市值与未实现盈亏。'**
  String get fundHoldingNoPreview;

  /// No description provided for @fundHoldingCheck.
  ///
  /// In zh, this message translates to:
  /// **'已核对实际份额、总成本、净值及各日期'**
  String get fundHoldingCheck;

  /// No description provided for @fundLegacyInferredQuantityHint.
  ///
  /// In zh, this message translates to:
  /// **'这些旧份额曾由金额反推。请与券商持仓核对；份额数值未改时会保留原推算标记。'**
  String get fundLegacyInferredQuantityHint;

  /// No description provided for @fundReportedUnrealized.
  ///
  /// In zh, this message translates to:
  /// **'同一时点未实现盈亏（可为负）'**
  String get fundReportedUnrealized;

  /// No description provided for @fundBaselineDate.
  ///
  /// In zh, this message translates to:
  /// **'持仓核对时刻'**
  String get fundBaselineDate;

  /// No description provided for @fundReadCachedNav.
  ///
  /// In zh, this message translates to:
  /// **'使用已缓存的净值作参考'**
  String get fundReadCachedNav;

  /// No description provided for @fundPendingValue.
  ///
  /// In zh, this message translates to:
  /// **'待确认／待生效申购款'**
  String get fundPendingValue;

  /// No description provided for @fundSaveRequest.
  ///
  /// In zh, this message translates to:
  /// **'保存申购申请'**
  String get fundSaveRequest;

  /// No description provided for @fundScheduleHint.
  ///
  /// In zh, this message translates to:
  /// **'预计确认日不会自动确认成交。实际扣款、确认和退款按已经发生的时间填写；收益按记录采用的归属规则计算，不能把收益晚显示误当成晚起算。'**
  String get fundScheduleHint;

  /// No description provided for @fundSaveValidation.
  ///
  /// In zh, this message translates to:
  /// **'请核对金额、日期、净值、份额及确认状态；保存尚未完成。'**
  String get fundSaveValidation;

  /// No description provided for @fundPaidAmountLocked.
  ///
  /// In zh, this message translates to:
  /// **'已发生的总扣款金额保持只读。费用是其中的分配，可按券商确认结果补正，不会再次扣款。'**
  String get fundPaidAmountLocked;

  /// No description provided for @fundTotalCost.
  ///
  /// In zh, this message translates to:
  /// **'持仓总成本（含费用）'**
  String get fundTotalCost;

  /// No description provided for @fundCashNotDeducted.
  ///
  /// In zh, this message translates to:
  /// **'已有持仓基准不会再次扣除账户现金。'**
  String get fundCashNotDeducted;

  /// No description provided for @fundReferenceHistoryTitle.
  ///
  /// In zh, this message translates to:
  /// **'基金参考历史'**
  String get fundReferenceHistoryTitle;

  /// No description provided for @fundReferenceDailyProfit.
  ///
  /// In zh, this message translates to:
  /// **'净值区间参考盈亏'**
  String get fundReferenceDailyProfit;

  /// No description provided for @fundReferenceProfitIntervalLabel.
  ///
  /// In zh, this message translates to:
  /// **'收益所属区间'**
  String get fundReferenceProfitIntervalLabel;

  /// No description provided for @fundReferenceProfitInterval.
  ///
  /// In zh, this message translates to:
  /// **'{start} 至 {end}'**
  String fundReferenceProfitInterval(String start, String end);

  /// No description provided for @fundReferenceSubscriptionAdjustment.
  ///
  /// In zh, this message translates to:
  /// **'其中：申购费用与结算差额'**
  String get fundReferenceSubscriptionAdjustment;

  /// No description provided for @fundReferenceCumulativeProfit.
  ///
  /// In zh, this message translates to:
  /// **'累计参考盈亏'**
  String get fundReferenceCumulativeProfit;

  /// No description provided for @fundReferenceMarketValue.
  ///
  /// In zh, this message translates to:
  /// **'基金参考市值'**
  String get fundReferenceMarketValue;

  /// No description provided for @fundReferenceAccountNetValue.
  ///
  /// In zh, this message translates to:
  /// **'账户参考净资产'**
  String get fundReferenceAccountNetValue;

  /// No description provided for @fundReferenceAccountAssets.
  ///
  /// In zh, this message translates to:
  /// **'账户参考资产'**
  String get fundReferenceAccountAssets;

  /// No description provided for @fundReferenceAccountLiabilities.
  ///
  /// In zh, this message translates to:
  /// **'账户参考负债'**
  String get fundReferenceAccountLiabilities;

  /// No description provided for @fundReferenceCash.
  ///
  /// In zh, this message translates to:
  /// **'历史现金'**
  String get fundReferenceCash;

  /// No description provided for @fundReferenceNav.
  ///
  /// In zh, this message translates to:
  /// **'单位净值'**
  String get fundReferenceNav;

  /// No description provided for @fundReferenceDetails.
  ///
  /// In zh, this message translates to:
  /// **'净值日明细'**
  String get fundReferenceDetails;

  /// No description provided for @fundReferenceHistoryEmpty.
  ///
  /// In zh, this message translates to:
  /// **'尚无可用的基金净值历史。请在参考行情中开启联网、刷新并采用此基金的合格行情。'**
  String get fundReferenceHistoryEmpty;

  /// No description provided for @fundReferenceHistoryHint.
  ///
  /// In zh, this message translates to:
  /// **'按官网净值日、实际持仓和申购在途款计算原币参考收益；本金进出不算收益。跨周末等区间不拆成每日到账收益，修改账务后重算，不生成收入流水。'**
  String get fundReferenceHistoryHint;

  /// No description provided for @fundReferenceMissingPrices.
  ///
  /// In zh, this message translates to:
  /// **'部分日期缺少其他证券的同日有效价格，完整账户资产显示未知，不用当前价格补齐；基金自身市值和参考收益仍可查看。'**
  String get fundReferenceMissingPrices;

  /// No description provided for @fundReferenceMissingSecurities.
  ///
  /// In zh, this message translates to:
  /// **'缺少历史价格：{securities}'**
  String fundReferenceMissingSecurities(String securities);

  /// No description provided for @fundReferenceUnknownProfitHint.
  ///
  /// In zh, this message translates to:
  /// **'首个净值日、持仓转移或跨持仓核对基准的区间收益未知；成本不完整时累计盈亏也未知。已有持仓累计盈亏从最新基准继续计算，参考收益不表示已到账。'**
  String get fundReferenceUnknownProfitHint;

  /// No description provided for @fundReferenceSinglePoint.
  ///
  /// In zh, this message translates to:
  /// **'只有一个净值观察点，暂不绘制趋势。'**
  String get fundReferenceSinglePoint;

  /// No description provided for @fundReferenceShowAll.
  ///
  /// In zh, this message translates to:
  /// **'查看全部 {count} 个净值日'**
  String fundReferenceShowAll(int count);

  /// No description provided for @fundReferenceShowRecent.
  ///
  /// In zh, this message translates to:
  /// **'仅看最近 20 个净值日'**
  String get fundReferenceShowRecent;

  /// No description provided for @fundReferenceHistoryLimited.
  ///
  /// In zh, this message translates to:
  /// **'仅展示最近 {limit} 个净值日。'**
  String fundReferenceHistoryLimited(int limit);

  /// 资产占比，显示一位小数；空头义务占比可超过 100%。
  ///
  /// In zh, this message translates to:
  /// **'{value}'**
  String investAllocationPercent(double value);

  /// No description provided for @ledgerBookType.
  ///
  /// In zh, this message translates to:
  /// **'账本类型'**
  String get ledgerBookType;

  /// No description provided for @ledgerBookTypeNormal.
  ///
  /// In zh, this message translates to:
  /// **'普通账本'**
  String get ledgerBookTypeNormal;

  /// No description provided for @ledgerBookTypeInvestment.
  ///
  /// In zh, this message translates to:
  /// **'投资账本'**
  String get ledgerBookTypeInvestment;

  /// No description provided for @ledgerBookTypeHelp.
  ///
  /// In zh, this message translates to:
  /// **'仅改变新增记录的默认入口，已有账户和交易保留。'**
  String get ledgerBookTypeHelp;

  /// No description provided for @ledgerBookCreatedSwitchFailed.
  ///
  /// In zh, this message translates to:
  /// **'账本已创建，但切换失败。请在账本列表中选择。'**
  String get ledgerBookCreatedSwitchFailed;

  /// No description provided for @accountEditInformation.
  ///
  /// In zh, this message translates to:
  /// **'编辑资料'**
  String get accountEditInformation;

  /// No description provided for @accountFundingEntries.
  ///
  /// In zh, this message translates to:
  /// **'资金流水'**
  String get accountFundingEntries;

  /// No description provided for @accountPropertyYes.
  ///
  /// In zh, this message translates to:
  /// **'是'**
  String get accountPropertyYes;

  /// No description provided for @accountPropertyNo.
  ///
  /// In zh, this message translates to:
  /// **'否'**
  String get accountPropertyNo;

  /// No description provided for @entryNewRecord.
  ///
  /// In zh, this message translates to:
  /// **'新增记录'**
  String get entryNewRecord;

  /// No description provided for @entryModeGeneral.
  ///
  /// In zh, this message translates to:
  /// **'普通记账'**
  String get entryModeGeneral;

  /// No description provided for @entryModeInvestment.
  ///
  /// In zh, this message translates to:
  /// **'投资交易'**
  String get entryModeInvestment;

  /// No description provided for @entryInvestmentAccount.
  ///
  /// In zh, this message translates to:
  /// **'证券账户'**
  String get entryInvestmentAccount;

  /// No description provided for @entryInvestmentInstrument.
  ///
  /// In zh, this message translates to:
  /// **'投资业务'**
  String get entryInvestmentInstrument;

  /// No description provided for @entrySelectInvestmentAccount.
  ///
  /// In zh, this message translates to:
  /// **'选择证券账户'**
  String get entrySelectInvestmentAccount;

  /// No description provided for @entryNoSecuritiesAccount.
  ///
  /// In zh, this message translates to:
  /// **'此账本尚无可用的证券账户。'**
  String get entryNoSecuritiesAccount;

  /// No description provided for @entryCreateSecuritiesAccount.
  ///
  /// In zh, this message translates to:
  /// **'新建证券账户'**
  String get entryCreateSecuritiesAccount;

  /// No description provided for @entryInitializeSecuritiesAccount.
  ///
  /// In zh, this message translates to:
  /// **'初始化现有账户'**
  String get entryInitializeSecuritiesAccount;

  /// No description provided for @entrySavedCurrent.
  ///
  /// In zh, this message translates to:
  /// **'当前记录已保存，仍有其他草稿未保存。'**
  String get entrySavedCurrent;

  /// No description provided for @entrySavedReadOnly.
  ///
  /// In zh, this message translates to:
  /// **'此记录已保存。可切换到其他草稿继续编辑。'**
  String get entrySavedReadOnly;

  /// No description provided for @entryMultipleDraftsUnsaved.
  ///
  /// In zh, this message translates to:
  /// **'本页有多份未保存草稿。保存只提交当前记录，丢弃将退出并放弃全部未保存内容。'**
  String get entryMultipleDraftsUnsaved;

  /// No description provided for @entrySaveCurrent.
  ///
  /// In zh, this message translates to:
  /// **'保存当前'**
  String get entrySaveCurrent;

  /// No description provided for @entryDiscardAll.
  ///
  /// In zh, this message translates to:
  /// **'丢弃全部并退出'**
  String get entryDiscardAll;

  /// No description provided for @entryBookUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'目标账本或账户已变化，请返回处理后重试。'**
  String get entryBookUnavailable;

  /// No description provided for @securitiesOpeningCashHint.
  ///
  /// In zh, this message translates to:
  /// **'填写已核对的现金，零现金请填 0'**
  String get securitiesOpeningCashHint;

  /// No description provided for @securitiesOpeningCashRequired.
  ///
  /// In zh, this message translates to:
  /// **'请填写不小于 0 的期初现金'**
  String get securitiesOpeningCashRequired;

  /// No description provided for @optionLookup.
  ///
  /// In zh, this message translates to:
  /// **'查询合约与行情'**
  String get optionLookup;

  /// No description provided for @optionLookupName.
  ///
  /// In zh, this message translates to:
  /// **'{underlying} {expiry} {strike} {right}'**
  String optionLookupName(
    String underlying,
    String expiry,
    String strike,
    String right,
  );

  /// No description provided for @optionLookupUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'请使用美元账户和标准美股完整合约代码；其他市场、调整合约及 TEST 示例请手动填写。'**
  String get optionLookupUnsupported;

  /// No description provided for @optionLookupNameFallback.
  ///
  /// In zh, this message translates to:
  /// **'未查到标的名称，可保留代码生成的名称或自行修改。'**
  String get optionLookupNameFallback;

  /// No description provided for @optionLookupNetworkDisabled.
  ///
  /// In zh, this message translates to:
  /// **'合约资料已解析。开启参考行情联网后可免密钥查询期权参考价；权利金乘数请按券商资料填写。'**
  String get optionLookupNetworkDisabled;

  /// No description provided for @optionLookupUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'此合约暂无可用行情来源，请手动填写参考价。'**
  String get optionLookupUnavailable;

  /// No description provided for @optionLookupNoQuote.
  ///
  /// In zh, this message translates to:
  /// **'没有查到有效参考价，请核对合约代码或手动填写。来源可能未覆盖该标的、到期日或合约。'**
  String get optionLookupNoQuote;

  /// No description provided for @optionLookupFailed.
  ///
  /// In zh, this message translates to:
  /// **'期权参考价查询失败，请稍后重试或手动填写。原手填价格和合约资料保留。'**
  String get optionLookupFailed;

  /// No description provided for @optionLookupDelayHint.
  ///
  /// In zh, this message translates to:
  /// **'至少延迟 {minutes} 分钟；显示最近可用成交，实际成交时间可能更早。'**
  String optionLookupDelayHint(int minutes);

  /// No description provided for @optionLookupRetry.
  ///
  /// In zh, this message translates to:
  /// **'查询条件或行情设置已变化，请重新查询。'**
  String get optionLookupRetry;

  /// No description provided for @optionLookupEnable.
  ///
  /// In zh, this message translates to:
  /// **'开启行情联网并重查'**
  String get optionLookupEnable;

  /// No description provided for @optionLookupMidpoint.
  ///
  /// In zh, this message translates to:
  /// **'参考价（买卖中间价）'**
  String get optionLookupMidpoint;

  /// No description provided for @optionLookupLast.
  ///
  /// In zh, this message translates to:
  /// **'参考价（最近成交价）'**
  String get optionLookupLast;

  /// No description provided for @optionLookupOpeningHint.
  ///
  /// In zh, this message translates to:
  /// **'这是本次查询返回的参考价，不能作为历史期初价格。录入过去的持仓时，请按期初时点核对后再采用。'**
  String get optionLookupOpeningHint;

  /// No description provided for @optionLookupIdentityConflict.
  ///
  /// In zh, this message translates to:
  /// **'已填标的、到期日、类型或行权价与完整代码不一致，请核对一致后再继续。'**
  String get optionLookupIdentityConflict;

  /// No description provided for @optionLookupUsePrice.
  ///
  /// In zh, this message translates to:
  /// **'填入参考价'**
  String get optionLookupUsePrice;

  /// No description provided for @optionContractDetails.
  ///
  /// In zh, this message translates to:
  /// **'合约资料'**
  String get optionContractDetails;

  /// No description provided for @optionSettlementDetails.
  ///
  /// In zh, this message translates to:
  /// **'行权与交割'**
  String get optionSettlementDetails;

  /// No description provided for @optionMoreFields.
  ///
  /// In zh, this message translates to:
  /// **'更多信息'**
  String get optionMoreFields;

  /// No description provided for @optionContractDetailsHint.
  ///
  /// In zh, this message translates to:
  /// **'名称、标的与合约条款'**
  String get optionContractDetailsHint;

  /// No description provided for @optionSettlementDetailsHint.
  ///
  /// In zh, this message translates to:
  /// **'结算方式、交割数量与核对依据'**
  String get optionSettlementDetailsHint;

  /// No description provided for @optionMoreFieldsHint.
  ///
  /// In zh, this message translates to:
  /// **'参考价、冻结金额与备注'**
  String get optionMoreFieldsHint;

  /// No description provided for @optionOpeningMoreFieldsHint.
  ///
  /// In zh, this message translates to:
  /// **'冻结保证金'**
  String get optionOpeningMoreFieldsHint;

  /// No description provided for @optionExpand.
  ///
  /// In zh, this message translates to:
  /// **'展开'**
  String get optionExpand;

  /// No description provided for @optionCollapse.
  ///
  /// In zh, this message translates to:
  /// **'收起'**
  String get optionCollapse;

  /// No description provided for @optionMultiplierHelp.
  ///
  /// In zh, this message translates to:
  /// **'总权利金 = 张数 × 成交价 × 乘数。Nasdaq 参考行情不提供已核实的权利金乘数，请按券商合约规格手动填写。'**
  String get optionMultiplierHelp;

  /// No description provided for @optionLookupCompactHint.
  ///
  /// In zh, this message translates to:
  /// **'完整美股代码在本地补全资料。开启行情联网后可免密钥查询 Nasdaq 参考价；会发送公开标的、合约代码和到期日，服务方可见 IP。乘数与交割规格请按券商资料核对。'**
  String get optionLookupCompactHint;

  /// No description provided for @optionUseTradePrice.
  ///
  /// In zh, this message translates to:
  /// **'用成交价暂估持仓'**
  String get optionUseTradePrice;

  /// No description provided for @optionEnterReference.
  ///
  /// In zh, this message translates to:
  /// **'填写参考价，或查询后采用价格'**
  String get optionEnterReference;

  /// No description provided for @optionReferenceSummary.
  ///
  /// In zh, this message translates to:
  /// **'本次估值依据：{price}／单位'**
  String optionReferenceSummary(String price);

  /// No description provided for @optionPremiumCalculation.
  ///
  /// In zh, this message translates to:
  /// **'权利金总额（不含费用）：{quantity} 张 × {price} × {multiplier} = {total}'**
  String optionPremiumCalculation(
    String quantity,
    String price,
    String multiplier,
    String total,
  );

  /// No description provided for @optionFixFields.
  ///
  /// In zh, this message translates to:
  /// **'尚未保存，请修正标出的项目后重试。'**
  String get optionFixFields;

  /// No description provided for @optionRequiredField.
  ///
  /// In zh, this message translates to:
  /// **'请填写{field}。'**
  String optionRequiredField(String field);

  /// No description provided for @optionQuantityError.
  ///
  /// In zh, this message translates to:
  /// **'请输入正整数张数，例如 1、2。'**
  String get optionQuantityError;

  /// No description provided for @optionMultiplierError.
  ///
  /// In zh, this message translates to:
  /// **'请填写大于 0 的权利金乘数，按券商合约规格核对。'**
  String get optionMultiplierError;

  /// No description provided for @optionPositiveNumberError.
  ///
  /// In zh, this message translates to:
  /// **'请输入大于 0 的有效数字（最多八位小数）。'**
  String get optionPositiveNumberError;

  /// No description provided for @optionNonNegativeNumberError.
  ///
  /// In zh, this message translates to:
  /// **'请输入不小于 0 的有效数字（最多八位小数）。'**
  String get optionNonNegativeNumberError;

  /// No description provided for @optionSourceRequiredError.
  ///
  /// In zh, this message translates to:
  /// **'请填写核对依据，例如券商合约详情或结算单。'**
  String get optionSourceRequiredError;

  /// No description provided for @optionReferenceRequiredError.
  ///
  /// In zh, this message translates to:
  /// **'请填写参考价，或勾选“用成交价暂估持仓”。'**
  String get optionReferenceRequiredError;

  /// No description provided for @optionOpeningReferenceRequiredError.
  ///
  /// In zh, this message translates to:
  /// **'请填写该时点的参考权利金，用于估算持仓价值。'**
  String get optionOpeningReferenceRequiredError;

  /// No description provided for @optionAccountUnavailableError.
  ///
  /// In zh, this message translates to:
  /// **'当前账户已失效或账本已切换，请返回后重新进入录入。'**
  String get optionAccountUnavailableError;

  /// No description provided for @optionBeforeOpeningError.
  ///
  /// In zh, this message translates to:
  /// **'成交时间早于证券期初（{date} {time}）。请核对真实成交时间；期初已持有的合约应录入期初持仓。'**
  String optionBeforeOpeningError(String date, String time);

  /// No description provided for @optionCashInsufficientError.
  ///
  /// In zh, this message translates to:
  /// **'该交易或后续交易发生时现金不足。请核对期初现金、实际入金及其时间；当前账户未允许融资。'**
  String get optionCashInsufficientError;

  /// No description provided for @optionPositionExceededError.
  ///
  /// In zh, this message translates to:
  /// **'平仓或交割张数超过该方向的可用持仓，请核对张数和多空方向。'**
  String get optionPositionExceededError;

  /// No description provided for @optionExpiredContractError.
  ///
  /// In zh, this message translates to:
  /// **'成交时间晚于合约到期日，不能记录开平仓。请核对日期，或选择实际到期／结算操作。'**
  String get optionExpiredContractError;

  /// No description provided for @optionBeforeExpiryError.
  ///
  /// In zh, this message translates to:
  /// **'尚未到合约到期日，不能确认无价值到期。请核对操作日期。'**
  String get optionBeforeExpiryError;

  /// No description provided for @optionSpecificationRequiredError.
  ///
  /// In zh, this message translates to:
  /// **'结算前请选择实际结算方式，补齐规格并勾选“已核对”。'**
  String get optionSpecificationRequiredError;

  /// No description provided for @optionSettlementConfirmationError.
  ///
  /// In zh, this message translates to:
  /// **'请核对券商结果，并勾选“已确认实际结算／无价值到期结果”。'**
  String get optionSettlementConfirmationError;

  /// No description provided for @optionUnknownCostError.
  ///
  /// In zh, this message translates to:
  /// **'实物交割需要完整期权成本。请先在持仓中补齐未知的期初成本。'**
  String get optionUnknownCostError;

  /// No description provided for @optionUnderlyingSharesError.
  ///
  /// In zh, this message translates to:
  /// **'用于认沽行权的股票持仓不足，请核对股票数量与交割张数。'**
  String get optionUnderlyingSharesError;

  /// No description provided for @optionUncoveredError.
  ///
  /// In zh, this message translates to:
  /// **'认购指派的股票覆盖不足；请核对持仓，只有明确接受不足部分形成股票空头后才能继续。'**
  String get optionUncoveredError;

  /// No description provided for @optionIdentityLockedError.
  ///
  /// In zh, this message translates to:
  /// **'该合约已有记录，不能改写到期日、方向、标的或乘数。请核对是否选择了正确合约。'**
  String get optionIdentityLockedError;

  /// No description provided for @optionAdjustedContractError.
  ///
  /// In zh, this message translates to:
  /// **'标的发生调整，当前合约规格待核对。请先核实调整后的合约资料。'**
  String get optionAdjustedContractError;

  /// No description provided for @optionFeesExceedError.
  ///
  /// In zh, this message translates to:
  /// **'费用超过本次卖出开仓收到的权利金，请核对费用、成交价与乘数。'**
  String get optionFeesExceedError;

  /// No description provided for @optionSubsequentEventError.
  ///
  /// In zh, this message translates to:
  /// **'本次修改会使后续交易或交割不成立。请先核对后续记录的时间、数量和成本。'**
  String get optionSubsequentEventError;

  /// No description provided for @optionOtherValidationError.
  ///
  /// In zh, this message translates to:
  /// **'当前组合无法通过校验。请核对合约资料、金额范围及既有交易；草稿已保留，尚未保存。'**
  String get optionOtherValidationError;

  /// No description provided for @optionPreviewStaleError.
  ///
  /// In zh, this message translates to:
  /// **'账户数据已变化，请重新预览现金与持仓后保存。'**
  String get optionPreviewStaleError;

  /// No description provided for @optionSaveFailedError.
  ///
  /// In zh, this message translates to:
  /// **'保存未成功，草稿已保留。请重新预览后重试；若仍失败，请查看应用日志。'**
  String get optionSaveFailedError;

  /// No description provided for @optionCashPrecisionError.
  ///
  /// In zh, this message translates to:
  /// **'请按账户币种填写，最多保留 {digits} 位小数。'**
  String optionCashPrecisionError(int digits);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
