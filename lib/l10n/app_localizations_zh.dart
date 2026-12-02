// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get tigerTitle => '老虎证券';

  @override
  String get tigerConnect => '连接老虎证券';

  @override
  String get tigerLinkExisting => '绑定已有证券账户';

  @override
  String get tigerNew => '新建老虎证券账户';

  @override
  String get tigerAuthorization => '账户授权';

  @override
  String get tigerConsent =>
      '在老虎官方页面选择资金账号，只授予账户查询权限。授权和账户快照加密保存在本机，最长 15 天后需要重新授权。';

  @override
  String get tigerBrowserDone => '请返回 Veri Fin 继续。';

  @override
  String get tigerSelect => '选择资金账号';

  @override
  String get tigerEmptyAccounts => '本次授权中没有可查询的资金账号。';

  @override
  String get tigerReadOnly => '只读连接';

  @override
  String get tigerOffline => '最近成功获取';

  @override
  String get tigerRefresh => '立即刷新';

  @override
  String get tigerReconnect => '重新授权';

  @override
  String get tigerDisconnect => '断开连接';

  @override
  String get tigerDisconnectHint =>
      '删除此主账户在本机的授权和券商快照。已确认的期初和本地交易会保留。你也可以在老虎开发者中心撤销授权。';

  @override
  String get tigerAssets => '证券账户资产';

  @override
  String get tigerNet => '净清算值';

  @override
  String get tigerPositions => '股票与期权对账';

  @override
  String get tigerBrokerQty => '券商数量';

  @override
  String get tigerLocalQty => '账本数量';

  @override
  String get tigerDifference => '数量差额';

  @override
  String get tigerAverage => '券商平均成本';

  @override
  String get tigerValue => '券商市值';

  @override
  String get tigerPnl => '未实现盈亏';

  @override
  String get tigerNoPositions => '本次查询没有股票或期权持仓。';

  @override
  String get tigerNoData => '未提供';

  @override
  String get tigerOpening => '确认建立期初';

  @override
  String get tigerOpeningTitle => '预览期初';

  @override
  String get tigerOpeningIntro => '确认后，将此币种的现金和持仓记入账户期初。';

  @override
  String get tigerOpeningBlocked => '这个币种缺少可用现金、价格或合约资料，无法完整建立期初。你仍可绑定现有账户对账。';

  @override
  String get tigerNeedsParent => '请先为已有证券账户启用多币种主账户，再为其他币种建立期初。';

  @override
  String get tigerOpeningConfirm => '将当前显示的现金及持仓写入新账户？之后的刷新只用于对账。';

  @override
  String get tigerChooseCurrency => '查看币种';

  @override
  String get tigerLocalCash => '账本现金';

  @override
  String get tigerBrokerCash => '券商现金';

  @override
  String get tigerCashDifference => '现金差额';

  @override
  String get tigerFailed => '暂时无法取得券商数据，请稍后重试。最近成功的结果仍可查看。';

  @override
  String get tigerAuthError => '授权未完成，请返回应用后重新连接。';

  @override
  String get tigerScopeError => '请重新授权，仅选择账户查询权限。';

  @override
  String get tigerExpired => '授权已到期或已撤销，请重新授权。';

  @override
  String get tigerStoreError => '无法读写本机加密存储，请重试。';

  @override
  String get tigerDuplicate => '这个资金账号已绑定到其他证券主账户，或与原绑定不一致。';

  @override
  String get tigerStage => '期初预览';

  @override
  String get tigerLocalOnly => '仅账本有记录';

  @override
  String get tigerLedgerHint => '刷新只更新券商快照。数量差额按券商减账本计算。';

  @override
  String get tigerWaiting => '正在等待授权或查询账户…';

  @override
  String get tigerSelectLocal => '选择要绑定的本地证券账户';

  @override
  String get tigerStorageRetry => '重试读取密库';

  @override
  String get tigerOpeningSaved => '期初已保存';

  @override
  String get accountEntryReminderTitle => '账户记账提醒';

  @override
  String get accountEntryReminderEnabled => '启用记账提醒';

  @override
  String get accountEntryReminderDescription =>
      '提醒固定关联此账户，切换账本仍会提醒。确认才记账，取消或不处理都不记账。';

  @override
  String get accountEntryReminderName => '提醒名称';

  @override
  String get accountEntryReminderAmount => '预设金额';

  @override
  String get accountEntryReminderTime => '提醒时间';

  @override
  String get accountEntryReminderRepeat => '重复星期';

  @override
  String get accountEntryReminderRepeatMode => '重复日期';

  @override
  String get accountEntryReminderCustomWeekdays => '自定义星期';

  @override
  String get accountEntryReminderChinaWorkdays => '中国大陆工作日（含调休）';

  @override
  String get accountEntryReminderCalendarPolicy => '缺少年度日历时';

  @override
  String get accountEntryReminderCalendarPause => '暂停提醒（默认）';

  @override
  String get accountEntryReminderCalendarWeekdays => '按周一至周五提醒';

  @override
  String accountEntryReminderCalendarCoverage(String years) {
    return '本机已有 $years 年全国放假与调休日历，离线可用。';
  }

  @override
  String get accountEntryReminderWorkdayHint =>
      '放假日跳过，周末补班日照常提醒，不受自定义星期影响。按手机本地日期和时间判断，不包含单位排班或个人请假；可在「工作日日历」主动开启联网更新。缺少日历时默认暂停，也可明确选择按周一至周五提醒（不含调休）。';

  @override
  String accountEntryReminderCalendarMissingPause(int year) {
    return '缺少 $year 年调休日历，工作日提醒已暂停。请在「工作日日历」检查更新，或更改缺失处理方式。';
  }

  @override
  String accountEntryReminderCalendarMissingWeekdays(int year) {
    return '缺少 $year 年调休日历，暂按周一至周五提醒，无法跳过假期或包含补班。可在「工作日日历」检查更新。';
  }

  @override
  String get accountEntryReminderConfirmation => '确认方式';

  @override
  String get accountEntryReminderConfirmLabel => '确认按钮文字';

  @override
  String get accountEntryReminderCancelLabel => '取消按钮文字';

  @override
  String get accountEntryReminderConfirmDefault => '确定';

  @override
  String get accountEntryReminderButtonHint =>
      '按钮文字可自定义，留空使用默认文字，最多 12 个字符。确认按钮始终记账，取消按钮只跳过本次。';

  @override
  String get accountEntryReminderValidation =>
      '自定义星期须至少选择一天；启用时须填写大于零的金额并选择分类。按钮文字最多 12 个字符。';

  @override
  String get accountEntryReminderOn => '已启用';

  @override
  String get accountEntryReminderOff => '未启用';

  @override
  String get accountEntryReminderRecorded => '已记入提醒对应的账户和账本。';

  @override
  String get accountEntryReminderCancelled => '已跳过本次提醒，未记账。';

  @override
  String get accountEntryReminderAlreadyHandled => '今天的这条提醒已处理，无需重复记账。';

  @override
  String get accountEntryReminderExpired => '提醒已过期或配置已更改，未记账。';

  @override
  String get accountEntryReminderMissingRate => '缺少提醒日期的本位币汇率，尚未记账。请补充汇率后重试。';

  @override
  String get accountEntryReminderScheduleFailed => '账户提醒已保存，但系统排程失败。请重新打开应用重试。';

  @override
  String get accountEntryReminderActionFailed => '账户提醒操作处理失败，操作已保留，请重新打开应用重试。';

  @override
  String get accountEntryReminderTestButton => '1 分钟后测试提醒';

  @override
  String get workdayCalendarTitle => '工作日日历';

  @override
  String get workdayCalendarManage => '联网更新与缓存';

  @override
  String get workdayCalendarAutoUpdate => '联网更新节假日日历';

  @override
  String get workdayCalendarAutoUpdateHint =>
      '默认关闭。开启后，打开应用或回到前台时每天检查一次当前及下一年度，跨年重新检查。';

  @override
  String get workdayCalendarPrivacy =>
      '所有账户共用，开关即时保存。仅向 GitHub / jsDelivr 请求公共年份文件，不发送账目、账户或设备标识；服务方可见 IP 等常规连接信息。关闭后停止后续请求，已缓存日历仍可离线使用。';

  @override
  String get workdayCalendarNeverChecked => '尚未联网检查，仍可使用已有离线日历。';

  @override
  String workdayCalendarCheckedAt(String date, String time) {
    return '上次检查：$date $time';
  }

  @override
  String workdayCalendarPendingYears(String years) {
    return '这些年度尚无完整可用数据：$years。已有缓存保留，缺失年度按账户设置处理。';
  }

  @override
  String workdayCalendarFailedYears(String years) {
    return '这些年度检查失败：$years。可能是网络不可用或数据校验未通过，原日历已保留，可稍后重试。';
  }

  @override
  String get workdayCalendarCheckNow => '立即检查';

  @override
  String get workdayCalendarChecking => '正在检查日历…';

  @override
  String get workdayCalendarUpdated => '已检查并保存可用日历。';

  @override
  String get workdayCalendarPending => '部分年度尚无完整数据，已有日历已保留。';

  @override
  String get workdayCalendarPartial => '部分年度更新失败，原日历已保留。详情见「工作日日历」。';

  @override
  String get workdayCalendarFailed => '日历更新失败，已有日历已保留。请稍后重试。';

  @override
  String get workdayCalendarOfflineHint =>
      '提前缓存后，跨年无需再次更新应用。没有后台常驻下载；断网、未公布或无效数据不会覆盖已有日历。';

  @override
  String get workdayCalendarSource =>
      '数据来源：NateScarlet/holiday-cn，经 GitHub / jsDelivr 获取；该项目整理国务院公告，并非官方在线接口。第三方可能延迟更新或停止服务。';

  @override
  String get accountEntryReminderTestHint =>
      '无需保存或启用提醒，测试不会记账。先检查上方运行条件，再返回桌面或锁屏等待。系统重新唤起应用时会恢复有效期内的测试；强行停止期间无法提醒，划掉应用也可能触发系统清理。';

  @override
  String get accountReminderDeliveryTitle => '提醒运行检查';

  @override
  String get accountReminderNotifications => '通知与提醒类别';

  @override
  String get accountReminderExact => '准时提醒权限';

  @override
  String get accountReminderBackground => '后台耗电管理';

  @override
  String get accountReminderAllowed => '已允许';

  @override
  String get accountReminderNeedsAttention => '需要开启';

  @override
  String get accountReminderStatusUnknown => '未能读取，点击重试或检查设置';

  @override
  String get accountReminderBatteryExempt => '已获省电豁免';

  @override
  String get accountReminderBatteryManaged => '仍受省电管理';

  @override
  String get accountReminderBackgroundRestricted => '后台运行受限';

  @override
  String get accountReminderBackgroundHint =>
      '请允许后台耗电，并按手机要求开启自启动或锁定最近任务。即使已获省电豁免，部分手机划掉应用仍会清除提醒；请在通知设置中另行检查锁屏显示、声音与振动。';

  @override
  String get accountReminderLastTest => '最近测试（点击刷新）';

  @override
  String get accountReminderTestNone => '尚未测试';

  @override
  String get accountReminderTestPending => '等待系统触发';

  @override
  String get accountReminderTestPosted => '系统已发布通知';

  @override
  String get accountReminderTestExpired => '测试已过期，未再补发';

  @override
  String get accountReminderTestFailed => '安排失败，请重新测试';

  @override
  String get accountReminderTestBlocked => '发送时通知被关闭';

  @override
  String get accountReminderSettingsFailed => '无法打开系统设置，请从手机设置中找到本应用检查。';

  @override
  String accountEntryReminderTestTitle(String name) {
    return '$name · 测试提醒';
  }

  @override
  String get accountEntryReminderTestBody =>
      '这是一条账户记账提醒测试通知，不会记账。如晚于预约时间收到，可能是系统延迟或恢复后补发。';

  @override
  String get accountEntryReminderTestScheduled =>
      '系统已接受 1 分钟后的测试，请确认后台设置后返回桌面或锁屏等待。';

  @override
  String get accountEntryReminderTestInexact => '已安排测试提醒，未获精确闹钟权限，系统可能延迟发送。';

  @override
  String get accountEntryReminderTestFailed =>
      '测试提醒安排失败，请检查系统通知权限及「账户记账提醒」通知类别后重试。';

  @override
  String accountEntryReminderNotification(
    String book,
    String account,
    String type,
    String amount,
  ) {
    return '$book · $account\n是否记录一笔$type $amount？';
  }

  @override
  String get appTitle => 'Veri Fin';

  @override
  String get statRangeLabel => '统计区间';

  @override
  String get backupInvalidFile => '备份文件无效或已损坏';

  @override
  String get fileEmptyError => '文件为空';

  @override
  String get dbErrorTitle => '无法打开数据';

  @override
  String get dbErrorBody => '你的账目数据很可能仍完好保存在本机，请不要清除应用数据或卸载应用。';

  @override
  String get dbErrorHint => '如果你刚刚降级了应用版本，请重新安装最新版本后再打开。若问题持续，可截图此页面反馈。';

  @override
  String get dbErrorDetail => '错误详情';

  @override
  String get tabHome => '首页';

  @override
  String get tabAssets => '资产';

  @override
  String get tabReports => '看板';

  @override
  String get tabProfile => '我的';

  @override
  String get quickEntry => '快速记账';

  @override
  String get pressBackAgainToExit => '再次返回退出程序';

  @override
  String get settingsLanguage => '语言';

  @override
  String get languagePickerTitle => '选择语言';

  @override
  String get localeFollowSystem => '跟随系统';

  @override
  String get commonCancel => '取消';

  @override
  String get commonConfirm => '确认';

  @override
  String get commonEdit => '编辑';

  @override
  String get commonDelete => '删除';

  @override
  String get commonBack => '返回';

  @override
  String get commonProcessing => '正在处理…';

  @override
  String get badgeRefunded => '已到账';

  @override
  String get badgeReimbursable => '待报销';

  @override
  String get reimbursementFilterName => '报销';

  @override
  String get reimbursementFilterTitle => '报销状态';

  @override
  String get reimbursementStatusAll => '全部';

  @override
  String get reimbursementNotReimbursable => '无需报销';

  @override
  String get reimbursementReimbursed => '已到账';

  @override
  String get calendarTitle => '日历';

  @override
  String get calendarPrevMonth => '上个月';

  @override
  String get calendarNextMonth => '下个月';

  @override
  String get weekdayMon => '一';

  @override
  String get weekdayTue => '二';

  @override
  String get weekdayWed => '三';

  @override
  String get weekdayThu => '四';

  @override
  String get weekdayFri => '五';

  @override
  String get weekdaySat => '六';

  @override
  String get weekdaySun => '日';

  @override
  String get entryAddTags => '添加标签';

  @override
  String get iconGroupGeneric => '通用图标';

  @override
  String get accountIconPickerTitle => '选择账户图标';

  @override
  String get accountIconSearchHint => '搜索图标、银行或支付平台';

  @override
  String get accountIconSearchEmpty => '没有找到图标';

  @override
  String get accountIconSearchEmptyDesc => '试试银行全称、简称或英文缩写。';

  @override
  String get accountHandleTitle => '处理此账户？';

  @override
  String accountHandleMessage(String name, int count) {
    return '账户「$name」已有 $count 笔相关交易。你可以隐藏账户，或删除账户并同步删除这些交易记录。';
  }

  @override
  String get accountHide => '隐藏账户';

  @override
  String get accountDeleteWithEntries => '删除账户和交易';

  @override
  String get accountDeleteTitle => '删除此账户？';

  @override
  String accountDeleteMessage(String name) {
    return '账户「$name」删除后无法恢复。';
  }

  @override
  String accountRecurringRulesDisabled(int count) {
    return '已停用 $count 条引用该账户的周期记账并清空其账户，请前往复查';
  }

  @override
  String get tagCreateTitle => '新建标签';

  @override
  String get tagNameLabel => '标签名称';

  @override
  String get entryTypeExpense => '支出';

  @override
  String get entryTypeIncome => '收入';

  @override
  String get entryTypeTransfer => '转账';

  @override
  String get entryTypeRefund => '退款';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get accountTypeOnlinePayment => '网络支付';

  @override
  String get accountTypeCreditAccount => '信用账户';

  @override
  String get accountTypeCreditCard => '信用卡';

  @override
  String get accountTypeDebitCard => '储蓄卡';

  @override
  String get accountTypeInvestment => '投资账户';

  @override
  String get accountTypeCash => '现金';

  @override
  String get accountTypeBasicHint => '基础余额账户';

  @override
  String get accountTypeCardHint => '支持卡号与后四位';

  @override
  String get accountTypeCreditHint => '支持额度、账单日与还款';

  @override
  String get accountTypeCardCreditHint => '支持卡号、额度、账单日与还款';

  @override
  String get assetViewGroup => '分类视图';

  @override
  String get assetViewType => '类型视图';

  @override
  String get assetViewToggleToType => '切换为类型视图';

  @override
  String get assetViewToggleToGroup => '切换为分类视图';

  @override
  String get recurringDaily => '每天';

  @override
  String get recurringWeekly => '每周';

  @override
  String get recurringMonthly => '每月';

  @override
  String get recurringYearly => '每年';

  @override
  String get genderUnset => '不设置';

  @override
  String get genderMale => '男';

  @override
  String get genderFemale => '女';

  @override
  String get panelTrendLabel => '支出走势';

  @override
  String get panelTrendDesc => '可自定义展示的数据与走势曲线';

  @override
  String get trendCustomizeTitle => '自定义走势卡片';

  @override
  String get trendCustomizeEntry => '自定义';

  @override
  String get trendCustomizeDisplayData => '展示数据';

  @override
  String get trendCustomizeChart => '曲线';

  @override
  String get trendCustomizeTitleField => '卡片标题';

  @override
  String get trendCustomizeTitleHint => '留空则显示「概览」';

  @override
  String get trendDefaultTitle => '概览';

  @override
  String get trendSlotBig => '大数字';

  @override
  String get trendSlotPill => '结余位';

  @override
  String get trendSlotCard1 => '小卡片 1';

  @override
  String get trendSlotCard2 => '小卡片 2';

  @override
  String get trendSlotCard3 => '小卡片 3';

  @override
  String get trendSlotChart => '曲线数据';

  @override
  String get trendResetTitle => '恢复默认走势卡片？';

  @override
  String get trendResetMessage => '会把卡片标题与各处展示的数据恢复为默认。';

  @override
  String get trendResetConfirm => '恢复默认';

  @override
  String get pickMetricTitle => '选择展示数据';

  @override
  String get pickChartSeriesTitle => '选择曲线数据';

  @override
  String get metricSeriesNet => '结余';

  @override
  String get metricGroupMonth => '本月';

  @override
  String get metricGroupToday => '今日';

  @override
  String get metricGroupWeek => '本周';

  @override
  String get metricGroupYear => '本年';

  @override
  String get metricGroupTotal => '总额';

  @override
  String get metricGroupAssets => '资产';

  @override
  String get metricGroupReimburse => '报销';

  @override
  String get metricMonthExpense => '本月支出';

  @override
  String get metricMonthIncome => '本月收入';

  @override
  String get metricMonthNet => '本月结余';

  @override
  String get metricDailyAvgExpense => '日均消费';

  @override
  String get metricDailyAvgIncome => '日均收入';

  @override
  String get metricTodayExpense => '今日支出';

  @override
  String get metricTodayIncome => '今日收入';

  @override
  String get metricTodayNet => '今日结余';

  @override
  String get metricWeekExpense => '本周支出';

  @override
  String get metricWeekIncome => '本周收入';

  @override
  String get metricWeekNet => '本周结余';

  @override
  String get metricYearExpense => '本年支出';

  @override
  String get metricYearIncome => '本年收入';

  @override
  String get metricTotalExpense => '总支出';

  @override
  String get metricTotalIncome => '总收入';

  @override
  String get metricTotalNet => '总结余';

  @override
  String get metricTotalAssets => '总资产';

  @override
  String get metricTotalLiabilities => '负债';

  @override
  String get metricNetAssets => '净资产';

  @override
  String get metricReimbursablePending => '待报销';

  @override
  String get metricReimbursed => '已到账';

  @override
  String get panelRecentLabel => '最近交易';

  @override
  String get panelRecentDesc => '展示最近 5 条交易记录';

  @override
  String get panelBudgetLabel => '月度预算';

  @override
  String get panelBudgetDesc => '本月预算进度与分类超支提醒';

  @override
  String get panelCalendarDesc => '按日历查看每天的收支情况';

  @override
  String get panelBudgetExecutionLabel => '预算执行';

  @override
  String get panelBudgetExecutionDesc => '本月预算、支出与分类预算执行情况';

  @override
  String get panelCategoryRingLabel => '分类统计';

  @override
  String get panelCategoryRingDesc => '本月支出分类占比环形图';

  @override
  String get panelCategoryRankLabel => '分类明细';

  @override
  String get panelCategoryRankDesc => '本月支出分类排行与占比';

  @override
  String get panelTagStatsLabel => '标签统计';

  @override
  String get panelTagStatsDesc => '本月各标签的支出金额与占比';

  @override
  String get panelDailyTrendLabel => '日趋势';

  @override
  String get panelDailyTrendDesc => '近 7 天每日支出趋势';

  @override
  String get panelMonthlyStructureDesc => '今年每月支出结构柱状图';

  @override
  String panelCountLabel(int count, String page) {
    return '$count个$page面板';
  }

  @override
  String panelPageTitle(String page) {
    return '$page面板';
  }

  @override
  String get panelSortHint => '拖动手柄调整顺序';

  @override
  String get panelToggleHint => '开关与排序';

  @override
  String get panelSortDone => '完成排序';

  @override
  String get panelSortStart => '排序面板';

  @override
  String panelResetTitle(String page) {
    return '恢复默认$page面板？';
  }

  @override
  String get panelResetMessage => '将恢复默认顺序并开启全部面板。';

  @override
  String get panelResetConfirm => '恢复默认';

  @override
  String panelKeepOneMessage(String page) {
    return '至少保留一个开启的$page面板';
  }

  @override
  String get iconLabelCategory => '分类';

  @override
  String get iconLabelDining => '餐饮';

  @override
  String get iconLabelTransport => '交通';

  @override
  String get iconLabelShopping => '购物';

  @override
  String get iconLabelHousing => '居住';

  @override
  String get iconLabelEntertainment => '娱乐';

  @override
  String get iconLabelMedical => '医疗';

  @override
  String get iconLabelSalary => '收入';

  @override
  String get iconLabelInterest => '利息';

  @override
  String get iconLabelBonus => '奖励';

  @override
  String get iconLabelWork => '工作';

  @override
  String get iconLabelTransferOut => '转出';

  @override
  String get iconLabelTransferIn => '转入';

  @override
  String get iconLabelRepayment => '还款';

  @override
  String get iconLabelAdjust => '调整';

  @override
  String get iconLabelCredit => '信用';

  @override
  String get iconLabelBank => '银行';

  @override
  String get iconLabelCash => '现金';

  @override
  String get iconLabelInvestment => '投资';

  @override
  String get iconLabelSavings => '储蓄';

  @override
  String get iconLabelCard => '卡片';

  @override
  String get iconLabelWallet => '钱包';

  @override
  String get iconGroupCredit => '信用账户';

  @override
  String get iconGroupPayment => '支付平台';

  @override
  String get iconGroupInvestment => '投资理财';

  @override
  String get iconGroupCard => '卡组织';

  @override
  String get iconGroupDigital => '跨境与数字账户';

  @override
  String get iconGroupBank => '银行';

  @override
  String get balanceAdjustNote => '余额调整';

  @override
  String get commonNone => '暂无';

  @override
  String get commonDone => '完成';

  @override
  String get homeNoEntriesTitle => '还没有交易';

  @override
  String get homeNoEntriesDesc => '点击右下角加号开始第一笔记账。';

  @override
  String trendNet(String amount) {
    return '结余 $amount';
  }

  @override
  String get homeDaysTracked => '记账日';

  @override
  String daysCount(int count) {
    return '$count天';
  }

  @override
  String get homeDailyAvgExpense => '日均支出';

  @override
  String dateMonthDay(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat('M月d日', localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String monthBudgetTitle(DateTime month) {
    final intl.DateFormat monthDateFormat = intl.DateFormat('M月', localeName);
    final String monthString = monthDateFormat.format(month);

    return '$monthString预算';
  }

  @override
  String get budgetRemaining => '剩余';

  @override
  String get budgetDailyRemaining => '剩余日均';

  @override
  String budgetTotalLabel(String amount) {
    return '预算 $amount';
  }

  @override
  String get incomeExpenseTitle => '收支统计';

  @override
  String get homeNoStatsTitle => '暂无统计';

  @override
  String get homeNoStatsDesc => '当前月份没有对应记录。';

  @override
  String get statTypeTitle => '统计类型';

  @override
  String get statPeriodWeek => '周';

  @override
  String get statPeriodMonth => '月';

  @override
  String get statPeriodQuarter => '季';

  @override
  String get statPeriodYear => '年';

  @override
  String statQuarterRange(int year, int quarter) {
    return '$year年第$quarter季度';
  }

  @override
  String budgetCatOver(String category, String amount) {
    return '$category超出 $amount';
  }

  @override
  String budgetCatUsed(String category, String percent) {
    return '$category已用 $percent%';
  }

  @override
  String entriesCount(int count) {
    return '$count笔';
  }

  @override
  String get categoryAll => '全部分类';

  @override
  String get tagPickerTitle => '选择标签';

  @override
  String get coverBlueCity => '蓝色城市';

  @override
  String get coverAurora => '极光夜色';

  @override
  String get coverFinanceOffice => '金融办公';

  @override
  String get coverDeepBlue => '深蓝渐层';

  @override
  String get assetsUngrouped => '未分组';

  @override
  String get netAssets => '净资产';

  @override
  String get assetsActions => '资产操作';

  @override
  String get assetsChangeCover => '更换资产卡片背景';

  @override
  String assetsAmount(String amount) {
    return '总资产 $amount';
  }

  @override
  String liabilitiesAmount(String amount) {
    return '负债 $amount';
  }

  @override
  String netAssetsAmount(String amount) {
    return '净资产 $amount';
  }

  @override
  String monthNumber(int month) {
    return '$month月';
  }

  @override
  String get assetsEmptyTitle => '还没有资产账户';

  @override
  String get assetsEmptyDesc => '请先点击右上角添加资产，之后可以在这里按类型或分组查看资产。';

  @override
  String get assetsEmptyAddAction => '添加第一个账户';

  @override
  String get assetsSortHint => '拖动右侧手柄调整分组顺序';

  @override
  String hiddenAccountsCount(int count) {
    return '$count个隐藏账户';
  }

  @override
  String get assetsCoverTitle => '资产卡片背景';

  @override
  String get assetDisplaySettingsTitle => '资产显示设置';

  @override
  String get assetViewModeLabel => '账户分区方式';

  @override
  String get assetOrderHint => '拖动分区手柄或长按账户调整顺序';

  @override
  String get coverUseOnline => '使用线上图片';

  @override
  String get coverEnterUrl => '输入图片链接';

  @override
  String get coverPickLocal => '选择本地图片';

  @override
  String get coverClear => '清除背景图片';

  @override
  String get coverPickOnlineTitle => '选择线上图片';

  @override
  String get coverCustomTitle => '自定义图片';

  @override
  String get coverUrlLabel => '图片链接';

  @override
  String get coverCropTitle => '裁剪资产背景';

  @override
  String get coverGenerating => '正在生成背景图…';

  @override
  String get accountAdd => '添加账户';

  @override
  String get groupManage => '管理分组';

  @override
  String get sectionSort => '排序分组';

  @override
  String get sectionSortNeedTwo => '至少有 2 个分组才能排序';

  @override
  String get sortLabel => '排序';

  @override
  String get hiddenAccountsTitle => '隐藏账户';

  @override
  String get hiddenAccountsEmptyTitle => '暂无隐藏账户';

  @override
  String get hiddenAccountsEmptyDesc => '隐藏账户会在这里集中展示。';

  @override
  String get accountGroupsTitle => '账户分组';

  @override
  String get groupAdd => '新增分组';

  @override
  String get groupsEmptyTitle => '还没有账户分组';

  @override
  String get groupsEmptyDesc => '点击右上角加号创建分组，用来整理不同账户。';

  @override
  String accountsCount(int count) {
    return '$count个账户';
  }

  @override
  String get commonRename => '重命名';

  @override
  String get commonIcon => '图标';

  @override
  String get groupRenameTitle => '重命名分组';

  @override
  String get groupNameLabel => '分组名称';

  @override
  String get groupDeleteTitle => '删除分组';

  @override
  String groupDeleteMessage(String name) {
    return '确定删除“$name”分组吗？';
  }

  @override
  String groupDeleteInUseMessage(String name, int count) {
    return '删除“$name”分组后，其中 $count 个账户将移到“未分组”。账户和交易不会被删除。';
  }

  @override
  String get accountIconLabel => '账户图标';

  @override
  String get accountSaveTooltip => '保存账户';

  @override
  String get accountTypeLabel => '账户类型';

  @override
  String get accountNameLabel => '账户名称';

  @override
  String get accountNameRequired => '账户名称必填';

  @override
  String get cardLast4Label => '卡号后四位';

  @override
  String get cardLast4Invalid => '请输入 1-4 位数字';

  @override
  String get cardLabel => '卡号';

  @override
  String get cardNumberLabel => '完整卡号（选填）';

  @override
  String get cardNumberTitle => '完整卡号';

  @override
  String get cardLast4Follow => '跟随卡号';

  @override
  String get cardCopyTooltip => '复制卡号';

  @override
  String get copiedToClipboard => '已复制到剪贴板';

  @override
  String get accountSectionBasic => '基本信息';

  @override
  String get accountSectionCard => '卡片信息';

  @override
  String get accountSectionCredit => '信用';

  @override
  String get accountSectionDisplay => '展示与记账';

  @override
  String get accountSectionDanger => '危险操作';

  @override
  String get accountBalanceLabel => '账户余额';

  @override
  String get accountBalanceHint => '不填默认为 0';

  @override
  String get accountNoteLabel => '账户备注';

  @override
  String get accountGroupLabel => '账户分组';

  @override
  String get accountTypePickerTitle => '选择账户类型';

  @override
  String get accountGroupPickerTitle => '选择账户分组';

  @override
  String get balanceAdjustTooltip => '调整余额';

  @override
  String get currentBalance => '当前余额';

  @override
  String get balanceTrend => '余额趋势';

  @override
  String get dayShort => '日';

  @override
  String get monthShort => '月';

  @override
  String balanceAmount(String amount) {
    return '余额 $amount';
  }

  @override
  String get viewReport => '查看报告';

  @override
  String get addEntryTooltip => '记一笔';

  @override
  String get noEntriesTitle => '暂无交易';

  @override
  String get accountNoEntriesDesc => '该账户还没有交易记录。';

  @override
  String accountEntriesTitle(String name) {
    return '$name交易';
  }

  @override
  String get allEntries => '所有交易';

  @override
  String get includeInAssets => '计入资产';

  @override
  String get commonType => '类型';

  @override
  String get commonName => '名称';

  @override
  String get notSet => '未设置';

  @override
  String get clearOption => '不设置';

  @override
  String get statementDay => '账单日';

  @override
  String get dueDay => '还款日';

  @override
  String get creditLimitLabel => '信用额度';

  @override
  String get creditLimitEditTitle => '设置信用额度';

  @override
  String get creditUsedLabel => '已用';

  @override
  String get creditAvailableLabel => '可用额度';

  @override
  String get currentBillLabel => '本期账单';

  @override
  String get creditRepayTitle => '还款';

  @override
  String get creditRepayAction => '还款';

  @override
  String get creditRepayAmountLabel => '还款金额';

  @override
  String get creditRepayFromAccount => '扣款账户';

  @override
  String get creditRepayNoAccountLabel => '无账户转账还款';

  @override
  String get creditRepayNoAccountHint => '只记录信用账户到账金额，不扣减其他账户';

  @override
  String get creditRepayDefaultNote => '还款';

  @override
  String get creditRepaySuccess => '已记录还款';

  @override
  String get balanceAnchorTitle => '核准账户余额';

  @override
  String get balanceAnchorAction => '余额核准锚点';

  @override
  String get balanceAnchorDate => '核准时间';

  @override
  String get balanceAnchorHint => '核准时间之前缺失的消费或还款将不再影响当前余额。这不是一笔交易。';

  @override
  String get balanceAnchorSaved => '余额已核准';

  @override
  String balanceAnchorLatest(String date, String amount) {
    return '最近核准：$date · $amount';
  }

  @override
  String get billingStatementsTitle => '正式账单';

  @override
  String get billingStatementsAction => '管理正式账单';

  @override
  String get billingStatementAdd => '添加账单';

  @override
  String get statementAmountLabel => '应还金额';

  @override
  String get minimumPaymentLabel => '最低还款';

  @override
  String get paidAmountLabel => '已还金额';

  @override
  String get statementDateLabel => '账单日期';

  @override
  String get statementPeriodLabel => '账期';

  @override
  String get dueDateLabel => '到期日';

  @override
  String get billedOutstandingLabel => '已出账待还';

  @override
  String get unbilledAmountLabel => '当前未出账';

  @override
  String get latestStatementLabel => '上期账单';

  @override
  String get statementPaid => '已结清';

  @override
  String get statementPartiallyPaid => '部分还款';

  @override
  String get statementOpen => '待还款';

  @override
  String get statementOverdue => '已逾期';

  @override
  String get statementDisputed => '有争议';

  @override
  String statementRemaining(String amount) {
    return '剩余 $amount';
  }

  @override
  String get repaymentAllocationsTitle => '还款记录';

  @override
  String get billingStatementsEmpty => '还没有正式账单';

  @override
  String get reconciliationSummaryTitle => '正式账单核准';

  @override
  String reconciliationSummaryLine(
    int matched,
    int bankOnly,
    int conflicts,
    int localOnly,
  ) {
    return '$matched 笔匹配 · $bankOnly 笔银行有、本地没有 · $conflicts 笔金额冲突 · $localOnly 笔本地有、银行没有';
  }

  @override
  String reconciliationDuplicates(int count) {
    return '另有 $count 笔已导入来源记录被幂等跳过';
  }

  @override
  String get reconciliationSection => '交易核准';

  @override
  String sourceRecordsCount(int count) {
    return '$count 条来源证据';
  }

  @override
  String get confirmReconciliationAction => '人工确认匹配';

  @override
  String get reconciliationUnverified => '未核准';

  @override
  String get reconciliationAutoMatched => '自动匹配';

  @override
  String get reconciliationManuallyConfirmed => '已人工确认';

  @override
  String get reconciliationAmountConflict => '金额冲突';

  @override
  String get reconciliationBankOnly => '银行有、本地没有';

  @override
  String get reconciliationLocalOnly => '本地有、银行没有';

  @override
  String monthlyDayLabel(int day) {
    return '每月 $day 日';
  }

  @override
  String get commonCurrency => '货币';

  @override
  String get currencyCny => '人民币';

  @override
  String get commonNote => '备注';

  @override
  String get commonNoneShort => '无';

  @override
  String get commonGroup => '分组';

  @override
  String get accountDelete => '删除账户';

  @override
  String get deletableLabel => '可删除';

  @override
  String get hasEntriesLabel => '已有交易';

  @override
  String get balanceEditConfirmTitle => '是否确认修改余额？';

  @override
  String balanceEditConfirmMessage(String name, String amount) {
    return '将把「$name」的余额调整为 $amount。';
  }

  @override
  String get balanceEditRecord => '计入收支';

  @override
  String get balanceEditRecordDesc => '生成一笔余额调整交易；不勾选则直接修改账户初始余额，不影响收支统计。';

  @override
  String get accountNameEditTitle => '编辑账户名称';

  @override
  String get cardLast4EditTitle => '编辑卡号后四位';

  @override
  String get pickDueDay => '选择还款日';

  @override
  String get pickStatementDay => '选择账单日';

  @override
  String get accountNoteEditTitle => '编辑账户备注';

  @override
  String get accountReportTitle => '账户报告';

  @override
  String get thisMonth => '本月';

  @override
  String get dueToday => '就是今天';

  @override
  String dueInDays(int days) {
    return '还有 $days 天';
  }

  @override
  String monthlyRepayLine(int day) {
    return '每月 $day 日还款';
  }

  @override
  String get attachTakePhoto => '拍照';

  @override
  String get attachFromGallery => '从相册选择';

  @override
  String get attachTitle => '图片附件';

  @override
  String attachCount(int count) {
    return '$count 张';
  }

  @override
  String get attachUnsupported => '当前平台不支持添加图片附件';

  @override
  String get attachDeleteTooltip => '删除这张';

  @override
  String get entryDetailSubtitle => '记账详情';

  @override
  String get entryMoreInfo => '更多信息';

  @override
  String get entrySaveReasonAmount => '请先输入金额';

  @override
  String get entrySaveReasonAccount => '请先添加账户，或选择「无账户」';

  @override
  String get entrySaveReasonTransferAccount => '请选择转入账户（不能与转出账户相同）';

  @override
  String get entrySaveReasonTransferAmount => '请填写转出和转入金额';

  @override
  String get refundSaveReasonOverCap => '退款金额不能超过剩余可退';

  @override
  String entryTagCount(int count) {
    return '标签 $count';
  }

  @override
  String entryAttachmentCount(int count) {
    return '附件 $count';
  }

  @override
  String entryCategoryBranchTitle(String category) {
    return '选择$category分类';
  }

  @override
  String get commonCategory => '分类';

  @override
  String get allLabel => '全部';

  @override
  String get transferOutAccount => '转出账户';

  @override
  String get transferInAccount => '转入账户';

  @override
  String get pleaseSelect => '请选择';

  @override
  String get feeLabel => '手续费';

  @override
  String get feeNoneTapToFill => '无（点击填写）';

  @override
  String get accountLabel => '账户';

  @override
  String get noAccountLabel => '无账户';

  @override
  String get noAccountHint => '只记一笔金额，不计入任何账户余额';

  @override
  String get noUsableAccountTitle => '没有可用账户';

  @override
  String get noUsableAccountDesc => '添加一个账户后即可记账；已有账户被隐藏时也可到资产页取消隐藏。';

  @override
  String get noteHint => '点击添加备注';

  @override
  String get commonSave => '保存';

  @override
  String get unsavedChangesTitle => '保存修改？';

  @override
  String get unsavedChangesMessage => '此页面有尚未保存的修改。';

  @override
  String get discardChanges => '不保存';

  @override
  String get amountEditTitle => '修改金额';

  @override
  String get transferFeeTitle => '转账手续费';

  @override
  String get pickTransferOutAccount => '选择转出账户';

  @override
  String get pickAccountTitle => '选择账户';

  @override
  String get pickTransferInAccount => '选择转入账户';

  @override
  String get timeAll => '全部时间';

  @override
  String get timeYear => '本年';

  @override
  String get timeQuarter => '本季';

  @override
  String get timeWeek => '本周';

  @override
  String get timeLast12Months => '近12个月';

  @override
  String get timeLast30Days => '近30天';

  @override
  String get timeLast6Weeks => '近6周';

  @override
  String get sortDateDesc => '日期降序';

  @override
  String get sortDateAsc => '日期升序';

  @override
  String get sortAmountDesc => '金额降序';

  @override
  String get sortAmountAsc => '金额升序';

  @override
  String selectedCount(int count) {
    return '已选 $count 项';
  }

  @override
  String get dayEntriesTitle => '当日交易';

  @override
  String get entriesListTitle => '交易明细';

  @override
  String get exitMultiSelect => '退出多选';

  @override
  String get multiSelect => '多选';

  @override
  String entriesCountFull(int count) {
    return '$count 笔交易';
  }

  @override
  String get netLabel => '结余';

  @override
  String get noMatchTitle => '没有匹配交易';

  @override
  String get noMatchDesc => '换一个关键词、账户或分类再试。';

  @override
  String get emptyEntriesDesc => '保存交易后会在这里按日期展示。';

  @override
  String get filterTimeTitle => '筛选时间';

  @override
  String get sortTitle => '排序方式';

  @override
  String get filterAccountTitle => '筛选账户';

  @override
  String get allAccounts => '全部账户';

  @override
  String get filterCategoryTitle => '筛选分类';

  @override
  String get filterTagTitle => '筛选标签';

  @override
  String get allTags => '全部标签';

  @override
  String get noTagFilter => '无标签';

  @override
  String get hasTagFilter => '有标签';

  @override
  String get tagFilterQuickSection => '快捷筛选';

  @override
  String get tagFilterTagSection => '标签';

  @override
  String get unknownTag => '未知标签';

  @override
  String get tagLabel => '标签';

  @override
  String deleteEntriesTitle(int count) {
    return '删除 $count 笔交易？';
  }

  @override
  String get deleteEntriesMessage => '删除后无法恢复，相关图片附件也会一并移除。';

  @override
  String get changeCategoryTitle => '改分类（仅改同类型交易）';

  @override
  String changedCategoryCount(int count) {
    return '已修改 $count 笔交易的分类';
  }

  @override
  String get changeAccountTitle => '改账户';

  @override
  String changedAccountCount(int count) {
    return '已修改 $count 笔交易的账户';
  }

  @override
  String get batchAccountChangeUnsafe =>
      '批量改账户只支持原账户币种相同且已有实际账户金额的交易；跨币种、无账户或转入冲突请逐笔编辑。';

  @override
  String yearLabel(int year) {
    return '$year年';
  }

  @override
  String quarterLabel(int quarter) {
    return '季度$quarter';
  }

  @override
  String weekNumber(int week) {
    return '$week周';
  }

  @override
  String yearWeek(int year, int week) {
    return '$year年$week周';
  }

  @override
  String get prevRange => '上一段';

  @override
  String get nextRange => '下一段';

  @override
  String get searchHint => '搜索备注、分类、账户或金额';

  @override
  String get clearFilters => '清空筛选';

  @override
  String get prevDay => '前一天';

  @override
  String get nextDay => '后一天';

  @override
  String get entryMissing => '交易不存在';

  @override
  String get deleteEntryTooltip => '删除交易';

  @override
  String get saveEntryTooltip => '保存交易';

  @override
  String get amountLabel => '金额';

  @override
  String get dateLabel => '日期';

  @override
  String get timeLabel => '时间';

  @override
  String get markReimbursable => '标记待报销';

  @override
  String get reimbursableHint => '标记本身不产生资金变动；收到退款后净额才会相应减少。';

  @override
  String get refundLabel => '退款 / 报销回款';

  @override
  String refundedAmountLabel(String amount) {
    return '已退款 $amount';
  }

  @override
  String get refundAmountTitle => '退款 / 报销回款金额';

  @override
  String get refundRecordsTitle => '退款';

  @override
  String get refundAdd => '添加退款';

  @override
  String get refundEditTitle => '编辑退款';

  @override
  String get refundStatusSettled => '已到账';

  @override
  String get refundStatusPending => '待到账';

  @override
  String get refundToAccountLabel => '到账账户';

  @override
  String get refundArrivalDateLabel => '到账日期';

  @override
  String get refundInitiatedDateLabel => '发起日期';

  @override
  String get refundAmountShort => '退款金额';

  @override
  String get refundIsSettledLabel => '已到账（钱已退回账户）';

  @override
  String get refundMarkSettled => '标记已到账';

  @override
  String get refundEmpty => '暂无退款，点下方添加';

  @override
  String get refundDeleteConfirm => '确定删除这笔退款吗？删除后原支出净额会恢复。';

  @override
  String refundRemainingLabel(String amount) {
    return '剩余可退 $amount';
  }

  @override
  String refundOverCapNotice(String amount) {
    return '退款不能超过剩余可退，已按上限 $amount 记入';
  }

  @override
  String refundNetLabel(String amount) {
    return '净支出 $amount';
  }

  @override
  String refundSummaryLine(int count, String net) {
    return '已退 $count 笔 · 净支出 $net';
  }

  @override
  String refundPendingTotal(String amount) {
    return '待到账 $amount';
  }

  @override
  String get pendingRefundsTitle => '待到账退款';

  @override
  String get pendingRefundsSubtitle => '已登记、还没到账的退款';

  @override
  String get pendingRefundsEmpty => '没有待到账的退款';

  @override
  String pendingRefundsCount(int count) {
    return '$count 笔在路上';
  }

  @override
  String get pickTypeTitle => '选择类型';

  @override
  String get noteEditTitle => '编辑备注';

  @override
  String get transferNeedsTwoAccounts => '转账需要两个不同的账户,请先添加转入账户。';

  @override
  String get deleteEntryTitle => '删除此交易？';

  @override
  String get deleteEntryMessage => '删除后无法恢复，本地保存的这笔记录会被移除。';

  @override
  String get todayLabel => '今天';

  @override
  String get yesterdayLabel => '昨天';

  @override
  String get selectAll => '全选';

  @override
  String get changeCategoryShort => '改分类';

  @override
  String get changeAccountShort => '改账户';

  @override
  String get budgetSettingsTitle => '预算设置';

  @override
  String yearMonth(DateTime month) {
    final intl.DateFormat monthDateFormat = intl.DateFormat('y年M月', localeName);
    final String monthString = monthDateFormat.format(month);

    return '$monthString';
  }

  @override
  String get budgetUsed => '已用';

  @override
  String get budgetOverspentThisMonth => '本月已超支';

  @override
  String get budgetAvailableThisMonth => '本月可用预算';

  @override
  String get budgetMonthExpense => '本月支出';

  @override
  String get budgetOverspentThisPeriod => '本期已超支';

  @override
  String get budgetAvailableThisPeriod => '本期可用预算';

  @override
  String get budgetPeriodExpense => '本期支出';

  @override
  String get budgetCycleStartDayTitle => '预算周期起始日';

  @override
  String budgetCycleStartDayOption(int day) {
    return '每月 $day 日';
  }

  @override
  String get budgetCycleNaturalMonth => '每月 1 日（自然月）';

  @override
  String budgetCycleRange(DateTime start, DateTime end) {
    final intl.DateFormat startDateFormat = intl.DateFormat.MMMd(localeName);
    final String startString = startDateFormat.format(start);
    final intl.DateFormat endDateFormat = intl.DateFormat.MMMd(localeName);
    final String endString = endDateFormat.format(end);

    return '$startString 至 $endString';
  }

  @override
  String get periodExpenseCategories => '本期支出分类';

  @override
  String get periodEnded => '本期已结束';

  @override
  String periodTotalDays(int days) {
    return '本期共 $days 天';
  }

  @override
  String get lastPeriodExpense => '上期支出';

  @override
  String budgetUsageLinePeriod(String percent, String delta) {
    return '预算使用率 $percent%，较上期 $delta';
  }

  @override
  String get deltaFlatVsLastPeriod => '与上期持平';

  @override
  String deltaMoreVsLastPeriod(String amount) {
    return '比上期多 $amount';
  }

  @override
  String deltaLessVsLastPeriod(String amount) {
    return '比上期少 $amount';
  }

  @override
  String get widgetPeriodBudgetAvailable => '本期可用预算';

  @override
  String get widgetPeriodBudgetOverspent => '本期已超支';

  @override
  String get budgetOverAmountLabel => '超出预算';

  @override
  String get budgetRemainingQuota => '剩余额度';

  @override
  String get budgetAmountLabel => '预算金额';

  @override
  String get categoryBudgetTitle => '分类预算';

  @override
  String get monthExpenseCategories => '本月支出分类';

  @override
  String get noExpenseCategories => '还没有支出分类';

  @override
  String get setMonthBudgetTitle => '设置本月预算';

  @override
  String get monthBudgetAmountLabel => '月份预算金额';

  @override
  String get dailyBudgetTitle => '按日预算';

  @override
  String get dailyBudgetNotSet => '未设置每日上限，点击设置';

  @override
  String dailyBudgetLimitLabel(String amount) {
    return '每日上限 $amount';
  }

  @override
  String get dailyBudgetTodaySpent => '今日已花';

  @override
  String get dailyBudgetTodayLeft => '今日剩余';

  @override
  String get dailyBudgetTodayOver => '今日超支';

  @override
  String get setDailyBudgetTitle => '设置每日预算';

  @override
  String get dailyBudgetAmountLabel => '每日预算金额';

  @override
  String setCategoryBudgetTitle(String category) {
    return '设置$category预算';
  }

  @override
  String get categoryBudgetAmountLabel => '分类预算金额';

  @override
  String get budgetHistoryTitle => '预算历史';

  @override
  String get last12MonthsSub => '最近 12 个月';

  @override
  String get monthSummary => '月份汇总';

  @override
  String get last6MonthsTrend => '近 6 月趋势';

  @override
  String get budgetLegend => '预算';

  @override
  String expenseAmountLabel(String amount) {
    return '支出 $amount';
  }

  @override
  String get historyCompare => '历史对比';

  @override
  String get lastMonthExpense => '上月支出';

  @override
  String get noExpenseYet => '暂无支出';

  @override
  String get compareBaseline => '对比基准';

  @override
  String budgetUsageLine(String percent, String delta) {
    return '预算使用率 $percent%，较上月 $delta';
  }

  @override
  String get notSetBudget => '未设置预算';

  @override
  String overBy(String amount) {
    return '超出 $amount';
  }

  @override
  String remainingAmount(String amount) {
    return '剩余 $amount';
  }

  @override
  String budgetHistoryLine(String budget, String expense, String percent) {
    return '预算 $budget · 支出 $expense · 已用 $percent%';
  }

  @override
  String get categoryBudgetOk => '分类预算正常';

  @override
  String categoryOverspent(String category) {
    return '$category已超支';
  }

  @override
  String categoryNearBudget(String category) {
    return '$category接近预算';
  }

  @override
  String categoryBudgetOkDesc(int count) {
    return '已设置 $count 个分类预算，当前没有临近超支的分类。';
  }

  @override
  String categoryOverspentDesc(String amount, String percent) {
    return '已超出 $amount，本月已用 $percent%。';
  }

  @override
  String categoryNearDesc(String amount, String percent) {
    return '剩余 $amount，本月已用 $percent%。';
  }

  @override
  String catNoBudgetLine(String amount) {
    return '未设置预算 · 本月支出 $amount';
  }

  @override
  String catRemainLine(String amount, String percent) {
    return '剩余 $amount · 已用 $percent%';
  }

  @override
  String catOverLine(String amount, String percent) {
    return '超出 $amount · 已用 $percent%';
  }

  @override
  String get lastMonthNone => '上月无支出';

  @override
  String lastMonthAmount(String amount) {
    return '上月 $amount';
  }

  @override
  String get setLabel => '设置';

  @override
  String get monthEnded => '月份已结束';

  @override
  String remainingDaysInclToday(int days) {
    return '含今天还剩 $days 天';
  }

  @override
  String monthTotalDays(int days) {
    return '本月共 $days 天';
  }

  @override
  String get budgetTipNoneTitle => '还没有设置预算';

  @override
  String get budgetTipNoneDesc => '设置本月预算后，首页和这里会同步展示预算进度、剩余额度和剩余日均。';

  @override
  String get budgetTipOverTitle => '预算已经超出';

  @override
  String budgetTipOverDesc(String amount) {
    return '本月支出已超过预算 $amount，后续支出会继续计入本月统计。';
  }

  @override
  String get budgetTipNearTitle => '预算接近用完';

  @override
  String budgetTipNearDesc(String percent, String amount) {
    return '本月预算已使用 $percent%，剩余 $amount。';
  }

  @override
  String get budgetTipOkTitle => '预算状态正常';

  @override
  String budgetTipOkDesc(String amount) {
    return '按当前预算，本月剩余每天约可支出 $amount。';
  }

  @override
  String get budgetTipEndedTitle => '本月预算已结算';

  @override
  String get budgetTipEndedDesc => '这个月份已结束，可切换到其他月份继续查看或调整预算。';

  @override
  String get deltaFlatVsLastMonth => '与上月持平';

  @override
  String deltaMoreVsLastMonth(String amount) {
    return '比上月多 $amount';
  }

  @override
  String deltaLessVsLastMonth(String amount) {
    return '比上月少 $amount';
  }

  @override
  String get usageFlat => '持平';

  @override
  String usageUp(String points) {
    return '增加 $points 个点';
  }

  @override
  String usageDown(String points) {
    return '降低 $points 个点';
  }

  @override
  String get statAnalysisTitle => '统计分析';

  @override
  String get pickTimeRange => '选择时间范围';

  @override
  String get okLabel => '确定';

  @override
  String get customRange => '自定义';

  @override
  String get overviewTitle => '收支概览';

  @override
  String get yoyMomTitle => '同比 · 环比';

  @override
  String get yoyMomDesc => '较上月为环比，较去年同期为同比';

  @override
  String get momLabel => '环比';

  @override
  String get yoyLabel => '同比';

  @override
  String get billingCycleComparisonTitle => '账期同比 · 环比';

  @override
  String get billingCycleComparisonDesc => '按所选信用账户的真实账期比较净消费';

  @override
  String get previousBillingCycleSpending => '上账期净消费';

  @override
  String get sameBillingCycleLastYear => '去年同期账期';

  @override
  String reportChangeIncreased(String amount) {
    return '增加 $amount';
  }

  @override
  String reportChangeDecreased(String amount) {
    return '减少 $amount';
  }

  @override
  String get reportChangeUnchanged => '持平';

  @override
  String reportChangeWithRatio(String change, String ratio) {
    return '$change · $ratio';
  }

  @override
  String get monthlyTrendTitle => '月度趋势';

  @override
  String get categoryRank => '分类排行';

  @override
  String get rankGroupCategory => '分类';

  @override
  String get rankGroupSubCategory => '子分类';

  @override
  String get rankGroupTag => '标签';

  @override
  String get rankGroupTagProjectScene => '标签 / 项目 / 场景';

  @override
  String get rankGroupAccount => '账户';

  @override
  String get rankGroupMerchant => '商户';

  @override
  String get reportGroupingLabel => '排行维度';

  @override
  String get reportPickCreditAccount => '选择信用账户账期';

  @override
  String get reportAllCurrencyAccounts => '合并全部币种账户';

  @override
  String get accountRank => '账户排行';

  @override
  String get merchantRank => '商户排行';

  @override
  String get noAccountRankData => '暂无账户数据';

  @override
  String get noAccountRankDesc => '该时间范围内没有可按账户汇总的记录。';

  @override
  String get noMerchantData => '暂无商户数据';

  @override
  String get noMerchantDesc => '导入账单或自动识别出商户后，会在这里汇总显示。';

  @override
  String get merchantRankCoverageNote => '仅统计带结构化商户信息的交易，占比仍以全部同类收支为分母';

  @override
  String get deletedAccountLabel => '已删除账户';

  @override
  String get tagRank => '标签排行';

  @override
  String get tagRankOverlapNote => '同一笔可带多个标签，各标签占比之和可能超过 100%';

  @override
  String subCategoryOf(String name) {
    return '「$name」的子分类';
  }

  @override
  String noDimData(String dim) {
    return '暂无$dim数据';
  }

  @override
  String chartTrendSemantics(int count) {
    return '折线图，共 $count 个数据点；点按或横向滑动可查看每个数据点的数值。';
  }

  @override
  String chartBarSemantics(int count) {
    return '柱状图，共 $count 个数据项；点按或横向滑动可查看每项数值。';
  }

  @override
  String noDimDesc(String dim) {
    return '该时间范围内没有$dim记录。';
  }

  @override
  String get reportsSubtitle => '预算与统计';

  @override
  String get noCategoryData => '暂无分类数据';

  @override
  String get noCategoryDesc => '保存支出记录后会在这里显示分类排行。';

  @override
  String get thisYearLabel => '今年';

  @override
  String get noTagData => '暂无标签数据';

  @override
  String get noTagDesc => '给交易打上标签后，会在这里按标签汇总支出。';

  @override
  String get overBudgetLabel => '已超预算';

  @override
  String get remainingBudgetLabel => '剩余预算';

  @override
  String get expenseOnlyNote => '仅记录支出';

  @override
  String usedPercent(String percent) {
    return '已用 $percent%';
  }

  @override
  String get monthBudgetLabel => '本月预算';

  @override
  String countItems(int count) {
    return '$count 个';
  }

  @override
  String overCountLabel(int count) {
    return '$count 个超支';
  }

  @override
  String get normalLabel => '正常';

  @override
  String get othersLabel => '其他';

  @override
  String tagShareOfExpense(String percent) {
    return '占支出 $percent%';
  }

  @override
  String get bookkeepingDays => '记账天数';

  @override
  String get bookkeepingYears => '记账年数';

  @override
  String get reminderPickTime => '选择提醒时间';

  @override
  String get reminderAccountRepaymentDate => '还款提醒日期';

  @override
  String get reminderRepaymentOnDueDate => '还款日当天';

  @override
  String reminderRepaymentDaysBefore(int days) {
    return '提前 $days 天';
  }

  @override
  String get reminderAccountRepaymentTime => '还款提醒时间';

  @override
  String reminderRepaymentUsesDefault(String value) {
    return '默认 · $value';
  }

  @override
  String get reminderRestoreDefaultTime => '恢复默认';

  @override
  String get reminderTitle => '记账提醒';

  @override
  String get reminderDaily => '每日提醒';

  @override
  String get reminderDailyDescription => '在设定时间提醒记录当天收支';

  @override
  String get reminderSectionDaily => '日常记录';

  @override
  String get reminderSectionFinancial => '信用账户预警';

  @override
  String get reminderCycleBudget => '账期预算预警';

  @override
  String get reminderCycleBudgetDescription => '在使用 80%、达到和超出预算时提醒';

  @override
  String get reminderStatementDate => '账单日提醒';

  @override
  String get reminderStatementDateDescription => '在信用账户即将出账时提醒';

  @override
  String get reminderRepaymentDue => '还款日提醒';

  @override
  String get reminderRepaymentDueDescription => '正式账单尚未结清且即将到期时提醒';

  @override
  String get reminderStatementReminderDate => '账单日提醒日期';

  @override
  String get reminderDefaultRepaymentDate => '默认还款提醒日期';

  @override
  String get reminderOnDate => '当天';

  @override
  String reminderAdvanceDaysValue(int days) {
    return '$days 天前';
  }

  @override
  String get reminderTimeLabel => '提醒时间';

  @override
  String get reminderFinancialPreview => '近期信用账户状态';

  @override
  String get reminderScheduleDraftPreview => '以下提醒时间为设置预览，保存后生效。';

  @override
  String get reminderNextDatesDisabled => '下次提醒：未开启账单日或还款日提醒';

  @override
  String get reminderNextDatesNone => '下次提醒：暂无定时安排';

  @override
  String reminderNextScheduled(DateTime date, String time, String type) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '下次提醒：$dateString $time · $type';
  }

  @override
  String get reminderNoCreditAccounts => '还没有完整配置账单日和还款规则的信用账户。';

  @override
  String get reminderStatementToday => '今天出账';

  @override
  String reminderDaysUntilStatement(int days) {
    return '$days 天后出账';
  }

  @override
  String get reminderDueToday => '今天到期';

  @override
  String reminderDaysUntilDue(int days) {
    return '$days 天后还款';
  }

  @override
  String reminderDueOverdue(int days) {
    return '已逾期 $days 天';
  }

  @override
  String reminderBilledAmount(String amount) {
    return '本期已出账 $amount';
  }

  @override
  String reminderOutstandingAmount(String amount) {
    return '尚未还清 $amount';
  }

  @override
  String get reminderSettled => '本期已结清';

  @override
  String get reminderMissingRate => '缺少汇率，暂时无法计算合计';

  @override
  String reminderBudgetWarning(int percent) {
    return '账期预算已使用 $percent%';
  }

  @override
  String reminderBudgetUsage(int percent) {
    return '账期预算已使用 $percent%';
  }

  @override
  String get reminderBudgetReached => '账期预算已达到';

  @override
  String reminderBudgetExceeded(String amount) {
    return '账期预算已超出 $amount';
  }

  @override
  String get reminderDescSupported =>
      '提醒只在本机计算与发送。账期预算在 80%、达到和超出时分别提醒；账单日与还款日按提前天数和设定时刻提醒。部分手机（小米 / 华为 / OPPO / vivo 等）会限制后台，若长时间收不到，请在系统设置里允许通知，并把本应用加入省电 / 自启动白名单。可先用下方「发送测试通知」确认通知能否显示。';

  @override
  String get reminderDescUnsupported =>
      '当前平台不支持本地通知，此设置仅在 Android / iOS 手机上生效。';

  @override
  String reminderDailyAt(String time) {
    return '每日 $time';
  }

  @override
  String get recurringTitle => '周期记账';

  @override
  String get recurringSubtitle => '打开应用时自动补记到期交易';

  @override
  String get recurringAddTooltip => '新增规则';

  @override
  String get recurringEmpty => '还没有周期规则，点击右上角新增\n例如每月房租、每月工资';

  @override
  String nextRun(String date) {
    return '下次 $date';
  }

  @override
  String get recurringNewTitle => '新增周期规则';

  @override
  String get recurringEditTitle => '编辑周期规则';

  @override
  String get recurringDeleteTooltip => '删除规则';

  @override
  String get recurringDeleteTitle => '删除这条周期规则？';

  @override
  String get recurringDeleteMessage => '删除后无法恢复这条规则。';

  @override
  String get tapToFill => '点击填写';

  @override
  String get addAccountFirst => '请先添加账户';

  @override
  String get frequencyLabel => '频率';

  @override
  String get startDateLabel => '开始日期';

  @override
  String get pickFrequencyTitle => '选择频率';

  @override
  String get skipLabel => '跳过';

  @override
  String get startBookkeeping => '开始记账';

  @override
  String get nextStep => '下一步';

  @override
  String get onboardWelcomeTitle => '欢迎使用 Veri Fin';

  @override
  String get onboardWelcomeDesc =>
      '一款完全免费、数据自主、本地优先的记账应用。\n\n你的账目只保存在本机，不上传服务器；可随时导出 JSON 备份或加密上传到自己的 WebDAV。\n\n下面用几步帮你快速开始。';

  @override
  String get onboardAccountTitle => '创建第一个账户';

  @override
  String get onboardAccountDesc =>
      '账户是记账的基础，比如「现金」「工资卡」。填写名称与当前余额即可，也可以稍后在「资产」页添加。';

  @override
  String get onboardAccountNameLabel => '账户名称（可选）';

  @override
  String get onboardAccountNameHint => '如：现金 / 工资卡';

  @override
  String get onboardBalanceLabel => '当前余额（可选）';

  @override
  String get onboardBudgetDesc =>
      '设定每月预算后，首页与看板会展示预算执行进度，帮你控制支出。留空则暂不设预算，之后可在首页预算卡随时修改。';

  @override
  String get onboardBudgetLabel => '本月预算（可选）';

  @override
  String get onboardBudgetHint => '如：3000';

  @override
  String get onboardDoneTitle => '一切就绪';

  @override
  String get onboardDoneDesc =>
      '点击首页右下角的「+」即可快速记一笔。\n\n在「我的」页可以管理账本、分类、标签、周期记账，查看统计分析，设置记账提醒与数据备份。\n\n祝你记账愉快！';

  @override
  String legalUpdated(String date) {
    return '更新日期：$date';
  }

  @override
  String get privacyAndTerms => '隐私政策与用户协议';

  @override
  String get agreeContinue => '同意并继续';

  @override
  String get disagreeExit => '不同意并退出';

  @override
  String get legalPrivacyPolicy => '隐私政策';

  @override
  String get legalUserAgreement => '用户协议';

  @override
  String get profileCenterSubtitle => '个人中心';

  @override
  String get settingsTooltip => '设置';

  @override
  String get entryCountStat => '交易笔数';

  @override
  String get bookkeepingMgmt => '记账管理';

  @override
  String get ledgerLabel => '账本';

  @override
  String get categoryMgmt => '分类管理';

  @override
  String get tagMgmt => '标签管理';

  @override
  String countRules(int count) {
    return '$count 条';
  }

  @override
  String get dataAndTools => '数据与工具';

  @override
  String get reportShort => '报表';

  @override
  String get notEnabled => '未开启';

  @override
  String get dataManagement => '数据管理';

  @override
  String get backupRestoreShort => '备份 / 恢复';

  @override
  String currentBookLabel(String name) {
    return '当前：$name';
  }

  @override
  String get bookAdd => '新增账本';

  @override
  String get bookNameLabel => '账本名称';

  @override
  String get defaultBookLabel => '默认账本';

  @override
  String get bookActions => '账本操作';

  @override
  String get defaultBookUndeletable => '默认账本不可删除';

  @override
  String get bookRenameTitle => '重命名账本';

  @override
  String get bookDeleteTitle => '删除账本？';

  @override
  String bookDeleteMessage(String name) {
    return '账本「$name」及其中交易会被删除，此操作无法恢复。';
  }

  @override
  String get categoryMgmtSubtitle => '支持多级分类，用于记账和统计';

  @override
  String get addTopCategory => '新增顶级分类';

  @override
  String addCategoryTitle(String type) {
    return '新增$type分类';
  }

  @override
  String addSubCategoryTitle(String parent) {
    return '在「$parent」下新增子分类';
  }

  @override
  String get categoryNameLabel => '分类名称';

  @override
  String get viewCategoryEntries => '查看交易';

  @override
  String get changeIcon => '更换图标';

  @override
  String get addSubCategory => '新增子分类';

  @override
  String get moveTo => '移动到…';

  @override
  String get deleteCategory => '删除分类';

  @override
  String get noMoveTarget => '没有可移动到的目标';

  @override
  String moveCategoryTitle(String name) {
    return '移动「$name」到';
  }

  @override
  String get topCategory => '顶级分类';

  @override
  String get cannotMoveHere => '该分类无法移动到此处';

  @override
  String get mergeCategory => '合并到其他分类';

  @override
  String mergeCategoryPickTitle(String name) {
    return '把「$name」合并到';
  }

  @override
  String get mergeCategoryConfirmTitle => '合并分类？';

  @override
  String mergeCategoryConfirmMessage(String source, int count, String target) {
    return '「$source」的 $count 笔交易将并入「$target」，合并后「$source」会被删除，且不可撤销。';
  }

  @override
  String get mergeCategoryConfirmButton => '合并';

  @override
  String mergedCategoryResult(int count, String target) {
    return '已把 $count 笔交易并入「$target」';
  }

  @override
  String get mergeCategoryFailed => '无法合并该分类';

  @override
  String get renameCategoryTitle => '重命名分类';

  @override
  String get pickIconTitle => '选择图标';

  @override
  String get iconSectionBuiltin => '内置图标';

  @override
  String get iconSectionEmoji => 'Emoji';

  @override
  String get iconEmojiHint => '输入或粘贴一个 emoji';

  @override
  String get iconEmojiUse => '使用';

  @override
  String get systemCategoryUndeletable => '系统分类不能删除';

  @override
  String categoryInUse(int count) {
    return '已有 $count 笔交易使用该分类，不能删除';
  }

  @override
  String categoryUsedByRecurring(int count) {
    return '该分类正被 $count 条周期记账使用，请先修改或删除相关规则';
  }

  @override
  String get moveSubFirst => '请先移动或删除其子分类';

  @override
  String get keepOneCategory => '至少需要保留一个分类';

  @override
  String get deleteCategoryTitle => '删除分类？';

  @override
  String deleteCategoryMessage(String name) {
    return '分类「$name」删除后无法恢复。';
  }

  @override
  String get categoryUndeletable => '该分类暂时不能删除';

  @override
  String catSubChildren(String type, int children, int count) {
    return '$type · $children 个子分类 · $count 笔';
  }

  @override
  String catSubPlain(String type, int count) {
    return '$type · $count 笔交易';
  }

  @override
  String get tagMgmtSubtitle => '记账时可给交易打多个标签';

  @override
  String get tagGroupProject => '项目';

  @override
  String get tagGroupScene => '场景';

  @override
  String get tagGroupPurpose => '用途';

  @override
  String get tagGroupPerson => '对象';

  @override
  String get tagGroupPlace => '地点';

  @override
  String get tagGroupCustom => '自定义';

  @override
  String get tagGroupAdd => '新增维度';

  @override
  String get tagGroupChoose => '选择维度';

  @override
  String get tagGroupMode => '选择方式';

  @override
  String get tagGroupSingle => '单选';

  @override
  String get tagGroupMultiple => '多选';

  @override
  String get tagRulePlaceContains => '原文包含地点';

  @override
  String get tagRuleStartDate => '开始日期';

  @override
  String get tagRuleEndDate => '结束日期';

  @override
  String get tagReportDimensionFilter => '筛选标签维度';

  @override
  String get tagReportCategoryFilter => '筛选分类';

  @override
  String get tagTemplatesTitle => '标签模板';

  @override
  String get tagTemplateSave => '保存为模板';

  @override
  String get tagTemplateName => '模板名称';

  @override
  String get tagAliasAdd => '添加别名';

  @override
  String get tagArchive => '归档标签';

  @override
  String get tagRestore => '恢复标签';

  @override
  String get tagArchivedLabel => '已归档';

  @override
  String get tagMerge => '合并标签';

  @override
  String get tagMergeTarget => '选择合并目标';

  @override
  String tagMergeConfirm(String source, String target) {
    return '将「$source」合并到「$target」？旧交易继续保留原标签 ID，但展示和统计使用目标标签。';
  }

  @override
  String get projectsTitle => '项目';

  @override
  String get projectsEmpty => '暂无项目，点击右上角新增';

  @override
  String get projectAdd => '新增项目';

  @override
  String get projectEdit => '编辑项目';

  @override
  String get projectName => '项目名称';

  @override
  String get projectBudget => '项目预算（账本本位币）';

  @override
  String get projectNote => '备注';

  @override
  String get projectStatus => '项目状态';

  @override
  String get projectStatusActive => '进行中';

  @override
  String get projectStatusCompleted => '已完成';

  @override
  String get projectStatusArchived => '已归档';

  @override
  String get projectInvalid => '请检查项目名称、预算及日期范围';

  @override
  String get projectCategoryBreakdown => '支出构成';

  @override
  String projectSpent(String amount) {
    return '已花 $amount';
  }

  @override
  String projectRemaining(String amount) {
    return '剩余 $amount';
  }

  @override
  String projectBudgetValue(String amount) {
    return '预算 $amount';
  }

  @override
  String projectStartValue(String date) {
    return '开始 $date';
  }

  @override
  String projectEndValue(String date) {
    return '结束 $date';
  }

  @override
  String projectEntries(int count) {
    return '关联交易 $count 笔';
  }

  @override
  String get tagAdd => '新增标签';

  @override
  String get tagsEmpty => '还没有标签，点击右上角新增';

  @override
  String get deleteTag => '删除标签';

  @override
  String get tagRenameTitle => '重命名标签';

  @override
  String get tagDeleteTitle => '删除标签？';

  @override
  String tagDeleteInUse(String name, int count) {
    return '标签「$name」正被 $count 笔交易使用，删除后会从这些交易上移除。';
  }

  @override
  String tagDeleteMessage(String name) {
    return '标签「$name」删除后无法恢复。';
  }

  @override
  String get personalInfo => '个人信息';

  @override
  String get profileAvatarTitle => '个人头像';

  @override
  String get profileChangeAvatar => '点按更换头像';

  @override
  String get profileBasicSection => '基本资料';

  @override
  String get profileDetailsSection => '更多资料';

  @override
  String get nicknameLabel => '昵称';

  @override
  String get nicknameEmptyTitle => '未设置昵称';

  @override
  String get nicknameEmptyMessage => '未设置昵称，将使用默认昵称「Veri Fin」。是否继续保存？';

  @override
  String get bioLabel => '简介';

  @override
  String get genderLabel => '性别';

  @override
  String get birthdayLabel => '生日';

  @override
  String get birthdayClear => '清除生日';

  @override
  String get cityLabel => '城市';

  @override
  String get occupationLabel => '职业';

  @override
  String get pickGenderTitle => '选择性别';

  @override
  String get cropAvatarTitle => '裁剪头像';

  @override
  String get avatarGenerating => '正在生成头像…';

  @override
  String get profileDefaultBio => '完全免费 · 数据自主';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsSectionAppearance => '外观';

  @override
  String get settingsSectionAmountDisplay => '金额显示';

  @override
  String get settingsSectionGeneral => '通用';

  @override
  String get settingsSectionBookkeeping => '记账';

  @override
  String get settingsSectionAbout => '关于';

  @override
  String get themeMode => '主题模式';

  @override
  String get hapticsLabel => '触感反馈';

  @override
  String get numberPadLayoutLabel => '数字键盘布局';

  @override
  String get numberPadLayoutPickerTitle => '选择数字键盘布局';

  @override
  String get numberPadLayoutStandard => '标准布局';

  @override
  String get numberPadLayoutPhone => '电话布局';

  @override
  String get amountTwoDecimalsLabel => '金额保留两位小数';

  @override
  String get amountTwoDecimalsDesc => '开启后金额始终显示两位小数（如 12 显示为 12.00）';

  @override
  String get moneyUnitStyleLabel => '货币单位样式';

  @override
  String get moneyUnitStyleSymbol => '符号后置（100 ¥）';

  @override
  String get moneyUnitStyleCode => '代码前置（CNY 100）';

  @override
  String get hideSingleCurrencyUnitLabel => '单币种隐藏单位';

  @override
  String get hideSingleCurrencyUnitDesc =>
      '账本只使用一种货币时，不再标出币种（金额旁、页头、卡片角标与 AI 回答）';

  @override
  String get runningBalanceLabel => '显示逐笔结余';

  @override
  String get runningBalanceDesc => '交易列表每行显示该账户在这笔交易后的余额';

  @override
  String runningBalancePrefix(Object amount) {
    return '余额 $amount';
  }

  @override
  String moneyUnitLabel(String unit) {
    return '单位：$unit';
  }

  @override
  String get autoSuggestLabel => '自动识别';

  @override
  String get autoSuggestDesc => '记一笔时根据历史记账习惯，自动填写类型、分类、标签和备注';

  @override
  String get appLockLabel => '应用锁';

  @override
  String get enabledLabel => '已开启';

  @override
  String get checkUpdate => '检查更新';

  @override
  String get viewLabel => '查看';

  @override
  String get themePickerTitle => '选择主题模式';

  @override
  String get dataMgmtSubtitle => '备份与恢复本地数据';

  @override
  String get exportData => '导出为文件';

  @override
  String get jsonBackup => '另存到系统下载目录';

  @override
  String get importData => '从文件恢复';

  @override
  String get restoreFromFile => '选择备份文件导入';

  @override
  String get importFromSheets => '导入账单';

  @override
  String get dataSectionLocalBackup => '本地备份';

  @override
  String get dataSectionMaintenance => '应用维护';

  @override
  String get downloadCsvTemplate => '下载 CSV 模板';

  @override
  String get excelHint => 'Excel 可另存为 CSV';

  @override
  String get importBillFile => '导入账单文件';

  @override
  String get importBillFileHint => '支付宝 / 微信 / 薄荷';

  @override
  String get selectBillSource => '选择账单来源';

  @override
  String get selectBillSourceHint => '先选平台，再选对应导出的文件，避免格式识别出错';

  @override
  String get selectBillSourceNotice =>
      '受各平台导出文件的字段所限，部分账户信息（如余额、类型、卡号）可能与原软件不完全一致，导入后可在预览页手动核对调整。';

  @override
  String get platformAlipay => '支付宝';

  @override
  String get platformAlipayHint => '交易明细 CSV';

  @override
  String get platformWechat => '微信';

  @override
  String get platformWechatHint => '支付账单 xlsx';

  @override
  String get platformMint => '薄荷记账';

  @override
  String get platformMintHint => '账单 CSV';

  @override
  String get platformYimuBill => '一木记账 · 账单';

  @override
  String get platformYimuBillHint => '账单导出（.xls）';

  @override
  String get platformYimuTransfer => '一木记账 · 转账还款';

  @override
  String get platformYimuTransferHint => '转账还款导出（.xls）';

  @override
  String get platformQianji => '钱迹';

  @override
  String get platformQianjiHint => '明细导出 CSV';

  @override
  String get platformTally => 'Tally 记账';

  @override
  String get platformTallyHint => '备份 zip';

  @override
  String get platformCsvTemplate => 'CSV 模板';

  @override
  String get platformCsvTemplateHint => '本应用 CSV 模板';

  @override
  String get importGroupSoftware => '记账软件 / 支付平台';

  @override
  String get importGroupCsv => 'CSV 文件';

  @override
  String billImportGuideTitle(String source) {
    return '如何导出$source账单';
  }

  @override
  String get alipayImportGuide =>
      '支付宝 App →「我的」→「账单」→ 右上角「…」→「开具交易流水证明」→「用于个人对账」→ 选择时间范围，通过邮箱收到 CSV 文件，下载到手机后在此选择。\n\n还款、理财、转账等「不计收支」记录会自动跳过，避免重复记账。菜单以实际 App 版本为准。';

  @override
  String get wechatImportGuide =>
      '微信 →「我」→「服务」→「钱包」→「账单」→ 右上「常见问题」→「下载账单」→「用于个人对账」→ 选择时间范围，通过邮箱收到 xlsx 文件，下载到手机后在此选择。\n\n提现、理财、还款等「中性交易」会自动跳过。菜单以实际 App 版本为准。';

  @override
  String get mintImportGuide =>
      '薄荷记账 App →「我的」→ 账本/数据设置 → 导出账单（CSV），保存到本机后在此选择。菜单以实际 App 版本为准。';

  @override
  String get yimuBillImportGuide =>
      '一木记账 App →「我的」→「导入/导出」→「数据导出」→「账单导出」，选择 Excel（.xls）保存到本机后在此选择。\n\n只导入收支账单，分类按二级分类。转账请用另一个入口「一木记账 · 转账还款」。菜单以实际 App 版本为准。';

  @override
  String get yimuTransferImportGuide =>
      '一木记账 App →「我的」→「导入/导出」→「数据导出」→「转账还款导出」，选择 Excel（.xls）保存到本机后在此选择。\n\n导入转账记录，保留转出/转入账户与手续费。收支账单请用另一个入口「一木记账 · 账单」。菜单以实际 App 版本为准。';

  @override
  String get qianjiImportGuide =>
      '钱迹 App →「我的」→「设置」→「备份与导出」→「导出账单」→ 选择「CSV」格式（明细）、时间范围为「全部」，得到 QianJi 开头的 .csv 文件，保存到本机后在此选择。\n\n支出、收入、转账、信用卡还款、退款、报销都会导入：退款按「关联账单」自动冲抵原支出（净额=原额−退款），分类按二级分类还原层级、标签一并导入。钱迹的「债务 / 借贷」记录（借出、收款、利息等）不会导入——本应用没有债务功能、无法忠实表达；这类多是「垫钱再收回」的一进一出，跳过不影响你的真实收支。菜单以实际 App 版本为准。';

  @override
  String get tallyImportGuide =>
      'Tally 记账 App →「设置」→ 数据备份与恢复 →「导出备份」，得到 Tally 开头的 .zip 文件，保存到本机后在此选择。\n\n请选「备份 zip」而非 CSV「账单」导出：备份保留精确到秒的交易时间，收入/支出/转账、一级/二级分类、账户与备注都会一并导入（分类按二级分类）。菜单以实际 App 版本为准。';

  @override
  String get csvTemplateImportGuide =>
      '请先用本页「下载 CSV 模板」，按模板列填写后再导入。外币交易需填写币种，并提供本位币金额或汇率；跨币转账还需提供两端实际金额。含其他软件的列会导入失败。';

  @override
  String get billImportCommonNote => '交易会追加到当前账本，匹配不到的账户与分类按名称自动新建，不会删除现有数据。';

  @override
  String get backupToLocalDir => '备份到本地目录';

  @override
  String get backupDirLabel => '备份目录';

  @override
  String get notChosen => '未选择';

  @override
  String get backupNow => '立即备份';

  @override
  String get clearBackupDir => '清除备份目录';

  @override
  String get clearBackupDirConfirm => '清除后需要重新选择备份目录；已导出的备份文件不会被删除。';

  @override
  String get stopLocalBackup => '停止本地备份';

  @override
  String get autoBackup => '自动备份';

  @override
  String get backupFrequencyLabel => '备份频率';

  @override
  String get backupIntervalLabel => '备份间隔';

  @override
  String everyNHoursLabel(int n) {
    return '每 $n 小时';
  }

  @override
  String get retentionLabel => '保留份数';

  @override
  String latestNCopies(int n) {
    return '最近 $n 份';
  }

  @override
  String get backupEncryption => '备份加密';

  @override
  String get encryptionKey => '加密密钥';

  @override
  String get clearEncryptionKey => '清除加密密钥';

  @override
  String get noEncryptHint => '后续备份不加密';

  @override
  String get webdavSection => 'WebDAV 云备份';

  @override
  String get webdavServer => 'WebDAV 服务器';

  @override
  String get configuredLabel => '已配置';

  @override
  String get notConfigured => '未配置';

  @override
  String get uploadToWebdav => '上传到 WebDAV';

  @override
  String get uploadNow => '立即上传';

  @override
  String get restoreFromWebdav => '从 WebDAV 恢复';

  @override
  String get chooseBackup => '选择备份';

  @override
  String get autoUploadWebdav => '自动上传到 WebDAV';

  @override
  String get clearWebdav => '清除 WebDAV 配置';

  @override
  String get disconnectLabel => '断开连接';

  @override
  String get resetData => '初始化数据';

  @override
  String get deleteAllLocal => '删除所有本地数据';

  @override
  String get neverBackedUp => '尚未备份';

  @override
  String lastBackupAt(String time) {
    return '上次 $time';
  }

  @override
  String chosenBackupDir(String label) {
    return '已选择备份目录：$label';
  }

  @override
  String backedUpFile(String name) {
    return '已备份：$name';
  }

  @override
  String get backupFailedRetry => '备份操作失败，请稍后再试';

  @override
  String get backupVerifyFailed => '备份写入后校验未通过（文件可能已损坏），请重试或更换备份目录';

  @override
  String get pickBackupFrequency => '选择自动备份频率';

  @override
  String get backupIntervalTitle => '每隔多久备份一次';

  @override
  String get retentionTitle => '保留最近几份备份';

  @override
  String get encryptedSuffix => '（已加密）';

  @override
  String exportedTo(String hint) {
    return '已导出本地数据备份$hint，位置：下载目录';
  }

  @override
  String get exportFailed => '导出失败，请稍后再试';

  @override
  String get enterBackupKeyTitle => '输入备份密钥';

  @override
  String get enterBackupKeyMessage => '该备份已加密，请输入导出时设置的密钥。';

  @override
  String get backupKeyLabel => '备份密钥';

  @override
  String get changeKeyTitle => '修改加密密钥';

  @override
  String get setKeyTitle => '设置加密密钥';

  @override
  String get setKeyMessage =>
      '设置后，导出与备份文件会用该密钥加密；导入时需要输入相同密钥。密钥仅存于本机，忘记只能清除后重设。';

  @override
  String get keyMinLabel => '密钥（至少 4 位）';

  @override
  String get keyRepeatLabel => '再次输入密钥';

  @override
  String get keyTooShort => '密钥至少 4 位';

  @override
  String get keyMismatch => '两次输入不一致';

  @override
  String get keySet => '已设置备份加密密钥';

  @override
  String get clearKeyTitle => '清除加密密钥？';

  @override
  String get clearKeyMessage => '清除后新的导出与备份将不再加密。已经用旧密钥加密的备份文件，导入时仍需输入当时的密钥。';

  @override
  String get clearLabel => '清除';

  @override
  String get webdavUrlLabel => '服务器目录地址';

  @override
  String get webdavUserLabel => '账号';

  @override
  String get webdavPassLabel => '密码';

  @override
  String get testingConnection => '正在测试连接...';

  @override
  String get connectionOk => '连接成功';

  @override
  String connectionFailed(String error) {
    return '连接失败：$error';
  }

  @override
  String get testConnection => '测试连接';

  @override
  String get fillServerUrl => '请填写服务器地址';

  @override
  String get webdavSaved => '已保存 WebDAV 配置';

  @override
  String get fabActionTitle => '记一笔按钮';

  @override
  String get fabActionPickerTitle => '记一笔按钮行为';

  @override
  String get fabModeManual => '手动记账';

  @override
  String get fabModeAi => 'AI 记账';

  @override
  String get fabModeManualTapAiLongPress => '点击手动 · 长按 AI';

  @override
  String get defaultAccountTitle => '默认账户';

  @override
  String get defaultAccountPickerTitle => '默认付款账户';

  @override
  String get defaultAccountNone => '无默认账户';

  @override
  String get defaultAccountNoneHint => '记账时不预选账户';

  @override
  String get setAsDefaultAccount => '设为默认账户';

  @override
  String get setAsDefaultAccountHint => '记账时默认用此账户付款';

  @override
  String get calcIncomplete => '算式不完整';

  @override
  String numberPadMax(String amount) {
    return '最多 $amount';
  }

  @override
  String get aiSettingsTitle => 'AI 设置';

  @override
  String get aiConfigured => '已配置';

  @override
  String get aiNotConfigured => '未配置';

  @override
  String get aiChatTitle => 'AI 财务助理';

  @override
  String get aiChatClearHistory => '清空聊天记录';

  @override
  String get aiChatHistoryLocalOnly => '对话只存本机，不含在备份内';

  @override
  String get aiChatClearMessage => '将删除当前所有对话，无法恢复。';

  @override
  String get aiChatClearConfirm => '清空';

  @override
  String get aiChatThinking => '思考中…';

  @override
  String get aiChatQuerying => '正在查询…';

  @override
  String get aiChatUnconfiguredHint => '先配置 AI，才能开始对话查询账目';

  @override
  String get aiChatGoConfigure => '去配置 AI';

  @override
  String get aiChatEmptyTitle => '问问 AI 你的账目';

  @override
  String get aiChatInputHint => '问问你的账目…';

  @override
  String get aiChatHintTopCategory => '这个月花最多的是哪些分类？';

  @override
  String get aiChatHintLargeExpense => '最近三个月有哪些大额支出？';

  @override
  String get aiChatHintMonthSummary => '本月收支情况怎么样？';

  @override
  String get aiChatNoData => '暂无数据';

  @override
  String get aiChatNoMatchingTx => '无匹配交易';

  @override
  String get aiClearConfig => '清空配置';

  @override
  String get aiClearConfigMessage => '将清空请求地址、API Key 与模型。清空后需重新填写才能使用 AI 功能。';

  @override
  String get aiConfigCleared => '配置已清空';

  @override
  String get aiSettingsIntro =>
      '填写任意 OpenAI 兼容服务的请求地址、API Key 与模型。你的输入只会发送到这里配置的服务，配置只存本机、不进备份。';

  @override
  String get aiBaseUrlLabel => '请求地址（Base URL）';

  @override
  String get aiBaseUrlHint => '如 https://api.openai.com/v1';

  @override
  String get aiApiKeyLabel => 'API Key';

  @override
  String get aiModelLabel => '模型';

  @override
  String get aiModelHint => '如 gpt-4o-mini';

  @override
  String get aiFillAllFields => '请填写请求地址、API Key 与模型';

  @override
  String get aiSettingsSaved => '保存成功';

  @override
  String get aiToolModeTitle => '工具调用协议';

  @override
  String get aiToolModeAuto => '自动（推荐）';

  @override
  String get aiToolModeNative => '原生 Tool Calls';

  @override
  String get aiToolModePrompt => '兼容模式';

  @override
  String get aiToolModeAutoHint => '优先使用原生协议，不支持时自动兼容';

  @override
  String get aiToolModeNativeHint => '强制使用结构化 Tool Calls';

  @override
  String get aiToolModePromptHint => '用于不支持原生工具调用的模型或中转服务';

  @override
  String get aiDetectCapabilities => '检测能力';

  @override
  String get aiDetectingCapabilities => '正在检测连接、流式输出与 Tool Calls…';

  @override
  String get aiConnectionReady => '连接正常';

  @override
  String get aiStreamingReady => '流式输出正常';

  @override
  String get aiNativeToolsSupported => '原生 Tool Calls：支持';

  @override
  String get aiNativeToolsUnsupported => '原生 Tool Calls：不支持，将使用兼容模式';

  @override
  String get aiActualProtocolNative => '实际协议：原生 Tool Calls';

  @override
  String get aiActualProtocolPrompt => '实际协议：兼容模式';

  @override
  String get aiActualProtocolAuto => '实际协议：自动检测';

  @override
  String get aiCapabilityProbeNotice => '能力检测会发起少量测试请求，但不会发送任何账目数据。';

  @override
  String get aiStepRunning => '调用中';

  @override
  String get aiStepSucceeded => '完成';

  @override
  String get aiStepFailed => '失败';

  @override
  String get aiStepRetrying => '重试中';

  @override
  String get aiToolSummary => '查询收支汇总';

  @override
  String get aiToolCategoryRanking => '查询分类排行';

  @override
  String get aiToolTagRanking => '查询标签排行';

  @override
  String get aiToolQueryTransactions => '查询交易明细';

  @override
  String get aiToolLargestTransactions => '查询大额交易';

  @override
  String get aiToolTrend => '查询收支趋势';

  @override
  String get aiToolCompare => '查询环比同比';

  @override
  String get aiToolAccountsOverview => '查询账户余额';

  @override
  String get aiToolNetWorth => '查询净资产';

  @override
  String get aiToolCreditCardBill => '查询信用卡账单';

  @override
  String get aiToolBudgetStatus => '查询预算执行';

  @override
  String get aiToolUnknown => '调用只读工具';

  @override
  String get aiAgentRetryTitle => '正在重新连接';

  @override
  String get aiAgentRetryNetwork => '连接中断，正在安全重试';

  @override
  String get aiAgentRetryProtocol => '端点不支持原生 Tool Calls，正在切换兼容模式';

  @override
  String get aiAgentRetryResource => '服务暂时繁忙，正在重试';

  @override
  String aiStepKeyword(String keyword) {
    return '关键词“$keyword”';
  }

  @override
  String aiStepLimit(int count) {
    return '最多 $count 条';
  }

  @override
  String aiStepTransactionsFound(int count) {
    return '找到 $count 笔交易';
  }

  @override
  String aiStepItemsFound(int count) {
    return '得到 $count 项结果';
  }

  @override
  String get aiStepDataReady => '数据已准备';

  @override
  String get aiRangeLastMonth => '上月';

  @override
  String get aiRangeThisYear => '今年';

  @override
  String get aiRangeLastYear => '去年';

  @override
  String get aiRangeLast7Days => '最近 7 天';

  @override
  String get aiRangeLast30Days => '最近 30 天';

  @override
  String get aiRangeLast3Months => '最近 3 个月';

  @override
  String get aiRangeLast6Months => '最近 6 个月';

  @override
  String get aiRangeLast12Months => '最近 12 个月';

  @override
  String get aiTypeExpense => '支出';

  @override
  String get aiTypeIncome => '收入';

  @override
  String get aiTypeTransfer => '转账';

  @override
  String get aiRetryAnswer => '重新回答';

  @override
  String get aiPrivacyNotice =>
      'AI 功能会把你输入的文字，以及回答问题所需的只读账目查询摘要发送到你配置的第三方服务；配置和完整账目仍只存本机。';

  @override
  String get aiOptionalNotice => 'AI 是可选功能：不配置也能正常记账、看报表和备份。';

  @override
  String get aiEntryTitle => 'AI 记账';

  @override
  String get aiEntryInputHint => '用一句话描述，例如「昨天打车 32」';

  @override
  String get aiEntryParse => '解析';

  @override
  String get aiEntryParsing => '正在解析…';

  @override
  String get aiEntryEmptyInput => '请先输入一句话';

  @override
  String get aiEntryNotConfiguredTitle => '尚未配置 AI';

  @override
  String get aiEntryNotConfiguredBody =>
      '请先在「我的 → 设置 → AI 设置」中填写请求地址、API Key 与模型。';

  @override
  String get aiEntryGoToSettings => '去设置';

  @override
  String get aiEntryReviewHint => '已由 AI 解析为草稿，确认或修改后保存';

  @override
  String get aiEntryNoResult => 'AI 未返回可识别的结果，请换种说法再试';

  @override
  String get aiEntryNoAmount => '未能识别金额，请在描述中说明金额，例如「打车 32」';

  @override
  String get aiWarningCategoryUnmatched => '分类未匹配，已用默认分类，请确认';

  @override
  String get aiWarningAccountUnmatched => '账户未匹配，已置为无账户，请确认';

  @override
  String get aiWarningCurrencyUnmatched => '币种未识别，已回退到账户币种或本位币，请确认';

  @override
  String get screenshotEntryButton => '截图识账';

  @override
  String get screenshotEntryUnsupported => '当前设备不支持图片文字识别';

  @override
  String get screenshotEntryNoText => '没有从图片里识别到文字，请换一张更清晰的截图';

  @override
  String get captureEntryRecognizing => '正在识别账单内容…';

  @override
  String get captureEntryNoTransaction => '没有识别到交易，请确认内容是账单截图或账单文本';

  @override
  String get captureEntryFailedTitle => '识别失败';

  @override
  String get captureEntryPrivacyNotice =>
      '识别在本机完成，图片不会上传；识别出的文字会发送到你配置的 AI 服务解析。';

  @override
  String get uploadingWebdav => '正在上传到 WebDAV...';

  @override
  String uploadedFile(String name) {
    return '已上传：$name';
  }

  @override
  String uploadFailed(String error) {
    return '上传失败：$error';
  }

  @override
  String readFailed(String error) {
    return '读取失败：$error';
  }

  @override
  String get noWebdavBackups => 'WebDAV 上没有找到备份文件';

  @override
  String get chooseRestoreBackup => '选择要恢复的备份';

  @override
  String get restoreFromThisTitle => '从此备份恢复？';

  @override
  String restoreFromThisMessage(String name) {
    return '将用「$name」替换当前本地数据，建议先备份当前数据。';
  }

  @override
  String get restoreLabel => '恢复';

  @override
  String get restoredFromWebdav => '已从 WebDAV 恢复数据';

  @override
  String get restoreFailedFormat => '恢复失败：备份文件格式不正确';

  @override
  String restoreFailedError(String error) {
    return '恢复失败：$error';
  }

  @override
  String get clearWebdavTitle => '清除 WebDAV 配置？';

  @override
  String get clearWebdavMessage => '清除后将停止自动上传，服务器上已有的备份文件不会被删除。';

  @override
  String get csvTemplateSaved => '已保存 CSV 模板，位置：下载目录';

  @override
  String get csvTemplateSaveFailed => '保存模板失败，请稍后再试';

  @override
  String get exportTransactionsCsv => '导出交易 CSV';

  @override
  String get transactionsCsvExported => '已导出交易 CSV，位置：下载目录';

  @override
  String get transactionsCsvExportFailed => '导出交易 CSV 失败，请稍后再试';

  @override
  String get chooseFile => '选择文件';

  @override
  String importedEntries(int count) {
    return '已导入 $count 笔交易';
  }

  @override
  String skippedRows(int count) {
    return '，$count 行跳过';
  }

  @override
  String importFailedWithMessage(String message) {
    return '导入失败：$message';
  }

  @override
  String get importFailedCheckFile => '导入失败，请检查文件后重试';

  @override
  String lineError(int line, String message) {
    return '第 $line 行：$message';
  }

  @override
  String moreLines(int count) {
    return '\n… 其余 $count 行';
  }

  @override
  String importDoneTitle(int count) {
    return '导入完成（成功 $count 笔）';
  }

  @override
  String get importNothingTitle => '没有导入任何交易';

  @override
  String get allImported => '全部导入成功。';

  @override
  String skippedFollowing(String lines) {
    return '以下行被跳过：\n$lines';
  }

  @override
  String get gotIt => '知道了';

  @override
  String get importPreviewTitle => '导入预览';

  @override
  String importPreviewTargetBook(String book) {
    return '导入到「$book」';
  }

  @override
  String ledgerBookSwitched(String book) {
    return '已切换到「$book」';
  }

  @override
  String get importPreviewHint => '点按可排除 / 恢复某笔，长按可编辑';

  @override
  String importPreviewSelectedOf(int selected, int total) {
    return '将导入 $selected / $total 笔';
  }

  @override
  String importPreviewNewAccounts(int count) {
    return '新建账户 $count';
  }

  @override
  String importPreviewNewCategories(int count) {
    return '新建分类 $count';
  }

  @override
  String importPreviewSkipped(int count) {
    return '$count 行无法解析';
  }

  @override
  String get importPreviewSkippedTitle => '已跳过的行';

  @override
  String get importPreviewSelectAll => '全选';

  @override
  String get importPreviewDeselectAll => '全不选';

  @override
  String importPreviewConfirm(int count) {
    return '确认导入（$count）';
  }

  @override
  String importPreviewConfirmAccountsOnly(int count) {
    return '确认导入（$count 个账户）';
  }

  @override
  String get importPreviewNothingSelected => '没有勾选任何可导入的内容';

  @override
  String get importPreviewNothingToImport => '没有可导入的数据';

  @override
  String importedAccounts(int count) {
    return '已导入 $count 个账户';
  }

  @override
  String get importAccountMapping => '导入账户';

  @override
  String get importCategoryMapping => '导入分类';

  @override
  String get importTagMapping => '导入标签';

  @override
  String mappingSummary(int newCount, int mappedCount) {
    return '新建 $newCount · 映射 $mappedCount';
  }

  @override
  String get mappingRowNew => '新建';

  @override
  String mappingRowRenamed(String name) {
    return '新建 · 改名为「$name」';
  }

  @override
  String mappingRowMapped(String name) {
    return '映射到「$name」';
  }

  @override
  String mappingAccountSheetTitle(String name) {
    return '账户「$name」';
  }

  @override
  String mappingCategorySheetTitle(String name) {
    return '分类「$name」';
  }

  @override
  String mappingTagSheetTitle(String name) {
    return '标签「$name」';
  }

  @override
  String get mappingKeepNewAccount => '新建此账户';

  @override
  String get mappingKeepNewCategory => '新建此分类';

  @override
  String get mappingKeepNewTag => '新建此标签';

  @override
  String get mappingMapToExistingAccount => '映射到现有账户';

  @override
  String get mappingMapToExistingCategory => '映射到现有分类';

  @override
  String get mappingMapToExistingTag => '映射到现有标签';

  @override
  String get mappingRenameAccount => '重命名新账户';

  @override
  String get mappingRenameCategory => '重命名新分类';

  @override
  String get mappingRenameTag => '重命名新标签';

  @override
  String get mappingRenameTooltip => '重命名';

  @override
  String get mappingNewNameLabel => '新名称';

  @override
  String get importLocalTitle => '导入本地备份？';

  @override
  String get importLocalMessage => '导入会替换当前本地交易、账户、账本、预算、个人信息和设置。建议先导出当前数据。';

  @override
  String get importedLocal => '已导入本地数据';

  @override
  String get resetAllTitle => '初始化所有数据？';

  @override
  String get resetAllMessage => '这会删除本地交易、账户、账本、预算、个人信息和主题偏好，操作无法恢复。';

  @override
  String get continueLabel => '继续';

  @override
  String get resetConfirmTitle => '再次确认初始化';

  @override
  String get resetConfirmMessage => '确认后会立即清空所有本地数据，并恢复默认状态。此操作不能撤销。';

  @override
  String get resetConfirmAction => '确认初始化';

  @override
  String get currentVersion => '当前版本';

  @override
  String get latestVersion => '最新版本';

  @override
  String get checkingLabel => '检查中...';

  @override
  String get queryingGithub => '正在查询 GitHub Release...';

  @override
  String get updateCheckFailed => '检查更新失败，请稍后再试。';

  @override
  String downloadingPercent(int percent) {
    return '下载中 $percent%';
  }

  @override
  String get downloadingLabel => '正在下载...';

  @override
  String get closeLabel => '关闭';

  @override
  String get retryLabel => '重试';

  @override
  String get downloadingShort => '下载中';

  @override
  String get continueDownload => '继续下载';

  @override
  String downloadPausedPercent(int percent) {
    return '已保留 $percent% · 等待继续';
  }

  @override
  String get downloadNewVersion => '下载新版本';

  @override
  String get installNow => '立即安装';

  @override
  String get includePrereleaseLabel => '包含预发布版本（Beta）';

  @override
  String get prereleaseNoticeInline => '这是预发布（测试）版本，可能存在不稳定或缺陷。';

  @override
  String get prereleaseWarningTitle => '下载预发布版本？';

  @override
  String get prereleaseWarningMessage =>
      '预发布版本可能存在不稳定、功能缺陷或数据异常等问题，建议仅在了解风险时使用。确定继续下载并安装吗？';

  @override
  String get prereleaseDownloadAnyway => '仍要下载';

  @override
  String get backupFreqManual => '仅手动';

  @override
  String get backupFreqOnOpen => '每次打开应用';

  @override
  String get backupFreqOnEntry => '每次记账后';

  @override
  String get backupFreqEveryN => '每隔一段时间';

  @override
  String patternTooShort(int count) {
    return '至少连接 $count 个点';
  }

  @override
  String get bioUnlockReason => '验证生物识别以解锁 Veri Fin';

  @override
  String get verifyFailedRetry => '验证失败，请重试';

  @override
  String get enterPassword => '输入密码';

  @override
  String get drawPatternUnlock => '请绘制图案解锁';

  @override
  String get enterPinUnlock => '请输入 6 位数字密码解锁';

  @override
  String get bioUnlock => '生物解锁';

  @override
  String get patternMismatch => '两次图案不一致，请重新绘制';

  @override
  String get pinMismatch => '两次输入不一致，请重新设置';

  @override
  String get drawAgainConfirm => '再次绘制以确认';

  @override
  String get drawPatternHint => '绘制解锁图案（至少 4 个点）';

  @override
  String get enterAgainConfirm => '再次输入以确认';

  @override
  String get setPinHint => '设置 6 位数字密码';

  @override
  String get setPatternTitle => '设置图案';

  @override
  String get setPinTitle => '设置密码';

  @override
  String get verifyPasswordTitle => '验证密码';

  @override
  String get drawCurrentPattern => '请绘制当前解锁图案';

  @override
  String get enterCurrentPin => '请输入当前 6 位数字密码';

  @override
  String get appLockSubtitle => '启动和回到前台时校验';

  @override
  String get lockMethodAndPassword => '锁定方式与密码';

  @override
  String get appLockHelp =>
      '支持 6 位数字密码或 3×3 图案。密钥仅以加盐哈希保存在本机，不会上传，也无法找回；忘记时可在锁屏页选择「忘记密码」并重置所有本地数据后重新设置。生物解锁调用系统生物识别（指纹 / 人脸，以设备支持为准），本应用不保存任何生物特征数据；系统生物信息变化后需重新验证。';

  @override
  String get appLockForgot => '忘记密码？';

  @override
  String get appLockDisableFailed => '关闭应用锁失败，请重试。';

  @override
  String get bioEnableReason => '验证生物识别以开启生物解锁';

  @override
  String get bioNotPassed => '生物识别未通过，未开启';

  @override
  String get closeAppLockTitle => '关闭应用锁';

  @override
  String get changeAppLockTitle => '修改应用锁';

  @override
  String get appLockUpdated => '应用锁已更新';

  @override
  String get pinSubtitle => '6 位数字';

  @override
  String get patternSubtitle => '3×3 连线图案';

  @override
  String get lockKindPin => '数字密码';

  @override
  String get lockKindPattern => '图案密码';

  @override
  String get bioSignInTitle => '生物解锁';

  @override
  String get bioHint => '验证身份';

  @override
  String get bioNotRecognized => '未能识别，请重试';

  @override
  String get bioRequiredTitle => '需要生物识别';

  @override
  String get bioSuccess => '验证成功';

  @override
  String get bioSetupDescription => '请在系统设置中录入生物识别';

  @override
  String get bioGoToSettings => '前往设置';

  @override
  String get bioGoToSettingsDesc => '尚未录入生物识别，请在系统设置中添加';

  @override
  String get widgetTodayExpense => '今日支出';

  @override
  String get widgetBudgetAvailable => '本月可用预算';

  @override
  String get widgetRefreshRequired => '打开应用刷新';

  @override
  String get widgetBudgetOverspent => '本月已超支';

  @override
  String get widgetNetWorth => '资产总额';

  @override
  String get widgetGalleryTitle => '桌面小组件';

  @override
  String get widgetGallerySubtitle => '查看 VeriFin 提供的固定组件样式';

  @override
  String get widgetGalleryShort => '模板预览';

  @override
  String get widgetAddToHome => '添加到桌面';

  @override
  String get widgetPinRequested => '已发起添加，请在系统弹窗中确认';

  @override
  String get widgetPinUnsupported => '当前桌面不支持一键添加，请按下方说明手动添加';

  @override
  String get widgetHowToAddTitle => '如何手动添加';

  @override
  String get widgetHowToAddDesc =>
      '长按桌面空白处 → 选择「小组件」→ 找到 Veri Fin → 拖动想要的小组件到桌面。';

  @override
  String get widgetQuickEntryName => '今日支出 + 记一笔';

  @override
  String get widgetQuickEntryDesc => '查看今日支出，点按快速记一笔';

  @override
  String get widgetBudgetName => '本月可用预算';

  @override
  String get widgetBudgetDesc => '当前账本本月还能花多少';

  @override
  String get widgetNetWorthName => '资产总额';

  @override
  String get widgetNetWorthDesc => '所有可见账户余额合计';

  @override
  String get widgetTrendName => '收支趋势';

  @override
  String get widgetTrendDesc => '查看最近一段时间的收支变化';

  @override
  String get widgetConfigure => '配置';

  @override
  String get widgetMetricTodayExpense => '今日支出';

  @override
  String get widgetMetricPeriodExpense => '本期支出';

  @override
  String get widgetMetricPeriodIncome => '本期收入';

  @override
  String get widgetMetricBudgetRemaining => '剩余预算';

  @override
  String get widgetMetricBudgetUsed => '已用预算';

  @override
  String get widgetMetricBudgetRate => '预算使用率';

  @override
  String get widgetMetricNetWorth => '净资产';

  @override
  String get widgetMetricTotalAssets => '总资产';

  @override
  String get widgetMetricTotalLiabilities => '总负债';

  @override
  String get widgetMetricBalance => '账户余额';

  @override
  String get widgetMetricTransactionCount => '交易笔数';

  @override
  String get widgetMetricSavingsRate => '储蓄率';

  @override
  String get widgetNoChart => '不显示图表';

  @override
  String get widgetChartExpense => '支出趋势';

  @override
  String get widgetChartIncome => '收入趋势';

  @override
  String get widgetChartNet => '结余趋势';

  @override
  String get widgetChartBudgetUsage => '预算消耗';

  @override
  String get widgetChartNetWorth => '净资产趋势';

  @override
  String get widgetRange7d => '最近 7 天';

  @override
  String get widgetRange30d => '最近 30 天';

  @override
  String get widgetRange90d => '最近 90 天';

  @override
  String get widgetRangeCycle => '当前预算周期';

  @override
  String get widgetRangeYear => '本年度';

  @override
  String get widgetCurrentBook => '当前账本';

  @override
  String get widgetConfigTitle => '配置小组件';

  @override
  String get widgetSaveConfig => '保存';

  @override
  String get widgetTemplate => '组件模板';

  @override
  String get widgetBook => '账本';

  @override
  String get widgetPrimaryMetric => '主指标';

  @override
  String get widgetChart => '图表';

  @override
  String get widgetDateRange => '日期范围';

  @override
  String get widgetHideAmounts => '隐藏金额，仅显示趋势';

  @override
  String get widgetConfigSaved => '小组件配置已保存';

  @override
  String get myWidgetsTitle => '我的小组件';

  @override
  String get myWidgetsSubtitle => '创建并管理你的桌面财务卡片';

  @override
  String get widgetCreateNew => '创建小组件';

  @override
  String get widgetEmpty => '还没有保存的小组件';

  @override
  String get widgetEmptyHint => '点击右上角加号，创建你的第一个财务小组件';

  @override
  String get widgetTemplatesSection => '基础模板';

  @override
  String get widgetTemplateCreate => '基于模板创建';

  @override
  String get widgetEdit => '编辑';

  @override
  String get widgetDuplicate => '复制';

  @override
  String get widgetDelete => '删除';

  @override
  String get widgetAddSaved => '添加到桌面';

  @override
  String get widgetName => '小组件名称';

  @override
  String get widgetSize => '桌面尺寸';

  @override
  String get widgetBackground => '背景';

  @override
  String get widgetThemeBackground => '主题背景';

  @override
  String get widgetSolidBackground => '纯色背景';

  @override
  String get widgetPhotoBackground => '本地图片';

  @override
  String get widgetPickPhoto => '选择图片';

  @override
  String get widgetSaveDesign => '保存到我的小组件';

  @override
  String get widgetDesignSaved => '已保存到我的小组件';

  @override
  String get widgetDesignDeleted => '小组件已删除';

  @override
  String get widgetDesignNameDefault => '我的财务卡片';

  @override
  String get widgetPreview => '预览';

  @override
  String get widgetSecondaryMetric => '辅助指标';

  @override
  String get widgetNoSecondaryMetric => '不显示辅助指标';

  @override
  String get widgetTapAction => '点击后打开';

  @override
  String get widgetActionApp => '打开应用';

  @override
  String get widgetActionEntry => '快速记账';

  @override
  String get widgetActionBudget => '预算';

  @override
  String get widgetActionTrend => '统计分析';

  @override
  String get widgetActionAssets => '资产';

  @override
  String get widgetActionProfile => '我的';

  @override
  String get reminderNotifBody => '别忘了记录今天的收支～';

  @override
  String get reminderChannelDesc => '每日记账提醒通知';

  @override
  String get reminderFinancialChannelTitle => '账单与预算提醒';

  @override
  String get reminderFinancialChannelDescription => '信用账户账单日、还款日和账期预算提醒';

  @override
  String get reminderTestButton => '发送测试通知';

  @override
  String get reminderDelayedTestButton => '1 分钟后测试提醒';

  @override
  String get reminderDelayedTestTitle => '账单与预算提醒测试';

  @override
  String get reminderDelayedTestScheduled => '已安排 1 分钟后的测试提醒，可以返回桌面或锁屏等待。';

  @override
  String get reminderDelayedTestInexact => '已安排约 1 分钟后的测试提醒，系统可能延迟发送。';

  @override
  String get reminderDelayedTestFailed => '未能安排测试提醒。请确认系统已开启「账单与预算提醒」通知后重试。';

  @override
  String get reminderTestBody => '这是一条测试通知——能看到它就说明通知功能正常。';

  @override
  String get reminderTestSent =>
      '已发送测试通知，请下拉通知栏查看。若收不到每日提醒，多为系统后台限制：请在系统设置里为本应用允许通知，并加入省电 / 自启动白名单。';

  @override
  String get backupFileTypeLabel => '备份文件';

  @override
  String get cropAdjustHint => '调整图片位置';

  @override
  String get cropDone => '完成裁剪';

  @override
  String get zoomLabel => '缩放';

  @override
  String get horizontalLabel => '水平';

  @override
  String get verticalLabel => '垂直';

  @override
  String get resetLabel => '重置';

  @override
  String get saveFailed => '保存失败，请重试';

  @override
  String get appLog => '软件日志';

  @override
  String get appLogSubtitle => '记录错误与关键事件，反馈问题时可复制发给开发者';

  @override
  String get appLogEmpty => '暂无日志记录';

  @override
  String get appLogCopyAll => '复制全部';

  @override
  String get appLogCopied => '已复制到剪贴板';

  @override
  String get appLogClear => '清空日志';

  @override
  String get appLogClearConfirm => '确定要清空全部日志吗？';

  @override
  String appLogCount(int count) {
    return '共 $count 条记录';
  }

  @override
  String get cleartextWarnTitle => '明文传输风险';

  @override
  String get cleartextWarnBody =>
      '该地址使用未加密的 http，你的密钥/账号密码会以明文发送，可能被同一网络或链路上的第三方窃取。仅在你信任该网络（如本地/自建服务）时继续。';

  @override
  String get cleartextWarnContinue => '仍要保存';

  @override
  String get reminderPermissionDenied => '通知权限被拒，提醒将不会显示。请在系统设置中允许通知后重试。';

  @override
  String get backingUp => '备份中…';

  @override
  String get aiErrNotConfigured => 'AI 未配置：请先填写请求地址、API Key 与模型';

  @override
  String get aiErrNotSupported => '当前平台不支持 AI 请求';

  @override
  String get aiErrTimeout => '请求超时，请检查网络或稍后重试';

  @override
  String get aiErrNetwork => '无法连接到服务器';

  @override
  String get aiErrTls => 'TLS 握手失败，请检查请求地址是否为 https';

  @override
  String get aiErrBadUrl => '请求地址无效，请检查基础地址格式';

  @override
  String get aiErrAuthFailed => 'API Key 无效或无权访问，请检查密钥';

  @override
  String get aiErrNotFound => '接口不存在，请检查请求地址与模型名';

  @override
  String get aiErrRateLimited => '请求过于频繁或额度不足';

  @override
  String get aiErrServer => '服务器返回错误';

  @override
  String get aiErrBadResponse => '无法解析服务器响应';

  @override
  String get aiErrUpstream => '服务器返回错误';

  @override
  String get aiErrUnknown => '请求失败';

  @override
  String get budgetTitle => '预算';

  @override
  String budgetInheritChip(String amount) {
    return '沿用默认 $amount';
  }

  @override
  String get budgetOverrideScopeMonth => '本月';

  @override
  String get budgetOverrideScopePeriod => '本期';

  @override
  String budgetOverrideChip(String scope) {
    return '$scope单独设置 · 点此调整';
  }

  @override
  String budgetSetChip(String scope) {
    return '点此设置$scope预算';
  }

  @override
  String get budgetSettingsSectionOverall => '总预算与周期';

  @override
  String get budgetSettingsSectionCategory => '分类默认预算';

  @override
  String get defaultMonthlyBudgetTitle => '默认月预算';

  @override
  String get defaultMonthlyBudgetDesc => '每月自动沿用，可在各月单独调整';

  @override
  String get setDefaultMonthlyBudgetTitle => '设置默认月预算';

  @override
  String get defaultCategoryBudgetTitle => '默认分类预算';

  @override
  String get defaultCategoryBudgetDesc => '设一次每月自动沿用；点分类设置默认额度';

  @override
  String setDefaultCategoryBudgetTitle(String category) {
    return '设置$category默认预算';
  }

  @override
  String get budgetClearAction => '清空预算';

  @override
  String budgetOverrideSheetTitle(String subject, String period) {
    return '$subject · $period';
  }

  @override
  String budgetOverrideSetAmount(String scope) {
    return '单独设置$scope额度';
  }

  @override
  String budgetOverrideAdjustAmount(String scope) {
    return '调整$scope额度';
  }

  @override
  String budgetOverrideRestore(String amount) {
    return '恢复默认（沿用 $amount）';
  }

  @override
  String budgetOverrideClear(String scope) {
    return '清除$scope单独设置';
  }

  @override
  String budgetOverrideAmountTitle(String scope) {
    return '设置$scope预算';
  }

  @override
  String get budgetCycleNotSet => '未设置';

  @override
  String get commonClear => '清除';

  @override
  String get currencySearchHint => '搜索代码、名称或符号';

  @override
  String get currencySearchEmpty => '没有找到货币';

  @override
  String get currencySearchEmptyDesc => '请尝试输入 ISO 代码或其他名称。';

  @override
  String currencyPickerMeta(String symbol, int digits) {
    return '符号 $symbol · $digits 位小数';
  }

  @override
  String get ledgerBaseCurrency => '账本本位币';

  @override
  String get ledgerBaseCurrencyDesc => '预算、统计和总资产将统一以此货币展示。';

  @override
  String get selectBaseCurrency => '选择账本本位币';

  @override
  String get selectAccountCurrency => '选择账户币种';

  @override
  String get selectRateCurrency => '选择要维护汇率的货币';

  @override
  String get ledgerCurrencyLocked => '这个账本已有财务数据，本位币已锁定。如需其他本位币，请新建账本。';

  @override
  String get ledgerCurrencyLockedShort => '已有财务数据，已锁定';

  @override
  String get ledgerCurrencyChangeTitle => '更改本位币？';

  @override
  String ledgerCurrencyChangeMessage(String code, String name) {
    return '空账本将改用 $code（$name）；现有零余额账户也会一并改为该币种。';
  }

  @override
  String get legacyCurrencySetupTitle => '确认现有金额的币种';

  @override
  String get legacyCurrencySetupDesc =>
      '这是升级前创建的账本。请先确认现有数字原本代表哪种货币，确认后才能添加外币账户和汇率。';

  @override
  String get legacyCurrencyStart => '开始确认';

  @override
  String legacyCurrencyConfirmCurrent(String code) {
    return '现有金额就是 $code';
  }

  @override
  String get legacyCurrencyChooseAnother => '现有金额其实是其他币种';

  @override
  String legacyCurrencyConfirmTitle(String code) {
    return '把现有金额解释为 $code？';
  }

  @override
  String legacyCurrencyConfirmMessage(
    int accounts,
    int entries,
    int rules,
    int budgets,
    String code,
  ) {
    return '将更新 $accounts 个账户、$entries 笔交易、$rules 条周期规则和 $budgets 项预算设置。所有数值保持不变，只把币种标签解释为 $code；确认后不可再次重解释。';
  }

  @override
  String get legacyCurrencyApply => '确认并应用';

  @override
  String legacyCurrencySaved(String code) {
    return '已将现有金额解释为 $code';
  }

  @override
  String accountBalanceCurrencyLabel(String code) {
    return '初始余额（$code）';
  }

  @override
  String get accountCurrencyLocked => '账户已有余额、信用额度或交易记录，币种已锁定。';

  @override
  String get entryCurrencyLockedByRefund => '交易已有退款，原币不可修改。请先处理关联退款。';

  @override
  String get entrySaveValidationFailed => '交易金额、币种或关联数据不完整，请检查后重试。';

  @override
  String get importValidationFailed => '导入数据的金额、币种或关联关系不完整，未写入任何账目。';

  @override
  String entryConversionRateTrace(String date, String status) {
    return '使用 $date 生效的本地汇率$status';
  }

  @override
  String assetValuationRateTrace(String date, String status) {
    return '资产估值最旧汇率：$date$status';
  }

  @override
  String homeRecurringRatePending(int count) {
    return '$count 条周期记账等待汇率';
  }

  @override
  String homeRecurringRatePendingDesc(String codes) {
    return '缺少 $codes，点按前往处理';
  }

  @override
  String balanceAdjustMissingRate(String code) {
    return '缺少 $code 对本位币的有效汇率，无法生成余额调整交易。';
  }

  @override
  String get currencyRatesTitle => '货币与汇率';

  @override
  String get currencyRatesHelpTitle => '汇率说明';

  @override
  String get currencyRatesOfflineDesc =>
      '汇率保存在本机，可手动维护或启用 Frankfurter 每日更新。已填写折算金额的交易按保存值统计；其余按最新汇率统计，资产负债也按最新汇率估值。';

  @override
  String get exchangeRateCurrencies => '外币汇率';

  @override
  String get exchangeRateAdd => '添加汇率';

  @override
  String get exchangeRateEmpty => '还没有外币汇率';

  @override
  String get exchangeRateEmptyDesc => '添加外币后，按日期维护它对账本本位币的汇率。';

  @override
  String exchangeRateEquation(String currency, String rate, String base) {
    return '1 $currency = $rate $base';
  }

  @override
  String get exchangeRateNotSet => '尚未设置汇率';

  @override
  String get creditRepayMissingRateHint =>
      '尚未设置汇率：可直接点上面的「转出金额」填入银行实际扣款金额，也可以先维护汇率。';

  @override
  String exchangeRateDateAndStatus(String date, String status) {
    return '$date · $status';
  }

  @override
  String get exchangeRateStale => '可能已过期';

  @override
  String get exchangeRateSourceManual => '手动维护';

  @override
  String get exchangeRateSourceImported => '导入';

  @override
  String exchangeRateHistory(String currency) {
    return '$currency 汇率历史';
  }

  @override
  String exchangeRateAgainst(String base) {
    return '相对 $base';
  }

  @override
  String get exchangeRateHistoryEmpty => '还没有历史记录';

  @override
  String get exchangeRateHistoryEmptyDesc => '点击右上角加号添加第一条生效汇率。';

  @override
  String get exchangeRateDeleteTitle => '删除这条汇率？';

  @override
  String get exchangeRateDeleteMessage => '已保存交易不会改变，但资产估值或待生成的周期交易之后可能缺少汇率。';

  @override
  String get exchangeRateEffectiveDate => '选择汇率生效日期';

  @override
  String exchangeRateInputTitle(String currency, String base) {
    return '1 $currency 等于多少 $base';
  }

  @override
  String get exchangeRateSaved => '汇率已保存';

  @override
  String get entryCurrencyLabel => '交易币种';

  @override
  String get entryCurrencyPickTitle => '选择交易币种';

  @override
  String get entryOriginalAmountLabel => '原币金额';

  @override
  String get entryAccountAmountExpense => '账户实际扣款';

  @override
  String get entryAccountAmountIncome => '账户实际入账';

  @override
  String get entryLedgerAmountLabel => '计入账本';

  @override
  String get entryTransferOutAmount => '转出金额';

  @override
  String get entryTransferInAmount => '转入金额';

  @override
  String get entryRateLabel => '换算汇率';

  @override
  String entryRateEquation(String source, String rate, String target) {
    return '1 $source = $rate $target';
  }

  @override
  String entryRateEditTitle(String source, String target) {
    return '1 $source 等于多少 $target';
  }

  @override
  String entryMissingRate(String currencies) {
    return '缺少 $currencies 的本地汇率，请填写实际金额或先维护汇率';
  }

  @override
  String get entryRememberRate => '记住为当日汇率';

  @override
  String get entryRememberRateHint => '默认关闭；开启后会把本单折算价保存到当前账本的汇率表。';

  @override
  String get entryConversionSummary => '金额摘要';

  @override
  String get entryConversionSourceRateTable =>
      '未填写折算金额的收支在统计时按最新汇率换算；原币和账户实际金额保持不变。';

  @override
  String get entryConversionSourceManual => '已手动填写的折算金额固定用于统计；账户余额仍按实际入账币种计算。';

  @override
  String entryAmountInputTitle(String label, String currency) {
    return '填写 $label（$currency）';
  }

  @override
  String get entryCurrencySaveMissing => '请先补齐跨币种交易所需的实际金额';

  @override
  String get refundAccountAmountLabel => '账户实际到账';

  @override
  String get refundBaseAmountLabel => '本位币冲抵额';

  @override
  String get refundCurrencyLockedHint => '退款原币沿用原支出，不可更改。';

  @override
  String get recurringRatePolicyLabel => '跨币种换算';

  @override
  String get recurringRatePolicyLatest => '每次使用最新本地汇率';

  @override
  String get recurringRatePolicyFixed => '固定当前金额';

  @override
  String get recurringMissingRate => '待补汇率';

  @override
  String recurringMissingRateCount(int count) {
    return '有 $count 条规则因缺少汇率等待补记';
  }

  @override
  String get recurringRetryNow => '立即补记';

  @override
  String recurringGeneratedCount(int count) {
    return '已补记 $count 笔交易';
  }

  @override
  String get recurringGenerateFailed => '补记失败，请重试';

  @override
  String assetValuationMissing(int count) {
    return '有 $count 个账户待设置汇率';
  }

  @override
  String assetValuationMissingDesc(String currencies) {
    return '缺少 $currencies 对本位币的汇率，暂不显示不完整的资产总额。';
  }

  @override
  String get assetTrendMissingRate => '历史资产走势缺少汇率，补齐相应日期的本地汇率后显示。';

  @override
  String get widgetRateMissing => '汇率缺失';

  @override
  String baseCurrencyAmountLabel(String currency) {
    return '本位币 $currency';
  }

  @override
  String get importSaveExchangeRates => '保存导入汇率';

  @override
  String get importSaveExchangeRatesHint => '默认关闭；开启后只保存最终纳入交易使用的当日汇率。';

  @override
  String aiTitleSummary(String range) {
    return '$range · 收支汇总';
  }

  @override
  String aiTitleCategoryRanking(String range, String type) {
    return '$range · $type分类排行';
  }

  @override
  String aiTitleTagRanking(String range, String type) {
    return '$range · $type标签排行';
  }

  @override
  String aiTitleTransactions(int count) {
    return '交易明细（$count 笔）';
  }

  @override
  String aiTitleLargestTransactions(
    String range,
    String extreme,
    String type,
    int count,
  ) {
    return '$range · $extreme$type Top $count';
  }

  @override
  String aiTitleTrend(String range, String type) {
    return '$range · $type趋势';
  }

  @override
  String aiTitleCompare(String label) {
    return '$label · 环比与同比';
  }

  @override
  String get aiTitleCreditCards => '信用卡 / 信用账户';

  @override
  String aiTitleBudgetExecution(String period) {
    return '$period · 预算执行';
  }

  @override
  String get aiStatNet => '净额';

  @override
  String get aiStatSpent => '已花';

  @override
  String get aiStatTotalLiabilities => '总负债';

  @override
  String get aiStatLastYearMonthExpense => '去年同月支出';

  @override
  String get aiStatLastMonthIncome => '上月收入';

  @override
  String get aiStatLastYearMonthIncome => '去年同月收入';

  @override
  String get aiHeaderCurrency => '币种';

  @override
  String get aiHeaderBalance => '余额';

  @override
  String get aiHeaderCurrentDebt => '当前欠款';

  @override
  String get aiExtremeMax => '最大';

  @override
  String get aiExtremeMin => '最小';

  @override
  String get aiGranularityMonthly => '按月';

  @override
  String get aiGranularityDaily => '按天';

  @override
  String get aiOverBudget => '已超支';

  @override
  String get aiNoBudgetAttention => '没有超支或接近上限的分类。';

  @override
  String get aiNoAccounts => '当前账本还没有账户。';

  @override
  String get aiNoCreditAccounts => '当前账本没有信用类账户。';

  @override
  String get aiNoBudgetData => '当前账本没有预算数据。';

  @override
  String get aiNoMatchingTransactions => '没有符合条件的交易。';

  @override
  String get aiNoBaseline => '基期为 0，无法计算比例';

  @override
  String aiMonthYearLabel(int year, int month) {
    return '$year 年 $month 月';
  }

  @override
  String aiBudgetPeriodLabel(int year, int month) {
    return '$year 年 $month 月预算期';
  }

  @override
  String get aiSepSemicolon => '；';

  @override
  String get aiSepComma => '，';

  @override
  String get aiSepEnum => '、';

  @override
  String aiSummaryLine(
    String range,
    String income,
    int incomeCount,
    String expense,
    int expenseCount,
    String net,
  ) {
    return '$range 收入 $income（$incomeCount 笔），支出 $expense（$expenseCount 笔），净额 $net。';
  }

  @override
  String aiRankingRowLine(
    String label,
    String amount,
    String percent,
    int count,
  ) {
    return '$label $amount（$percent%，$count 笔）';
  }

  @override
  String aiNoRecords(String range, String type) {
    return '$range 没有$type记录。';
  }

  @override
  String aiNoTagRecords(String range, String type) {
    return '$range 没有带标签的$type记录。';
  }

  @override
  String aiCategoryRankingSummary(String range, String type, String detail) {
    return '$range $type分类排行：$detail';
  }

  @override
  String aiTagRankingSummary(String range, String type, String detail) {
    return '$range $type标签排行：$detail';
  }

  @override
  String aiFoundTransactions(int count, String detail) {
    return '找到 $count 笔交易：$detail';
  }

  @override
  String aiEntryNote(String note) {
    return '（$note）';
  }

  @override
  String aiLargestSummary(
    String range,
    String extreme,
    int count,
    String type,
    String detail,
  ) {
    return '$range $extreme的 $count 笔$type：$detail';
  }

  @override
  String aiTrendSummary(
    String range,
    String type,
    String granularity,
    int count,
    String total,
    String points,
  ) {
    return '$range $type趋势（$granularity，$count 个点，合计 $total）：$points';
  }

  @override
  String aiCompareSummary(
    String label,
    String expense,
    String expenseMom,
    String expenseYoy,
    String income,
    String incomeMom,
    String incomeYoy,
  ) {
    return '$label 支出 $expense（环比 $expenseMom，同比 $expenseYoy）；收入 $income（环比 $incomeMom，同比 $incomeYoy）。';
  }

  @override
  String aiAccountsSummary(int count, String accounts, String total) {
    return '共 $count 个账户：$accounts。$total。';
  }

  @override
  String aiAssetsTotalLine(String amount) {
    return '计入资产的账户合计 $amount';
  }

  @override
  String aiTotalMissingRateLine(String codes) {
    return '合计因缺汇率无法给出（缺 $codes）';
  }

  @override
  String aiMissingRatesNetWorth(String codes, String page) {
    return '有账户缺少汇率（$codes），无法给出总资产与净资产；请先在「$page」补齐。';
  }

  @override
  String aiNetWorthSummary(String assets, String liabilities, String net) {
    return '总资产 $assets，总负债 $liabilities，净资产 $net。';
  }

  @override
  String aiCardDebtLine(String name, String amount, String currency) {
    return '$name 当前欠款 $amount $currency';
  }

  @override
  String aiCardAvailableLine(String amount) {
    return '，可用额度 $amount';
  }

  @override
  String aiCardBillLine(String amount) {
    return '，本期账单 $amount';
  }

  @override
  String aiCardDueLine(int day, String due) {
    return '，$day 号还款（$due）';
  }

  @override
  String aiBudgetNotSet(String period, String amount) {
    return '$period 还没有设置预算；本期已支出 $amount。';
  }

  @override
  String aiBudgetAttention(String items) {
    return '需要关注：$items。';
  }

  @override
  String aiBudgetAttentionRow(
    String label,
    String spent,
    String budget,
    String status,
  ) {
    return '$label $spent/$budget（$status）';
  }

  @override
  String aiDailyRemainingLine(String amount) {
    return '，剩余日均 $amount';
  }

  @override
  String aiBudgetSummary(
    String period,
    String budget,
    String spent,
    String remaining,
    String daily,
    String attention,
  ) {
    return '$period 预算 $budget，已花 $spent，剩余 $remaining$daily。$attention';
  }

  @override
  String get creditAccountEditTitle => '信用主体设置';

  @override
  String get creditAccountNameLabel => '信用主体名称';

  @override
  String get creditInstitutionLabel => '银行或机构';

  @override
  String get creditAccountParentLabel => '所属信用主体';

  @override
  String get creditAccountCreateNew => '新建信用主体';

  @override
  String get creditAccountSaved => '信用主体已保存';

  @override
  String creditChildAccountsSummary(int count, String currencies) {
    return '$count 个币种子账户 · $currencies';
  }

  @override
  String get creditDueRuleLabel => '还款规则';

  @override
  String get creditDueRuleFixedDay => '次月固定日';

  @override
  String get creditDueRuleDaysAfter => '账单日后若干天';

  @override
  String get creditDaysAfterStatementLabel => '账单日后天数';

  @override
  String creditDaysAfterStatement(int days) {
    return '账单日后 $days 天';
  }

  @override
  String get creditCycleBudgetLabel => '本账期预算';

  @override
  String homeCreditAccountsCount(int count) {
    return '信用账户 · $count 个';
  }

  @override
  String get homeCreditExpand => '查看全部';

  @override
  String get homeCreditCollapse => '收起';

  @override
  String get creditCycleSetupHint => '设置账单日与还款规则后显示账期概览';

  @override
  String creditCycleRange(String start, String end) {
    return '当前账期 $start - $end';
  }

  @override
  String get creditCycleMissingRate => '部分子账户缺少汇率，合计暂不展示';

  @override
  String get creditCycleNetSpending => '本账期净消费';

  @override
  String get creditCycleCurrentDebt => '本账期当前欠款';

  @override
  String get creditCycleTotalDebt => '当前总欠款';

  @override
  String get creditNextStatement => '下次出账';

  @override
  String get creditDueDateLabel => '到期还款';

  @override
  String creditCycleBudgetProgress(String spent, String budget) {
    return '预算 $spent / $budget';
  }

  @override
  String creditCycleBudgetOver(String amount) {
    return '已超 $amount';
  }

  @override
  String get commonRefresh => '刷新';

  @override
  String get commonAdd => '新增';

  @override
  String get autoCaptureTitle => '自动记账与智能识别';

  @override
  String get autoCaptureTileTitle => '自动记账';

  @override
  String get autoCaptureShort => '自动识别';

  @override
  String get autoCaptureSubtitle => '原始事件先保存，确认后再成为正式交易';

  @override
  String autoCapturePendingSummary(int count) {
    return '$count 笔待处理';
  }

  @override
  String get autoCaptureTodayRecognized => '今日识别';

  @override
  String get autoCaptureTodayCaptured => '今日捕获';

  @override
  String get autoCaptureNoCapture => '尚未捕获原始事件';

  @override
  String autoCaptureLastCaptured(String date, String time) {
    return '最近捕获：$date $time';
  }

  @override
  String get autoCapturePostedCount => '自动入账';

  @override
  String get autoCapturePendingCount => '待确认';

  @override
  String get autoCaptureDuplicateCount => '疑似重复';

  @override
  String get autoCaptureUnrecognizedCount => '未识别';

  @override
  String get autoCaptureDiagnosticsTitle => '采集诊断';

  @override
  String get autoCaptureDiagnosticNotificationAccess => '通知使用权';

  @override
  String get autoCaptureDiagnosticListener => '监听服务状态';

  @override
  String get autoCaptureDiagnosticNativeSwitch => '原生采集开关';

  @override
  String get autoCaptureDiagnosticListenAll => '覆盖全部来源';

  @override
  String get autoCaptureDiagnosticNativeQueue => '原生待消费队列';

  @override
  String get autoCaptureDiagnosticAuthorized => '已授权';

  @override
  String get autoCaptureDiagnosticNotAuthorized => '未授权';

  @override
  String get autoCaptureDiagnosticConnected => '已连接';

  @override
  String get autoCaptureDiagnosticDisconnected => '未连接';

  @override
  String get autoCaptureDiagnosticEnabled => '开启';

  @override
  String get autoCaptureDiagnosticDisabled => '关闭';

  @override
  String get autoCaptureDiagnosticUnavailable => '不可用';

  @override
  String autoCaptureDiagnosticQueueCount(int count) {
    return '$count 条';
  }

  @override
  String get autoCaptureDiagnosticReconnect => '尝试重连';

  @override
  String get autoCaptureDiagnosticReconnectFailed =>
      '系统未接受重连请求，请到“通知使用权”中关闭后重新允许 Veri Fin';

  @override
  String get autoCaptureNativeConfigSyncFailed => '设置已保存，但原生采集开关同步失败；请刷新诊断后重试';

  @override
  String get autoCaptureDiagnosticRecentNotification => '最近一次系统通知';

  @override
  String get autoCaptureDiagnosticNoNotification => '尚未收到可诊断的系统通知';

  @override
  String get autoCaptureDiagnosticUnknownSource => '未知来源';

  @override
  String get autoCaptureDiagnosticTextExtraction => '正文提取';

  @override
  String get autoCaptureDiagnosticFinancialFilter => '金融过滤';

  @override
  String get autoCaptureDiagnosticQueueResult => '入队结果';

  @override
  String get autoCaptureDiagnosticOutcome => '处理结果';

  @override
  String get autoCaptureDiagnosticSucceeded => '成功';

  @override
  String get autoCaptureDiagnosticFailed => '失败';

  @override
  String get autoCaptureDiagnosticPassed => '通过';

  @override
  String get autoCaptureDiagnosticRejected => '未通过';

  @override
  String get autoCaptureDiagnosticEnqueued => '成功';

  @override
  String get autoCaptureDiagnosticDuplicate => '已去重';

  @override
  String get autoCaptureDiagnosticNotRun => '未执行';

  @override
  String get autoCaptureDiagnosticOutcomeNativeDisabled => '原生开关关闭';

  @override
  String get autoCaptureDiagnosticOutcomeSourceBlocked => '来源不在监听范围';

  @override
  String get autoCaptureDiagnosticOutcomeTextUnavailable => '标准通知字段没有正文';

  @override
  String get autoCaptureDiagnosticOutcomeFinancialRejected => '缺少数字或交易关键词';

  @override
  String get autoCaptureDiagnosticOutcomeQueued => '已写入原生队列';

  @override
  String get autoCaptureDiagnosticOutcomeDuplicate => '重复通知，未重复入队';

  @override
  String get autoCaptureDiagnosticOutcomeQueueWriteFailed => '原生队列保存失败';

  @override
  String get autoCaptureSourcesTitle => '采集与安全边界';

  @override
  String get autoCaptureNotificationTitle => '支付通知监听';

  @override
  String get autoCaptureNotificationDesc => '监听已选支付来源；通知先保存为原始事件';

  @override
  String get autoCaptureNotificationPermissionNeeded => '需要在系统“通知使用权”中授权';

  @override
  String get autoCaptureSmsTitle => '消费短信补充';

  @override
  String get autoCaptureSmsDesc => '可选，仅接收开启后的新短信，不读取历史短信';

  @override
  String get autoCaptureSmsUnavailable =>
      'Google Play 渠道不包含短信权限，请使用通知监听或 GitHub 版本';

  @override
  String get autoCaptureSmsPermissionDenied => '未获得短信权限，短信补充保持关闭';

  @override
  String get autoCaptureAppSourcesTitle => '通知来源与账户类型';

  @override
  String get autoCaptureAppSourcesDesc => '选择允许或排除的 APP，并设置识别使用的账户类型。';

  @override
  String get autoCaptureAllowedMode => '仅识别所选 APP';

  @override
  String get autoCaptureExcludedMode => '识别全部，排除所选 APP';

  @override
  String get autoCaptureAllowedModeHint => '勾选允许识别的 APP。未选择任何 APP 时，不识别通知。';

  @override
  String get autoCaptureExcludedModeHint => '勾选不参与识别的 APP。其余通知仍需通过交易内容筛选。';

  @override
  String get autoCaptureAccountTypeHint =>
      '账户类型仅用于当前账本内匹配。多个同类账户需要账户名或卡尾号等信息，无法唯一匹配时保留待复核。';

  @override
  String get autoCaptureAppsSearch => '搜索应用名称或包名';

  @override
  String get autoCaptureAppsReadFailed => '无法读取已安装应用，可重试；已配置的来源仍可编辑。';

  @override
  String get autoCaptureAppsVisibilityHint =>
      '显示有桌面入口的已安装应用及已知通知来源。部分系统应用受 Android 可见性限制。';

  @override
  String get autoCaptureAppNotVisible => '已知来源 · 当前未读取到应用';

  @override
  String get autoCaptureAppsEmpty => '没有匹配的应用';

  @override
  String get autoCaptureAccountTypeAuto => '自动匹配';

  @override
  String get autoCaptureAppAccountType => '识别账户类型';

  @override
  String autoCaptureAllowedAppsCount(int count) {
    return '允许 $count 个 APP';
  }

  @override
  String autoCaptureExcludedAppsCount(int count) {
    return '排除 $count 个 APP';
  }

  @override
  String get autoCaptureListenAllTitle => '覆盖银行等全部来源';

  @override
  String get autoCaptureListenAllDesc =>
      '开启后可覆盖银行 App；读取所有通知后仍先做金融关键词过滤，隐私范围更大';

  @override
  String get autoCaptureAiAssistTitle => 'AI 补充识别';

  @override
  String get autoCaptureAiAssistDesc => '本地规则不足时发送原文到你配置的 AI；结果始终待确认，不会自动入账';

  @override
  String get autoCaptureAiAssistNotConfigured => '请先在 AI 设置中配置请求地址、密钥和模型';

  @override
  String get autoCaptureAiAssistedLabel => 'AI 已补充';

  @override
  String get autoCaptureAutoPostTitle => '高置信度自动入账';

  @override
  String get autoCaptureAutoPostDesc => '金额、账户、类型和分类都明确时才自动创建交易';

  @override
  String get autoCaptureRulesTitle => '自动识别规则';

  @override
  String get autoCaptureRulesSubtitle => '本地规则优先于历史学习与后续 AI 补充';

  @override
  String get autoCaptureRulesEmpty => '还没有规则。点右上角新增一条可解释的确定性规则。';

  @override
  String get autoCaptureQueueTitle => '待处理与最近自动入账';

  @override
  String get autoCaptureReplayRecent => '回放最近事件';

  @override
  String get entryPostDate => '银行记账日';

  @override
  String get entryPostingDate => '入账日期（选填）';

  @override
  String get entryPostingDateUnset => '未填写，按消费时间计算';

  @override
  String get entryPostingTime => '入账时间（选填）';

  @override
  String get entryPostingTimeUnset => '未记录具体时间';

  @override
  String get entryPostingDateClear => '清除入账日期';

  @override
  String get entryPostingTimeClear => '仅保留入账日期';

  @override
  String get entryPostingDateHint => '账单优先按入账日期和时间计算；未填写时按消费时间。银行已确认的账期仍优先。';

  @override
  String get entryPostingPrecision => '入账时间精度';

  @override
  String get entryTimePrecisionDate => '仅日期';

  @override
  String get entryTimePrecisionMinute => '精确到分钟';

  @override
  String get entryTimePrecisionSecond => '精确到秒';

  @override
  String get statementPostBillRefund => '出账后退款';

  @override
  String get statementCorrectPaid => '修正实际已还金额（不含退款）';

  @override
  String get statementPaidCorrected => '实际已还金额已修正，退款仍单独冲抵';

  @override
  String get statementPaidCorrectionRejected => '修正失败：金额不能低于已有还款分配';

  @override
  String get entryTimeSource => '交易时间来源';

  @override
  String get entryPostingSource => '银行记账日来源';

  @override
  String get entryAmountSource => '金额核准来源';

  @override
  String get entryMerchantSource => '商户来源';

  @override
  String autoCaptureReplayResult(int count) {
    return '已重新解析 $count 条事件';
  }

  @override
  String get autoCaptureQueueEmpty => '暂时没有待处理事件';

  @override
  String get autoCaptureReview => '复核记账';

  @override
  String get autoCaptureMerge => '合并已有交易';

  @override
  String get autoCaptureUndo => '撤销自动入账';

  @override
  String get autoCaptureRetry => '重新解析';

  @override
  String get autoCaptureIgnore => '忽略';

  @override
  String get autoCaptureMisidentified => '标记误识别';

  @override
  String get autoCaptureSelectVisible => '全选当前列表';

  @override
  String get autoCaptureBatchMisidentified => '批量误识别';

  @override
  String get autoCaptureBatchDelete => '批量删除';

  @override
  String get autoCaptureBatchMisidentifiedTitle => '批量标记误识别？';

  @override
  String autoCaptureBatchMisidentifiedMessage(int count) {
    return '将所选 $count 条事件标记为误识别并移出待处理列表。原文保留，已生成的交易不变。';
  }

  @override
  String get autoCaptureBatchDeleteTitle => '批量删除识别记录？';

  @override
  String autoCaptureBatchDeleteMessage(int count) {
    return '删除所选 $count 条识别记录及原文，无法恢复。已生成的交易不受影响。';
  }

  @override
  String autoCaptureBatchMisidentifiedResult(int count) {
    return '已标记 $count 条误识别事件';
  }

  @override
  String autoCaptureBatchDeleteResult(int count) {
    return '已删除 $count 条识别记录';
  }

  @override
  String get autoCaptureBatchChanged => '所选记录已发生变化，请重新选择';

  @override
  String get autoCaptureNeedsMoreInfo => '暂不能生成记账草稿，请检查通知原文或补充规则后重试';

  @override
  String get autoCaptureConfirmRefundTitle => '确认创建退款？';

  @override
  String get autoCaptureConfirmRefundMessage =>
      '将把这条事件关联到所选原支出并创建已到账退款。请确认金额、账户和原消费均正确。';

  @override
  String get autoCaptureSelectRefundExpenseTitle => '选择原消费';

  @override
  String get autoCaptureSelectRefundExpenseHint =>
      '请选择这笔退款对应的原消费；确认后会冲减该笔支出的净额。';

  @override
  String get autoCaptureNoRefundExpenseCandidate =>
      '没有可关联的原消费，请确认目标账本中已记录原交易，且剩余可退金额足够。';

  @override
  String get autoCaptureRuleCreateTitle => '新增自动识别规则';

  @override
  String get autoCaptureRuleEditTitle => '编辑自动识别规则';

  @override
  String get autoCaptureRuleName => '规则名称';

  @override
  String get autoCaptureRuleConditions => '匹配条件（同时满足）';

  @override
  String get autoCaptureRuleActions => '命中后执行';

  @override
  String get autoCaptureRuleSourceKind => '来源通道';

  @override
  String get autoCaptureRuleSourceId => '来源包名或短信号码（可选）';

  @override
  String get autoCaptureRuleKeyword => '原文包含关键词';

  @override
  String get autoCaptureRuleCardLast4 => '卡号后四位';

  @override
  String get autoCaptureRuleAmount => '精确金额';

  @override
  String get autoCaptureRuleMatchKind => '已识别类型';

  @override
  String get autoCaptureRuleSetKind => '设置交易类型';

  @override
  String get autoCaptureRuleAccount => '设置账户';

  @override
  String get autoCaptureRuleToAccount => '设置转入账户';

  @override
  String get autoCaptureRuleCategory => '设置分类';

  @override
  String get autoCaptureRuleTags => '设置项目/场景标签';

  @override
  String get autoCaptureRuleMerchant => '规范商户名称';

  @override
  String get autoCaptureRuleAny => '不限制';

  @override
  String get autoCaptureRuleNoChange => '不修改';

  @override
  String get autoCaptureRuleInvalid => '请至少填写一个匹配条件和一个执行动作';

  @override
  String get autoCaptureRuleDeleteTitle => '删除自动识别规则？';

  @override
  String get autoCaptureRuleDeleteMessage => '删除后不会改写已经处理的事件，但后续事件不再应用这条规则。';

  @override
  String get autoCaptureSourceNotification => '通知';

  @override
  String get autoCaptureSourceSms => '短信';

  @override
  String get autoCaptureSourceShared => '分享文本';

  @override
  String get autoCaptureSourceManual => '手动导入';

  @override
  String get autoCaptureKindCreditRepayment => '信用卡还款';

  @override
  String get autoCaptureKindCreditLineRepayment => '花呗/白条还款';

  @override
  String get autoCaptureKindCashback => '红包/返现';

  @override
  String get autoCaptureKindUnknown => '未知';

  @override
  String get attentionCenterTitle => '异常处理中心';

  @override
  String get attentionCenterSubtitle => '集中查看并处理需要核对的账务数据';

  @override
  String get attentionCenterShort => '异常治理';

  @override
  String attentionCenterPendingCount(int count) {
    return '待处理 $count';
  }

  @override
  String reminderEnabledAt(String time) {
    return '已开启 · $time';
  }

  @override
  String get attentionCenterEmptyTitle => '暂无待处理异常';

  @override
  String get attentionCenterEmptyDescription => '交易、汇率、正式账单和自动识别数据目前没有发现明确问题。';

  @override
  String get attentionIssueAmountConflict => '金额冲突';

  @override
  String get attentionIssueDuplicateTransaction => '疑似重复';

  @override
  String get attentionIssueUnmatchedRefund => '待匹配退款';

  @override
  String get attentionIssueUnallocatedRepayment => '还款未关联账单';

  @override
  String get attentionIssueMissingExchangeRate => '缺失汇率';

  @override
  String get attentionIssueBankOnlyTransaction => '正式来源仅有';

  @override
  String get attentionIssueLocalOnlyTransaction => '本地流水仅有';

  @override
  String get attentionIssueLowConfidenceCapture => '低置信度识别';

  @override
  String get attentionIssueCaptureReview => '自动识别待确认';

  @override
  String get attentionIssueCaptureFailure => '自动识别失败';

  @override
  String get attentionIssueAmountConflictDetail => '正式来源金额与本地记录不一致';

  @override
  String get attentionIssueDuplicateDetail => '与已有交易高度相似，需要确认是否合并';

  @override
  String get attentionIssueRefundDetail => '退款尚未找到可靠的原支出关系';

  @override
  String get attentionIssueRepaymentDetail => '仍有还款金额未归属到正式账单';

  @override
  String attentionIssueMissingRateDetail(int count) {
    return '影响 $count 个账户或到期周期规则';
  }

  @override
  String get attentionIssueBankOnlyDetail => '正式来源有记录，本地流水缺失';

  @override
  String get attentionIssueLocalOnlyDetail => '本地有流水，正式来源未找到对应记录';

  @override
  String get attentionIssueLowConfidenceDetail => '关键信息置信度较低，不会自动入账';

  @override
  String get attentionIssueCaptureReviewDetail => '自动识别结果需要人工核对';

  @override
  String get attentionIssueCaptureFailureDetail => '事件原文已保留，可在自动识别页重试';

  @override
  String get attentionCapturedEventFallback => '自动识别记录';

  @override
  String attentionMissingRateTitle(String code) {
    return '$code 汇率';
  }

  @override
  String get attentionAllocateRepaymentTitle => '关联还款到正式账单？';

  @override
  String get attentionAllocateRepaymentMessage =>
      '将按到期日由早到晚自动分配这笔还款，超出已出账待还的部分仍保持未分配。';

  @override
  String get attentionAllocateRepaymentAction => '自动关联';

  @override
  String get attentionAllocateRepaymentSuccess => '已关联到未结清账单';

  @override
  String get attentionAllocateRepaymentNoChange => '没有可分配的未结清账单';

  @override
  String get restorePreviewTitle => '确认恢复预览';

  @override
  String restorePreviewSummary(int entries, int accounts, int statements) {
    return '将恢复 $entries 笔交易、$accounts 个账户、$statements 张正式账单。';
  }

  @override
  String restorePreviewAccount(String name, String amount) {
    return '$name：$amount';
  }

  @override
  String restorePreviewIssues(int missing, int orphan) {
    return '缺失账户：$missing；悬空退款：$orphan。';
  }

  @override
  String get restorePreviewLegacyRefund => '旧版标量退款将在恢复时迁移为独立条目，已计入上方预测。';

  @override
  String get sourceEvidenceSourceId => '来源';

  @override
  String get sourceEvidenceTransactionId => '来源交易号';

  @override
  String get sourceEvidenceTransactionDate => '来源交易时间';

  @override
  String get sourceEvidencePostingDate => '来源记账日';

  @override
  String get sourceEvidenceAmount => '来源金额';

  @override
  String get sourceEvidenceMerchant => '来源商户';

  @override
  String get entryAuditTitle => '修改历史';

  @override
  String get entryAuditExpand => '展开';

  @override
  String get entryAuditCollapse => '收起';

  @override
  String get entryAuditActorUser => '用户';

  @override
  String get entryAuditActorCapture => '自动采集';

  @override
  String get entryAuditActorImport => '账单导入';

  @override
  String get entryAuditActorStatement => '正式账单';

  @override
  String get entryAuditActorSystem => '系统';

  @override
  String get entryAuditCreated => '创建交易';

  @override
  String get entryAuditEdited => '修改交易';

  @override
  String get entryAuditReconciled => '核准交易';

  @override
  String get entryAuditRefundChanged => '修改退款';

  @override
  String get entryAuditAmount => '交易金额';

  @override
  String get entryAuditAccountAmount => '账户金额';

  @override
  String get entryAuditToAccountAmount => '转入金额';

  @override
  String get entryAuditBaseAmount => '本位币金额';

  @override
  String get entryAuditConversionSource => '换算来源';

  @override
  String get entryAuditAccount => '付款账户';

  @override
  String get entryAuditToAccount => '收款账户';

  @override
  String get entryAuditNote => '备注';

  @override
  String get entryAuditTime => '交易时间';

  @override
  String get entryAuditPrecision => '时间精度';

  @override
  String get entryAuditPostDate => '记账日';

  @override
  String get entryAuditBillingCycle => '账期';

  @override
  String get entryAuditTags => '标签';

  @override
  String get entryAuditFee => '手续费';

  @override
  String get entryAuditRefundOf => '原消费';

  @override
  String get entryAuditSettledAt => '退款到账时间';

  @override
  String get entryAuditSources => '来源记录';

  @override
  String get referenceAmountLabel => '折算金额（可选）';

  @override
  String get referenceAmountHint => '填写银行实际折算额后固定用于统计；留空时流水仅显示原币，统计使用最新汇率。';

  @override
  String exchangeRateValue(Object value) {
    return '汇率 $value';
  }

  @override
  String get creditChildren => '币种子账户';

  @override
  String get creditParentTransactions => '全部子账户流水';

  @override
  String get creditParentPick => '按交易币种自动匹配';

  @override
  String get entryPostingAccount => '入账账户';

  @override
  String entryPostingAutomatic(String currency) {
    return '自动（$currency）';
  }

  @override
  String creditCreateCurrency(Object currency) {
    return '该父账户还没有 $currency 子账户，是否创建？';
  }

  @override
  String get creditRepaymentScope => '还款范围';

  @override
  String get creditRepaymentCurrent => '当前待还金额';

  @override
  String get creditRepaymentAll => '全部待还金额';

  @override
  String get creditRepaymentReferenceRequired =>
      '部分还款需要补齐还款范围内未结清外币消费的折算金额。当前账单全额结清可直接还款；超出当前账单的部分仍需补齐。';

  @override
  String get creditFillReference => '去补齐折算金额';

  @override
  String get creditRepaymentEditBatch => '此记录属于统一还款。修改时将一并替换该次全部币种的还款。';

  @override
  String get creditDeleteBatch => '删除此记录会一并撤销本次统一还款的全部币种分配和扣款。';

  @override
  String creditChildAmount(Object currency) {
    return '$currency 实际还款';
  }

  @override
  String get creditSourceTotal => '实际扣款总额';

  @override
  String get creditHierarchyReview => '旧账户配置存在冲突，未自动归并。可在信用主体设置中选择同一父账户后处理。';

  @override
  String get automaticExchangeRates => '自动更新汇率';

  @override
  String get automaticExchangeRatesHint =>
      'Frankfurter 每日参考汇率；开启后每天打开应用时更新。仅发送币种，不发送账目。手填的同日汇率优先。';

  @override
  String get refreshExchangeRates => '立即更新汇率';

  @override
  String get exchangeRatesOnline => '联网参考汇率';

  @override
  String exchangeRatesSynced(Object date) {
    return '最近同步：$date';
  }

  @override
  String get exchangeRatesSyncFailed => '汇率更新失败，继续使用本地缓存。';

  @override
  String statisticsMissingRates(Object currencies) {
    return '缺少 $currencies 汇率，汇总暂不完整。请补充汇率后查看。';
  }

  @override
  String get clearReferenceAmount => '清除折算金额';

  @override
  String get creditNetValue => '按账本本币估值';

  @override
  String get creditLinkParent => '父账户';

  @override
  String get creditMoveParent => '归入已有父账户';

  @override
  String get creditMoveParentConflict => '币种或账单配置冲突，无法归并。请先核对账户设置。';

  @override
  String get creditRepaymentNoDebt => '当前没有可还款的欠款。';

  @override
  String get creditRepaymentTooMuch => '还款金额不能超过该币种实际欠款。';

  @override
  String get creditAddCurrencyChild => '新增币种子账户';

  @override
  String creditCurrencyChildAdded(String currency) {
    return '已新增 $currency 子账户';
  }

  @override
  String assetTrendMissingRateDetails(String currency, String date) {
    return '缺少 $currency 在 $date 或之前的历史汇率。请在“货币与汇率”中补充；自动更新不会补齐历史数据。';
  }

  @override
  String get accountParentLabel => '所属主账户';

  @override
  String get accountParentCreateNew => '新建主账户';

  @override
  String get accountParentSettings => '主账户设置';

  @override
  String get accountParentNameLabel => '主账户名称';

  @override
  String get accountParentEnable => '启用多币种子账户';

  @override
  String get accountPrimaryCurrency => '主账户币种';

  @override
  String get accountParentValuation => '按主账户币种估值';

  @override
  String get accountCurrencyChildExists => '该主账户已包含此币种，请选择其他币种。';

  @override
  String get notificationCaptureLogTitle => '通知捕获日志';

  @override
  String get notificationCaptureLogPrivacy =>
      '日志仅保存在本机，保留最近 3 天。允许来源的通知均保存系统提供的文字，包括未通过交易筛选的通知；未允许或已排除的来源不保存正文。源应用未提供的内容无法补齐，日志不会改变识别或入账结果。';

  @override
  String get notificationCaptureLogEmpty => '最近 3 天暂无捕获日志';

  @override
  String get notificationCaptureLogEmptyHint => '开启支付通知监听后，新收到的通知处理结果会显示在这里。';

  @override
  String get notificationCaptureLogReadFailed => '无法读取通知捕获日志，请重试。';

  @override
  String get notificationCaptureLogRetry => '重试';

  @override
  String get notificationCaptureLogLoadMore => '加载更早日志';

  @override
  String get notificationCaptureLogClearTitle => '清空捕获日志？';

  @override
  String get notificationCaptureLogClearMessage =>
      '仅删除通知捕获日志，不会删除待确认事件及其原文，也不会删除账目。清空后无法恢复。';

  @override
  String get notificationCaptureLogCleared => '捕获日志已清空';

  @override
  String get notificationCaptureLogClearFailed => '清空失败，日志仍保留，请重试。';

  @override
  String get notificationCaptureLogRecordedAt => '捕获时间';

  @override
  String get notificationCaptureLogOccurredAt => '通知时间';

  @override
  String get notificationCaptureLogSourceId => '来源应用包名';

  @override
  String get notificationCaptureLogRawText => '通知原文';

  @override
  String get notificationCaptureLogUnavailableText => '系统未提供可读取的通知文字。';

  @override
  String get notificationCaptureLogPartialText => '部分内容未能读取或已达到保存上限。';

  @override
  String get notificationCaptureLogLegacyText => '旧记录，可能仅含部分通知文字。';

  @override
  String get notificationCaptureLogNoBody => '此结果未保留通知正文，仅记录处理状态。';

  @override
  String get notificationCaptureLogDetails => '查看详情与原文';

  @override
  String get notificationCaptureLogCollapse => '收起详情';

  @override
  String get notificationCaptureLogEntryHint => '保留 3 天';

  @override
  String get investTitle => '证券投资';

  @override
  String get investEnable => '启用证券持仓';

  @override
  String get investOpeningHoldingTitle => '期初持仓';

  @override
  String get investOpeningHoldingQuantity => '期初数量';

  @override
  String get investOpeningOptionTitle => '期初期权持仓';

  @override
  String get investOpeningOptionHint =>
      '录入期初已持有的合约。总成本填写多头实际总成本或空头净开仓所得，不再扣减或增加现金；留空表示未知。';

  @override
  String get investOpeningPortfolioHint =>
      '填写同一期初时刻的现金和已有持仓，可添加多只股票、基金和期权。现金只填实际现金余额（含冻结资金），不包含持仓市值；添加持仓不会再次扣款。全部核对后一起保存。';

  @override
  String get investOpeningEmpty => '尚未添加期初持仓。可逐项添加，也可仅填写现金后启用。';

  @override
  String get investOpeningAddStock => '添加股票';

  @override
  String get investOpeningAddOption => '添加期权';

  @override
  String get investOpeningAddFund => '添加基金';

  @override
  String get investOpeningRemove => '移除';

  @override
  String get investOpeningDuplicate => '此证券的相同方向已录入，请编辑已有条目，不要重复添加。';

  @override
  String get investOpeningContractConflict => '同一期权的合约规格不一致，请核对已有条目。';

  @override
  String get investOpeningPriceConflict => '同一证券的多空持仓须使用一致的参考价，请核对已有条目。';

  @override
  String get investOpeningMarginConflict => '同一期权的多空持仓共用一份冻结保证金，请填写一致的总冻结额。';

  @override
  String get investSetupHint => '请确认期初现金。若原余额包含股票，请将现金与持仓分别填写，避免重复计入。';

  @override
  String get investCash => '现金';

  @override
  String get investNetValue => '参考净值';

  @override
  String get investMarketValue => '持仓净值';

  @override
  String get investPositionMarketValue => '持仓市值';

  @override
  String get investRealized => '已实现盈亏';

  @override
  String get investUnrealized => '未实现盈亏';

  @override
  String get investIncome => '净股息、分红与费用';

  @override
  String get investPositions => '持仓';

  @override
  String get investSortOriginal => '默认顺序';

  @override
  String get investSortMarketValueDesc => '市值降序';

  @override
  String get investSortMarketValueAsc => '市值升序';

  @override
  String get investSortUnrealizedDesc => '盈亏金额降序';

  @override
  String get investSortUnrealizedAsc => '盈亏金额升序';

  @override
  String get investRecords => '投资记录';

  @override
  String get investNewTrade => '记录股票交易';

  @override
  String get investEmpty => '暂无证券持仓';

  @override
  String get investManualHint => '当前使用手填参考价。行情验证只查询公开数据，不自动改写成交或估值。';

  @override
  String get investSymbol => '证券代码';

  @override
  String get investName => '证券名称';

  @override
  String get investMarket => '市场';

  @override
  String get investMarketUS => '美股';

  @override
  String get investMarketCN => 'A 股';

  @override
  String get investMarketHK => '港股';

  @override
  String get investBuy => '买入';

  @override
  String get investSell => '卖出';

  @override
  String get investShort => '卖空';

  @override
  String get investCover => '回补';

  @override
  String get investDividend => '股息';

  @override
  String get investFee => '费用';

  @override
  String get investSplit => '拆股 / 合股';

  @override
  String get investTransferIn => '持仓转入';

  @override
  String get investTransferOut => '持仓转出';

  @override
  String get investQuantity => '数量（股）';

  @override
  String get investFundQuantity => '数量（份）';

  @override
  String get investFundOpeningQuantity => '期初份额（可留空）';

  @override
  String get investFundNewTrade => '记录基金交易';

  @override
  String get investFundDistribution => '分红';

  @override
  String get investFundMarketUS => '美国基金';

  @override
  String get investFundMarketCN => '内地基金';

  @override
  String get investFundMarketHK => '香港基金';

  @override
  String get investPrice => '成交价';

  @override
  String get investTotalAmount => '总额';

  @override
  String get investSplitNew => '新股数';

  @override
  String get investSplitOld => '原股数';

  @override
  String get investFees => '手续费 / 税费';

  @override
  String get investReference => '手填参考价';

  @override
  String get investCost => '剩余总成本';

  @override
  String get investUnknown => '未知 / 不完整';

  @override
  String get investLong => '多头';

  @override
  String get investShortPosition => '空头';

  @override
  String get investOpeningCash => '期初现金';

  @override
  String get investOpeningQuantity => '期初持仓数量（可留空）';

  @override
  String get investOpeningCost => '期初总成本（留空表示未知）';

  @override
  String get investOpeningUnitCost => '期初单位成本';

  @override
  String get investOpeningUnitCostHint => '填写每股／每份的平均成本，总成本按持仓数量自动计算；留空表示未知。';

  @override
  String get investAverageUnitCost => '每股平均成本';

  @override
  String get investClearHolding => '清除持仓';

  @override
  String get investDeleteOpeningHolding => '删除期初持仓';

  @override
  String investClearHoldingConfirm(
    String name,
    int openingCount,
    int eventCount,
    int subscriptionCount,
    String before,
    String after,
  ) {
    return '$name\n将删除当前账户中该证券的全部多头、空头及历史记录：\n期初 $openingCount 条，投资交易 $eventCount 条，基金申购 $subscriptionCount 笔（含付款、确认及退款）。\n现金：$before → $after\n已有现金核对保持不变，其余现金和盈亏按剩余记录重算。其他证券及账户不会被清除。此操作不可撤销。';
  }

  @override
  String investDeleteOpeningConfirm(
    String name,
    String direction,
    int openingCount,
    String before,
    String after,
  ) {
    return '删除 $name 的$direction期初持仓（$openingCount 条）。后续交易继续保留并重算。\n现金：$before → $after\n未保存的成本草稿不会保存。此操作不可撤销。';
  }

  @override
  String get investRemoveTransferBlocked =>
      '该证券有关联的跨账户转移，暂不支持单独删除，以免改变另一账户的持仓。';

  @override
  String get investRemoveSettlementBlocked =>
      '该证券涉及期权实物交割，暂不支持单独删除，以免改变关联股票或期权的记录。';

  @override
  String get investRemoveHistoryBlocked => '删除会使后续持仓数量或现金不足，未作任何修改。请先核对相关交易。';

  @override
  String get investHoldingRemoveFailed => '未删除：资料已变化或保存失败，请重新打开确认后重试。';

  @override
  String get investHoldingRemoved => '已删除持仓记录';

  @override
  String get investCorrectOpeningCost => '更正期初持仓';

  @override
  String get investOpeningShares => '期初股数';

  @override
  String get investOpeningTotalCost => '期初总成本';

  @override
  String get investCorrectOpeningCostHint =>
      '核对期初股数和每股平均成本，总成本按两者计算；成本留空表示未知。保存后重放后续交易，重算剩余持仓和盈亏，现金及成交记录不变。若数量不足以覆盖后续卖出、转出或交割，将拒绝保存。已有历史估值需重新核对。';

  @override
  String get investOpeningQuantityInvalid =>
      '请输入大于零的期初股数，最多十二位整数、八位小数。移除期初持仓请使用删除入口。';

  @override
  String get investUnitCostInvalid => '请输入非负的每股成本，最多八位小数，并检查总成本是否超出支持范围。';

  @override
  String get investCostChanged => '持仓资料已变化，请返回后重新打开期初持仓更正。当前草稿尚未保存。';

  @override
  String get investCostCorrectionFailed =>
      '期初持仓未保存。请检查数量和成本是否影响后续卖出、转出或交割；保存失败时原记录保持不变。';

  @override
  String get investFinance => '已确认此账户允许真实融资 / 负现金';

  @override
  String get investSaveError => '未保存：请核对数字、币种、现金、期初日期及后续持仓数量。';

  @override
  String get marketNoSecurities => '尚未录入证券，暂无行情资料。录入证券交易或已有持仓后，可在这里查看。';

  @override
  String get marketSettings => '联网与刷新';

  @override
  String get marketHoldings => '证券参考行情';

  @override
  String get marketEmptyHoldings => '暂无需要展示的持仓行情。记录证券交易或已有持仓后，可在这里查看报价并选择估值依据。';

  @override
  String get marketReferencePrice => '当前参考报价';

  @override
  String get investSearchOnline => '联网搜索证券';

  @override
  String get investSearchOnlineConsent =>
      '点击后仅向腾讯发送输入的证券代码或名称，服务方可见 IP；不发送账户、持仓或金额。结果仅补全代码和名称，请核对证券名称、市场及品种。';

  @override
  String get investSearchOnlineFailed => '证券资料查询失败，请稍后重试或手动填写。';

  @override
  String get investSearchNoResults => '未找到匹配证券，可继续手动填写。';

  @override
  String get investDelete => '删除此投资记录';

  @override
  String get investDeleteHint => '删除后将重算成本、现金及后续持仓。跨账户转移须整体处理。';

  @override
  String get investDate => '成交时间';

  @override
  String get investNote => '备注';

  @override
  String get investSplitHint =>
      '拆股时：数量填新股数、价格填旧股数；总成本不变，参考价另行确认。股息/费用时：价格填实际总额。';

  @override
  String get investOpeningDate => '期初生效时间';

  @override
  String get investReprice => '修改参考价';

  @override
  String get investTransfer => '转移持仓';

  @override
  String get investTarget => '转入账户';

  @override
  String get investCostEdit => '补充期初成本';

  @override
  String get investCashCheck => '核对现金';

  @override
  String get investCashHint => '只校准现金，不改写股票数量与成本。';

  @override
  String get investShortHint => '空头有回补义务，收到卖空款不会立即增加净资产。';

  @override
  String get investEnableOpening => '启用与期初';

  @override
  String get investCurrency => '结算币种';

  @override
  String get investTransferHint => '两端必须是同账本同币种的已启用投资账户。';

  @override
  String get investSave => '保存';

  @override
  String get investNoQuotes => '参考价缺失，净值不完整';

  @override
  String get investEventType => '操作类型';

  @override
  String get investReferenceConsent => '新证券以本次确认的参考价估值，后续可手动修改。';

  @override
  String get investCurrentCash => '当前账面现金';

  @override
  String get investNoOptions => '支持股票与期权手工记账；公开行情仍只作来源验证。';

  @override
  String get investFetchedAt => '抓取时间';

  @override
  String get optionTitle => '期权交易与结算';

  @override
  String get optionCall => '认购';

  @override
  String get optionPut => '认沽';

  @override
  String get optionPhysical => '实物行权 / 指派';

  @override
  String get optionCashSettlement => '现金交割';

  @override
  String get optionUnsupported => '非标准 / 待补全';

  @override
  String get optionBuyOpen => '买入开仓';

  @override
  String get optionSellClose => '卖出平仓';

  @override
  String get optionSellOpen => '卖出开仓';

  @override
  String get optionBuyClose => '买入平仓';

  @override
  String get optionExpire => '确认无价值到期';

  @override
  String get optionMargin => '冻结保证金';

  @override
  String get optionMarginAfter => '确认操作后冻结总额（留空不变，填 0 释放）';

  @override
  String get optionMarginHint => '冻结额仍在现金内，可用参考现金仅为现金减冻结额，不代表券商购买力；平仓不会自动释放。';

  @override
  String get optionAvailableCash => '可用参考现金';

  @override
  String get optionManualHint => '手工记录实际期权账务。合约代码、到期日、乘数及交割资料须自行核对；不会从行情页自动创建。';

  @override
  String get optionSelect => '选择已有合约';

  @override
  String get optionCode => '完整合约代码';

  @override
  String get optionUnderlying => '标的股票代码';

  @override
  String get optionUnderlyingName => '标的股票名称';

  @override
  String get optionExpiry => '合约到期交易日';

  @override
  String get optionStrike => '行权价（身份资料）';

  @override
  String get optionMultiplier => '权利金乘数（每张）';

  @override
  String get optionDeliverableShares => '每张实际交割股数';

  @override
  String get optionExerciseCash => '每张行权现金总额';

  @override
  String get optionSpecification => '规格核对依据 / 待补事项';

  @override
  String get optionSpecConfirmed => '已核对结算方式、交割规格及原币金额';

  @override
  String get optionContracts => '数量（张，正整数）';

  @override
  String get optionPremium => '每单位权利金';

  @override
  String get optionActualSettlement => '实际现金交割总额';

  @override
  String get optionSettlementConfirmed => '已确认实际结算 / 无价值到期结果';

  @override
  String get optionUncoveredConsent => '认购被指派时允许不足部分形成股票空头，并承担回补义务';

  @override
  String get optionUnderlyingReference => '交割后股票的手填参考价';

  @override
  String get optionPreview => '预览结算后现金与持仓';

  @override
  String get optionAdjustmentHint => '权利金乘数、交割股数和行权现金分别填写；调整合约不能用行权价乘股数猜结算额。';

  @override
  String get optionVerifySpec => '核对合约规格';

  @override
  String get optionSpecOnlyHint => '只补全规格，不生成成交或现金；已有定价身份及已结算交割参数不可改写。';

  @override
  String get optionPending => '待确认：到期、规格未核实或标的调整；持仓仍保留';

  @override
  String get optionValidationError =>
      '未保存或无法预览。请核对正整数张数、完整合约与乘数、结算确认、持仓/现金、参考价和后续事件；不支持的交割结构会保留待处理。';

  @override
  String get marketTitle => '参考行情';

  @override
  String get marketEnable => '开启参考行情联网';

  @override
  String get marketAutomatic => '应用前台每 5 分钟自动刷新';

  @override
  String get marketRefresh => '刷新参考行情';

  @override
  String get marketConsent =>
      '开启后仅向已装配的来源发送证券/合约代码，服务方可见 IP；不发送数量、成本、账户、余额或备注。自动刷新在应用前台且解锁时检查当前账本持仓及已保存美股期权，退后台或锁屏暂停。';

  @override
  String get marketGatePending => '来源尚未通过自动估值门禁，继续使用手填参考价。';

  @override
  String get marketResearchConsent =>
      '开启后向腾讯发送股票代码，向招商发送公开基金标识和页面语言，向 Nasdaq 发送期权标的、合约代码和到期日，无需账户或密钥。服务方可见 IP；不发送持仓数量、成本、账本账户、余额或备注。自动刷新仅在应用前台且已解锁时检查当前账本持仓及已保存美股期权。';

  @override
  String get marketResearchNote =>
      '可获取已支持股票参考价、招商美元货币市场基金 B 类日净值及 Nasdaq 美股期权参考价；每只证券单独选择是否用于估值。期权报价时间未知时会明确标注，抓取时刻不代表成交时刻；不能保证所有合约都有价格。期权查询失败或无价时使用原手填后备价，参考收益不生成收入流水。';

  @override
  String get marketSourceResearch => '公开参考来源';

  @override
  String get marketSourceConnected => '已接入';

  @override
  String get marketSecurityUnsupported => '当前来源尚不支持此证券，继续使用手填参考价。';

  @override
  String get marketQuoteOlderThanOneDay =>
      '报价距今已超过24小时，可能来自休市前。采用行情估值时仍使用此报价，请核对报价时间。';

  @override
  String get marketOptionUnsupported =>
      '请核对完整美股合约代码与合约资料，无需配置密钥。暂不支持的合约继续手填；TEST 示例不会联网查询。';

  @override
  String get marketSourceReview => '来源使用条件与字段核对';

  @override
  String get marketUseForValuation => '使用合格行情估值（关闭为持续手填）';

  @override
  String get marketSaveFailed => '行情设置未保存或来源不可用，请保留手填参考价。';

  @override
  String get marketManualFallback => '手填后备参考价';

  @override
  String get marketNoQuote => '暂无合格报价，使用手填后备价。';

  @override
  String get marketReady => '本次合格报价已缓存';

  @override
  String get marketUnavailable => '此来源/品种暂不可用，保留原参考价';

  @override
  String get marketFailed => '部分行情获取失败或无有效价格；期权使用手填后备价，其他来源保留有效缓存。';

  @override
  String get marketCooldown => '尚未到此账户的自动刷新时间，可手动刷新';

  @override
  String get marketNotCached => '本次报价未缓存，当前结果仅在内存可用';

  @override
  String get marketIdle => '尚未刷新；联网默认关闭';

  @override
  String get marketAttempt => '最近尝试';

  @override
  String get marketNextRefresh => '最早下次自动刷新';

  @override
  String get marketQuoteTime => '来源报价时间';

  @override
  String get marketQuoteTimeUnknown => '报价时间未知';

  @override
  String get marketNavDate => '净值日期';

  @override
  String get marketStateUnknown => '交易状态或延迟未确认；缓存不代表实时';

  @override
  String get marketEffectiveHint => '参考净值使用行情缓存及手填后备价；报价不改变真实成交、持仓数量或现金。';

  @override
  String get marketEffectivePrice => '行情参考价';

  @override
  String get marketSetManual => '改为手填参考价';

  @override
  String get investHistory => '历史估值';

  @override
  String get investHistoryCapture => '保存当前估值依据';

  @override
  String get investHistorySaved => '已保存当前估值依据';

  @override
  String get investHistoryHint =>
      '主动保存的估值依据保留当时价格与汇率，独立于基金自动参考历史。缺失日期不补值；补录或修改此前账务后，受影响的观察点需重新核对。';

  @override
  String get investHistoryEmpty => '尚无主动保存的估值依据。保存当前观察点后可在这里查看。';

  @override
  String get investHistoryGap =>
      '部分历史日期缺少有效价格、汇率或估值依据，无法绘制完整趋势。请在投资账户的历史估值中查看已保存的观察点。';

  @override
  String get investHistoryInvalid => '账务已修订或价格依据不完整，此观察点不可用于历史汇总。';

  @override
  String get investHistoryBase => '保存时本位币净值';

  @override
  String get investHistoryRate => '保存时参考汇率';

  @override
  String get investLongValue => '多头持仓价值';

  @override
  String get investShortObligation => '空头持仓义务';

  @override
  String get marketOpen => '来源标记：交易中';

  @override
  String get marketClosed => '来源标记：休市';

  @override
  String get marketHalted => '来源标记：暂停交易';

  @override
  String marketDelayKnown(int minutes) {
    return '来源声明延迟：$minutes 分钟';
  }

  @override
  String get investHistorySingleObservation => '已保存 1 个观察点；至少保存 2 个有效观察点后显示趋势。';

  @override
  String get investSecurityDetails => '证券资料';

  @override
  String get investTradeDetails => '交易资料';

  @override
  String get investContractTerms => '合约条款';

  @override
  String get investValuationBasis => '估值依据';

  @override
  String get marketAwaitingReview => '待核对';

  @override
  String get optionRightType => '期权类型';

  @override
  String get investCashShare => '现金占比';

  @override
  String get investHoldingsShare => '持仓占比';

  @override
  String get investShortShare => '空头义务占比';

  @override
  String get investAllocationHint => '占比按本账户总资产计算。';

  @override
  String get investAllocationLiabilityHint =>
      '占比以正现金、多头持仓和申购在途资产之和计算；空头义务和融资计入负债。';

  @override
  String get fundOperations => '基金操作';

  @override
  String get fundBuyByAmount => '按金额买入';

  @override
  String get fundRecordHolding => '录入已有持仓';

  @override
  String get fundAcquireEvent => '申购确认';

  @override
  String get fundHoldingBaselineEvent => '持仓基准';

  @override
  String get fundChoose => '选择基金';

  @override
  String get fundCmsUsdName => '招商美元货币市场基金 B 类';

  @override
  String get fundNoEligible => '当前账户还没有可选基金，可手动新增同币种的香港或内地基金。';

  @override
  String get fundAddManually => '手动新增基金';

  @override
  String get fundEditIdentity => '编辑基金资料';

  @override
  String get fundCode => '基金代码 / ISIN';

  @override
  String get fundName => '基金名称（含份额类别）';

  @override
  String get fundIdentityDraftHint =>
      '填写基金代码、名称及市场，币种与当前账户一致。这里先保留为草稿，回到申购或已有持仓页面保存后才录入。';

  @override
  String get fundIdentityInvalid =>
      '请填写有效的基金代码和名称。代码限 64 位字母、数字、点、下划线或短横线，名称不超过 160 字。';

  @override
  String get fundSearchOnline => '按 ISIN 联网查基金';

  @override
  String get fundSearchConsent =>
      '点击后按 ISIN 查询老虎社区的公开基金资料，必要时补查已有官方资料。服务方可见 ISIN 及 IP，不发送账户、持仓或金额。查询不限定基金公司；第三方资料请与券商记录核对，确认名称、份额类别、币种和来源后再填入。';

  @override
  String get fundSearchNoResults => '未查到这个 ISIN 的基金资料，可继续手动填写。公开资料服务可能尚未收录。';

  @override
  String get fundSearchChooseResult => '已找到公开基金资料。请核对下方各项信息，确认后才会填入草稿。';

  @override
  String get fundSearchFailed => '基金资料查询失败，请稍后重试或继续手动填写。';

  @override
  String get fundSearchInvalidIsin => '请输入有效的 12 位 ISIN，包含正确的末位校验数字。';

  @override
  String get fundSearchResultTitle => '核对查询结果';

  @override
  String get fundSearchShareClass => '份额类别';

  @override
  String get fundSearchNotProvided => '来源未提供';

  @override
  String get fundSearchCopySource => '复制来源链接';

  @override
  String get fundSearchCopyFailed => '链接复制失败，可长按来源网址复制。';

  @override
  String get fundSearchConfirm => '确认并填入';

  @override
  String get fundSearchConfirmed => '已按确认结果填入草稿，保存后返回申购或已有持仓页面。';

  @override
  String get fundSearchIncomplete => '来源资料不完整或无法用于当前表单，暂不能直接填入。请查看来源核对后手动填写。';

  @override
  String fundSearchMarketHint(String market) {
    return '当前选择的市场为“$market”，请按券商资料核对。查询不会根据 ISIN 前缀替你选择市场。';
  }

  @override
  String fundSearchCurrencyMismatch(
    String fundCurrency,
    String accountCurrency,
  ) {
    return '这类份额使用 $fundCurrency，当前账户使用 $accountCurrency，不能填入此账户。请切换到对应币种账户。';
  }

  @override
  String get fundIdentityDraftTitle => '基金资料草稿';

  @override
  String get fundManualNavHint =>
      '资料查询不提供成交净值或自动收益。净值、实际份额与收益起算请按券商记录填写；万份收益和七日年化不能当作单位净值。';

  @override
  String get fundCashAmount => '总扣款金额（含费用）';

  @override
  String get fundRequestFee => '总扣款中包含的费用';

  @override
  String get fundEstimatedNav => '估算净值（可留空，不用于确认成交）';

  @override
  String get fundConfirmedNav => '券商确认净值';

  @override
  String get fundHoldingNav => '持仓基准净值';

  @override
  String get fundConfirmedQuantityOptional => '券商确认份额（可填写以核对参考份额）';

  @override
  String get fundEstimatedQuantity => '自动计算的参考份额';

  @override
  String get fundUsedQuantity => '本次采用份额';

  @override
  String get fundRequestedAt => '申请时间';

  @override
  String get fundPaidAt => '实际扣款时间';

  @override
  String get fundAlreadyPaid => '已经实际扣款';

  @override
  String get fundExpectedConfirmationDate => '预计确认日（仅作提醒）';

  @override
  String get fundHasExpectedConfirmationDate => '填写预计确认日';

  @override
  String get fundConfirmedAt => '实际确认时间';

  @override
  String get fundNavDate => '确认净值对应日（香港日期）';

  @override
  String get fundEarningStartDate => '收益起算日（香港日期）';

  @override
  String get fundAccrualRule => '收益归属规则';

  @override
  String get fundAccrualDealNavDate => '按实际成交净值日';

  @override
  String get fundAccrualExplicitStartDate => '按独立起算日（原口径）';

  @override
  String get fundDealNavBasisDate => '成交净值基准日（香港日期）';

  @override
  String get fundDealNavDateHint =>
      '招商美元货币市场基金 B 类以实际成交净值日形成持仓基准，之后的净值变化归入对应公布区间；确认通知晚到不会推迟收益归属。成交日仅形成基准，费用与成交差额另行列示。香港日日末仅用于日级记录，不代表实际成交时刻。请填写实际成交净值及日期，不用最新净值替代。';

  @override
  String get fundLegacyAccrualHint =>
      '此记录沿用独立起算日。核对实际成交净值、份额及日期后，可切换为成交净值日口径并重新勾选核对；未保存前不会改动旧记录。';

  @override
  String get fundConfirmationCheck => '已核对券商份额、净值、金额差额及各日期';

  @override
  String get fundSubmissionHint =>
      '申请不等于成交。按实际扣款时间扣现金，并列为待确认申购款；网上净值仅供估算，不会自动确认个人申购。';

  @override
  String get fundConfirmationHint =>
      '请填写券商确认结果。确认日、净值日和收益起算日分别保存；收益起算前仍列为待生效资产，不提前生成收益。';

  @override
  String get fundOpeningHint =>
      '填写核对时刻的实际份额、总成本和对应净值，系统自动计算未实现盈亏。基准替换该基金此时的份额和成本，不再扣现金或生成收入；之后的交易继续重算。';

  @override
  String get fundNetAmount => '净申购金额';

  @override
  String get fundTargetMarketValue => '成本加录入浮盈的市值';

  @override
  String get fundQuantityValue => '采用份额按净值估值';

  @override
  String get fundAmountDifference => '目标金额减份额估值的差额';

  @override
  String get fundQuantityInferredHint =>
      '由申购金额反推的份额是参考值，请核对券商确认份额；差额不会改写实际扣款或成本。';

  @override
  String get fundMismatchHint => '确认份额与输入金额存在差额，请先核对。保存后仍保留实际金额，浮盈不会被记为收入。';

  @override
  String get fundNoPreview => '填写有效金额和对应净值后显示参考份额。尚未确认的申请可以不填净值。';

  @override
  String get fundPendingTitle => '基金申购与在途资金';

  @override
  String get fundStatusUnpaid => '待扣款';

  @override
  String get fundStatusPending => '已扣款，待确认';

  @override
  String get fundStatusScheduled => '已确认，待生效';

  @override
  String get fundStatusEffective => '已确认并生效';

  @override
  String get fundStatusRefundPending => '已取消，待退款';

  @override
  String get fundStatusRefunded => '已退款';

  @override
  String get fundStatusCancelled => '已取消，未扣款';

  @override
  String get fundRecordPayment => '补录扣款或修改申请';

  @override
  String get fundConfirmSubscription => '录入确认结果';

  @override
  String get fundEditConfirmation => '核对确认结果';

  @override
  String get fundCancelSubscription => '取消申购或录入退款';

  @override
  String get fundRefundReceived => '退款已经实际到账';

  @override
  String get fundCancelledAt => '实际取消时间';

  @override
  String get fundRefundedAt => '实际退款到账时间';

  @override
  String get fundRefundAmount => '实际退款金额';

  @override
  String get fundSaveCancellation => '保存取消／退款结果';

  @override
  String get fundCancelHint =>
      '已扣款但退款未到账时仍保留待退款资产，不能把未退金额当损失。已确认申购不能在这里取消，请按实际情况记录卖出。';

  @override
  String get fundDeleteRequest => '删除未扣款申请';

  @override
  String get fundDeleteRequestHint => '仅删除尚未扣款、尚未确认的申请。已经发生的扣款和确认不能通过删除申请抹除。';

  @override
  String get fundHoldingCost => '已有持仓总成本';

  @override
  String get fundHoldingQuantity => '实际持有份额（必填）';

  @override
  String get fundHoldingMarketValue => '按填写净值估算的市值';

  @override
  String get fundCalculatedUnrealized => '自动计算的未实现盈亏';

  @override
  String get fundHoldingCalculationHint =>
      '基准盈亏 = 实际份额 × 对应净值 − 总成本，不另记收入。已有的当前参考价继续保留，可在参考行情中更新。';

  @override
  String get fundHoldingNoPreview => '填写总成本、实际份额和对应净值后，自动显示市值与未实现盈亏。';

  @override
  String get fundHoldingCheck => '已核对实际份额、总成本、净值及各日期';

  @override
  String get fundLegacyInferredQuantityHint =>
      '这些旧份额曾由金额反推。请与券商持仓核对；份额数值未改时会保留原推算标记。';

  @override
  String get fundReportedUnrealized => '同一时点未实现盈亏（可为负）';

  @override
  String get fundBaselineDate => '持仓核对时刻';

  @override
  String get fundReadCachedNav => '使用已缓存的净值作参考';

  @override
  String get fundPendingValue => '待确认／待生效申购款';

  @override
  String get fundSaveRequest => '保存申购申请';

  @override
  String get fundScheduleHint =>
      '预计确认日不会自动确认成交。实际扣款、确认和退款按已经发生的时间填写；收益按记录采用的归属规则计算，不能把收益晚显示误当成晚起算。';

  @override
  String get fundSaveValidation => '请核对金额、日期、净值、份额及确认状态；保存尚未完成。';

  @override
  String get fundPaidAmountLocked =>
      '已发生的总扣款金额保持只读。费用是其中的分配，可按券商确认结果补正，不会再次扣款。';

  @override
  String get fundTotalCost => '持仓总成本（含费用）';

  @override
  String get fundCashNotDeducted => '已有持仓基准不会再次扣除账户现金。';

  @override
  String get fundReferenceHistoryTitle => '基金参考历史';

  @override
  String get fundReferenceDailyProfit => '净值区间参考盈亏';

  @override
  String get fundReferenceProfitIntervalLabel => '收益所属区间';

  @override
  String fundReferenceProfitInterval(String start, String end) {
    return '$start 至 $end';
  }

  @override
  String get fundReferenceSubscriptionAdjustment => '其中：申购费用与结算差额';

  @override
  String get fundReferenceCumulativeProfit => '累计参考盈亏';

  @override
  String get fundReferenceMarketValue => '基金参考市值';

  @override
  String get fundReferenceAccountNetValue => '账户参考净资产';

  @override
  String get fundReferenceAccountAssets => '账户参考资产';

  @override
  String get fundReferenceAccountLiabilities => '账户参考负债';

  @override
  String get fundReferenceCash => '历史现金';

  @override
  String get fundReferenceNav => '单位净值';

  @override
  String get fundReferenceDetails => '净值日明细';

  @override
  String get fundReferenceHistoryEmpty =>
      '尚无可用的基金净值历史。请在参考行情中开启联网、刷新并采用此基金的合格行情。';

  @override
  String get fundReferenceHistoryHint =>
      '按官网净值日、实际持仓和申购在途款计算原币参考收益；本金进出不算收益。跨周末等区间不拆成每日到账收益，修改账务后重算，不生成收入流水。';

  @override
  String get fundReferenceMissingPrices =>
      '部分日期缺少其他证券的同日有效价格，完整账户资产显示未知，不用当前价格补齐；基金自身市值和参考收益仍可查看。';

  @override
  String fundReferenceMissingSecurities(String securities) {
    return '缺少历史价格：$securities';
  }

  @override
  String get fundReferenceUnknownProfitHint =>
      '首个净值日、持仓转移或跨持仓核对基准的区间收益未知；成本不完整时累计盈亏也未知。已有持仓累计盈亏从最新基准继续计算，参考收益不表示已到账。';

  @override
  String get fundReferenceSinglePoint => '只有一个净值观察点，暂不绘制趋势。';

  @override
  String fundReferenceShowAll(int count) {
    return '查看全部 $count 个净值日';
  }

  @override
  String get fundReferenceShowRecent => '仅看最近 20 个净值日';

  @override
  String fundReferenceHistoryLimited(int limit) {
    return '仅展示最近 $limit 个净值日。';
  }

  @override
  String investAllocationPercent(double value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPercentPattern(
          locale: localeName,
          decimalDigits: 1,
        );
    final String valueString = valueNumberFormat.format(value);

    return '$valueString';
  }

  @override
  String get ledgerBookType => '账本类型';

  @override
  String get ledgerBookTypeNormal => '普通账本';

  @override
  String get ledgerBookTypeInvestment => '投资账本';

  @override
  String get ledgerBookTypeHelp => '仅改变新增记录的默认入口，已有账户和交易保留。';

  @override
  String get ledgerBookCreatedSwitchFailed => '账本已创建，但切换失败。请在账本列表中选择。';

  @override
  String get accountEditInformation => '编辑资料';

  @override
  String get accountFundingEntries => '资金流水';

  @override
  String get accountPropertyYes => '是';

  @override
  String get accountPropertyNo => '否';

  @override
  String get entryNewRecord => '新增记录';

  @override
  String get entryModeGeneral => '普通记账';

  @override
  String get entryModeInvestment => '投资交易';

  @override
  String get entryInvestmentAccount => '证券账户';

  @override
  String get entryInvestmentInstrument => '投资业务';

  @override
  String get entrySelectInvestmentAccount => '选择证券账户';

  @override
  String get entryNoSecuritiesAccount => '此账本尚无可用的证券账户。';

  @override
  String get entryCreateSecuritiesAccount => '新建证券账户';

  @override
  String get entryInitializeSecuritiesAccount => '初始化现有账户';

  @override
  String get entrySavedCurrent => '当前记录已保存，仍有其他草稿未保存。';

  @override
  String get entrySavedReadOnly => '此记录已保存。可切换到其他草稿继续编辑。';

  @override
  String get entryMultipleDraftsUnsaved =>
      '本页有多份未保存草稿。保存只提交当前记录，丢弃将退出并放弃全部未保存内容。';

  @override
  String get entrySaveCurrent => '保存当前';

  @override
  String get entryDiscardAll => '丢弃全部并退出';

  @override
  String get entryBookUnavailable => '目标账本或账户已变化，请返回处理后重试。';

  @override
  String get securitiesOpeningCashHint => '填写已核对的现金，零现金请填 0';

  @override
  String get securitiesOpeningCashRequired => '请填写不小于 0 的期初现金';

  @override
  String get optionLookup => '查询合约与行情';

  @override
  String optionLookupName(
    String underlying,
    String expiry,
    String strike,
    String right,
  ) {
    return '$underlying $expiry $strike $right';
  }

  @override
  String get optionLookupUnsupported =>
      '请使用美元账户和标准美股完整合约代码；其他市场、调整合约及 TEST 示例请手动填写。';

  @override
  String get optionLookupNameFallback => '未查到标的名称，可保留代码生成的名称或自行修改。';

  @override
  String get optionLookupNetworkDisabled =>
      '合约资料已解析。开启参考行情联网后可免密钥查询期权参考价；权利金乘数请按券商资料填写。';

  @override
  String get optionLookupUnavailable => '此合约暂无可用行情来源，请手动填写参考价。';

  @override
  String get optionLookupNoQuote => '没有查到有效参考价，请核对合约代码或手动填写。来源可能未覆盖该标的、到期日或合约。';

  @override
  String get optionLookupFailed => '期权参考价查询失败，请稍后重试或手动填写。原手填价格和合约资料保留。';

  @override
  String optionLookupDelayHint(int minutes) {
    return '至少延迟 $minutes 分钟；显示最近可用成交，实际成交时间可能更早。';
  }

  @override
  String get optionLookupRetry => '查询条件或行情设置已变化，请重新查询。';

  @override
  String get optionLookupEnable => '开启行情联网并重查';

  @override
  String get optionLookupMidpoint => '参考价（买卖中间价）';

  @override
  String get optionLookupLast => '参考价（最近成交价）';

  @override
  String get optionLookupOpeningHint =>
      '这是本次查询返回的参考价，不能作为历史期初价格。录入过去的持仓时，请按期初时点核对后再采用。';

  @override
  String get optionLookupIdentityConflict =>
      '已填标的、到期日、类型或行权价与完整代码不一致，请核对一致后再继续。';

  @override
  String get optionLookupUsePrice => '填入参考价';

  @override
  String get optionContractDetails => '合约资料';

  @override
  String get optionSettlementDetails => '行权与交割';

  @override
  String get optionMoreFields => '更多信息';

  @override
  String get optionContractDetailsHint => '名称、标的与合约条款';

  @override
  String get optionSettlementDetailsHint => '结算方式、交割数量与核对依据';

  @override
  String get optionMoreFieldsHint => '参考价、冻结金额与备注';

  @override
  String get optionOpeningMoreFieldsHint => '冻结保证金';

  @override
  String get optionExpand => '展开';

  @override
  String get optionCollapse => '收起';

  @override
  String get optionMultiplierHelp =>
      '总权利金 = 张数 × 成交价 × 乘数。Nasdaq 参考行情不提供已核实的权利金乘数，请按券商合约规格手动填写。';

  @override
  String get optionLookupCompactHint =>
      '完整美股代码在本地补全资料。开启行情联网后可免密钥查询 Nasdaq 参考价；会发送公开标的、合约代码和到期日，服务方可见 IP。乘数与交割规格请按券商资料核对。';

  @override
  String get optionUseTradePrice => '用成交价暂估持仓';

  @override
  String get optionEnterReference => '填写参考价，或查询后采用价格';

  @override
  String optionReferenceSummary(String price) {
    return '本次估值依据：$price／单位';
  }

  @override
  String optionPremiumCalculation(
    String quantity,
    String price,
    String multiplier,
    String total,
  ) {
    return '权利金总额（不含费用）：$quantity 张 × $price × $multiplier = $total';
  }

  @override
  String get optionFixFields => '尚未保存，请修正标出的项目后重试。';

  @override
  String optionRequiredField(String field) {
    return '请填写$field。';
  }

  @override
  String get optionQuantityError => '请输入正整数张数，例如 1、2。';

  @override
  String get optionMultiplierError => '请填写大于 0 的权利金乘数，按券商合约规格核对。';

  @override
  String get optionPositiveNumberError => '请输入大于 0 的有效数字（最多八位小数）。';

  @override
  String get optionNonNegativeNumberError => '请输入不小于 0 的有效数字（最多八位小数）。';

  @override
  String get optionSourceRequiredError => '请填写核对依据，例如券商合约详情或结算单。';

  @override
  String get optionReferenceRequiredError => '请填写参考价，或勾选“用成交价暂估持仓”。';

  @override
  String get optionOpeningReferenceRequiredError => '请填写该时点的参考权利金，用于估算持仓价值。';

  @override
  String get optionAccountUnavailableError => '当前账户已失效或账本已切换，请返回后重新进入录入。';

  @override
  String optionBeforeOpeningError(String date, String time) {
    return '成交时间早于证券期初（$date $time）。请核对真实成交时间；期初已持有的合约应录入期初持仓。';
  }

  @override
  String get optionCashInsufficientError =>
      '该交易或后续交易发生时现金不足。请核对期初现金、实际入金及其时间；当前账户未允许融资。';

  @override
  String get optionPositionExceededError => '平仓或交割张数超过该方向的可用持仓，请核对张数和多空方向。';

  @override
  String get optionExpiredContractError =>
      '成交时间晚于合约到期日，不能记录开平仓。请核对日期，或选择实际到期／结算操作。';

  @override
  String get optionBeforeExpiryError => '尚未到合约到期日，不能确认无价值到期。请核对操作日期。';

  @override
  String get optionSpecificationRequiredError => '结算前请选择实际结算方式，补齐规格并勾选“已核对”。';

  @override
  String get optionSettlementConfirmationError =>
      '请核对券商结果，并勾选“已确认实际结算／无价值到期结果”。';

  @override
  String get optionUnknownCostError => '实物交割需要完整期权成本。请先在持仓中补齐未知的期初成本。';

  @override
  String get optionUnderlyingSharesError => '用于认沽行权的股票持仓不足，请核对股票数量与交割张数。';

  @override
  String get optionUncoveredError => '认购指派的股票覆盖不足；请核对持仓，只有明确接受不足部分形成股票空头后才能继续。';

  @override
  String get optionIdentityLockedError =>
      '该合约已有记录，不能改写到期日、方向、标的或乘数。请核对是否选择了正确合约。';

  @override
  String get optionAdjustedContractError => '标的发生调整，当前合约规格待核对。请先核实调整后的合约资料。';

  @override
  String get optionFeesExceedError => '费用超过本次卖出开仓收到的权利金，请核对费用、成交价与乘数。';

  @override
  String get optionSubsequentEventError =>
      '本次修改会使后续交易或交割不成立。请先核对后续记录的时间、数量和成本。';

  @override
  String get optionOtherValidationError =>
      '当前组合无法通过校验。请核对合约资料、金额范围及既有交易；草稿已保留，尚未保存。';

  @override
  String get optionPreviewStaleError => '账户数据已变化，请重新预览现金与持仓后保存。';

  @override
  String get optionSaveFailedError => '保存未成功，草稿已保留。请重新预览后重试；若仍失败，请查看应用日志。';

  @override
  String optionCashPrecisionError(int digits) {
    return '请按账户币种填写，最多保留 $digits 位小数。';
  }
}
