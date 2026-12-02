// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get tigerTitle => 'Tiger Brokers';

  @override
  String get tigerConnect => 'Connect Tiger Brokers';

  @override
  String get tigerLinkExisting => 'Link an existing account';

  @override
  String get tigerNew => 'Create a Tiger Brokers account';

  @override
  String get tigerAuthorization => 'Account access';

  @override
  String get tigerConsent =>
      'Choose a brokerage account on Tiger’s website and grant account read access only. Credentials and snapshots are encrypted on this device. Reauthorize after at most 15 days.';

  @override
  String get tigerBrowserDone => 'Return to Veri Fin to continue.';

  @override
  String get tigerSelect => 'Choose a brokerage account';

  @override
  String get tigerEmptyAccounts =>
      'No brokerage accounts are available under this authorization.';

  @override
  String get tigerReadOnly => 'Read-only connection';

  @override
  String get tigerOffline => 'Last successful update';

  @override
  String get tigerRefresh => 'Refresh now';

  @override
  String get tigerReconnect => 'Reauthorize';

  @override
  String get tigerDisconnect => 'Disconnect';

  @override
  String get tigerDisconnectHint =>
      'Remove this connection and its broker snapshot from this device. Confirmed opening balances and local transactions are kept. You can also revoke access in Tiger’s developer center.';

  @override
  String get tigerAssets => 'Brokerage assets';

  @override
  String get tigerNet => 'Net liquidation value';

  @override
  String get tigerPositions => 'Stock and option reconciliation';

  @override
  String get tigerBrokerQty => 'Broker quantity';

  @override
  String get tigerLocalQty => 'Ledger quantity';

  @override
  String get tigerDifference => 'Quantity difference';

  @override
  String get tigerAverage => 'Broker average cost';

  @override
  String get tigerValue => 'Broker market value';

  @override
  String get tigerPnl => 'Unrealized P&L';

  @override
  String get tigerNoPositions => 'No stock or option positions in this update.';

  @override
  String get tigerNoData => 'Unavailable';

  @override
  String get tigerOpening => 'Confirm opening balances';

  @override
  String get tigerOpeningTitle => 'Preview opening balances';

  @override
  String get tigerOpeningIntro =>
      'Review the cash and all stock and option positions in this currency. Confirmation creates opening balances, preserving negative cash and short positions.';

  @override
  String get tigerOpeningBlocked =>
      'Complete opening balances require supported cash, prices and contract details. You can still link an existing account for reconciliation.';

  @override
  String get tigerNeedsParent =>
      'Enable a multi-currency parent for the existing brokerage account before setting up opening balances in another currency.';

  @override
  String get tigerOpeningConfirm =>
      'Save the displayed cash and positions as the opening balances of this account? Subsequent refreshes are for reconciliation.';

  @override
  String get tigerChooseCurrency => 'Currency';

  @override
  String get tigerLocalCash => 'Ledger cash';

  @override
  String get tigerCashDifference => 'Cash difference';

  @override
  String get tigerFailed =>
      'Could not update broker data. Try again later. The last successful result remains available.';

  @override
  String get tigerAuthError =>
      'Authorization was not completed. Return to the app and reconnect.';

  @override
  String get tigerScopeError => 'Reauthorize with account read access only.';

  @override
  String get tigerExpired =>
      'Access expired or was revoked. Please reauthorize.';

  @override
  String get tigerStoreError =>
      'Could not read or save the encrypted device data. Please retry.';

  @override
  String get tigerDuplicate =>
      'This brokerage account is already linked elsewhere or differs from the existing connection.';

  @override
  String get tigerStage => 'Opening preview';

  @override
  String get tigerLocalOnly => 'Ledger only';

  @override
  String get tigerLedgerHint =>
      'Refreshing updates the broker snapshot. The difference is broker quantity minus ledger quantity.';

  @override
  String get tigerWaiting => 'Waiting for authorization or account data…';

  @override
  String get tigerSelectLocal => 'Choose a local brokerage account';

  @override
  String get tigerStorageRetry => 'Retry encrypted storage';

  @override
  String get tigerOpeningSaved => 'Opening balances saved';

  @override
  String get accountEntryReminderTitle => 'Account entry reminder';

  @override
  String get accountEntryReminderEnabled => 'Enable entry reminder';

  @override
  String get accountEntryReminderDescription =>
      'Linked to this account even when you switch ledgers. Only confirmation records an entry; cancelling or ignoring does not.';

  @override
  String get accountEntryReminderName => 'Reminder name';

  @override
  String get accountEntryReminderAmount => 'Preset amount';

  @override
  String get accountEntryReminderTime => 'Reminder time';

  @override
  String get accountEntryReminderRepeat => 'Repeat on';

  @override
  String get accountEntryReminderRepeatMode => 'Repeat dates';

  @override
  String get accountEntryReminderCustomWeekdays => 'Custom weekdays';

  @override
  String get accountEntryReminderChinaWorkdays =>
      'Mainland China workdays (adjusted)';

  @override
  String get accountEntryReminderCalendarPolicy => 'When calendar is missing';

  @override
  String get accountEntryReminderCalendarPause => 'Pause reminders (default)';

  @override
  String get accountEntryReminderCalendarWeekdays => 'Use Monday to Friday';

  @override
  String accountEntryReminderCalendarCoverage(String years) {
    return 'National holiday and adjusted workday calendars available offline: $years.';
  }

  @override
  String get accountEntryReminderWorkdayHint =>
      'Skip holidays and include weekend make-up workdays, independently of custom weekdays. Uses the phone\'s local date and time; employer schedules and personal leave are excluded. You can opt into online updates in Workday calendar. Missing years pause reminders by default; you can explicitly choose Monday to Friday without holiday adjustments.';

  @override
  String accountEntryReminderCalendarMissingPause(int year) {
    return 'No adjusted workday calendar for $year. Workday reminders are paused. Check for updates in Workday calendar or change the missing-calendar policy.';
  }

  @override
  String accountEntryReminderCalendarMissingWeekdays(int year) {
    return 'No adjusted workday calendar for $year. Your Monday-to-Friday fallback is active, without holiday or make-up day adjustments. Check for updates in Workday calendar.';
  }

  @override
  String get accountEntryReminderConfirmation => 'Confirmation';

  @override
  String get accountEntryReminderConfirmLabel => 'Confirm button text';

  @override
  String get accountEntryReminderCancelLabel => 'Cancel button text';

  @override
  String get accountEntryReminderConfirmDefault => 'Confirm';

  @override
  String get accountEntryReminderButtonHint =>
      'Custom button text supports up to 12 characters. Leave blank for the default. Confirm always records an entry; cancel skips this occurrence.';

  @override
  String get accountEntryReminderValidation =>
      'Custom weekdays require at least one day. When enabled, enter a positive amount and choose a category. Button text supports up to 12 characters.';

  @override
  String get accountEntryReminderOn => 'Enabled';

  @override
  String get accountEntryReminderOff => 'Disabled';

  @override
  String get accountEntryReminderRecorded =>
      'Recorded in the reminder\'s account and ledger.';

  @override
  String get accountEntryReminderCancelled =>
      'Skipped this reminder without recording an entry.';

  @override
  String get accountEntryReminderAlreadyHandled =>
      'Today\'s reminder has already been handled. No duplicate entry was recorded.';

  @override
  String get accountEntryReminderExpired =>
      'The reminder expired or its configuration changed. No entry was recorded.';

  @override
  String get accountEntryReminderMissingRate =>
      'No base currency rate is available for the reminder date. Add the rate and try again; no entry has been recorded.';

  @override
  String get accountEntryReminderScheduleFailed =>
      'The account reminder was saved, but scheduling failed. Reopen the app to try again.';

  @override
  String get accountEntryReminderActionFailed =>
      'The account reminder action failed and was retained. Reopen the app to try again.';

  @override
  String get accountEntryReminderTestButton => 'Test reminder in 1 minute';

  @override
  String get workdayCalendarTitle => 'Workday calendar';

  @override
  String get workdayCalendarManage => 'Online updates and cache';

  @override
  String get workdayCalendarAutoUpdate => 'Update holiday calendars online';

  @override
  String get workdayCalendarAutoUpdateHint =>
      'Off by default. When enabled, opening or resuming the app checks the current and next year once a day, with a new check at year rollover.';

  @override
  String get workdayCalendarPrivacy =>
      'Shared by all accounts; the switch saves immediately. Only public year files are requested from GitHub / jsDelivr. No entries, accounts or device identifiers are sent; the services can see routine connection information such as your IP address. Turning this off stops further requests and keeps cached calendars available offline.';

  @override
  String get workdayCalendarNeverChecked =>
      'Not checked online yet. Existing offline calendars remain available.';

  @override
  String workdayCalendarCheckedAt(String date, String time) {
    return 'Last checked: $date $time';
  }

  @override
  String workdayCalendarPendingYears(String years) {
    return 'No complete data is available for: $years. Existing caches are kept; missing years follow each account\'s policy.';
  }

  @override
  String workdayCalendarFailedYears(String years) {
    return 'Could not check: $years. The network may be unavailable or validation failed. Existing calendars were kept; try again later.';
  }

  @override
  String get workdayCalendarCheckNow => 'Check now';

  @override
  String get workdayCalendarChecking => 'Checking calendars…';

  @override
  String get workdayCalendarUpdated => 'Available calendars checked and saved.';

  @override
  String get workdayCalendarPending =>
      'Complete data is unavailable for some years. Existing calendars were kept.';

  @override
  String get workdayCalendarPartial =>
      'Some years could not be updated. Existing calendars were kept. See Workday calendar for details.';

  @override
  String get workdayCalendarFailed =>
      'Calendar update failed. Existing calendars were kept. Try again later.';

  @override
  String get workdayCalendarOfflineHint =>
      'Cache next year\'s calendar in advance to use it without an app update. There is no persistent background downloader. Offline, unpublished or invalid responses never replace existing calendars.';

  @override
  String get workdayCalendarSource =>
      'Source: NateScarlet/holiday-cn via GitHub / jsDelivr. It compiles State Council announcements and is not an official online API. Third-party updates may be delayed or the service may stop.';

  @override
  String get accountEntryReminderTestHint =>
      'No need to save or enable the reminder; the test never records an entry. Check the conditions above, then go home or lock the phone. A valid test is restored when the system restarts the app. Force stop prevents delivery, and dismissing the recent task may also clear reminders.';

  @override
  String get accountReminderDeliveryTitle => 'Reminder delivery checks';

  @override
  String get accountReminderNotifications => 'Notifications and category';

  @override
  String get accountReminderExact => 'Exact reminder permission';

  @override
  String get accountReminderBackground => 'Background battery use';

  @override
  String get accountReminderAllowed => 'Allowed';

  @override
  String get accountReminderNeedsAttention => 'Needs permission';

  @override
  String get accountReminderStatusUnknown =>
      'Unavailable; retry or check settings';

  @override
  String get accountReminderBatteryExempt => 'Battery exemption granted';

  @override
  String get accountReminderBatteryManaged => 'Battery management applies';

  @override
  String get accountReminderBackgroundRestricted =>
      'Background activity restricted';

  @override
  String get accountReminderBackgroundHint =>
      'Allow background battery use and, if required by your phone, auto-start or locking the recent task. Battery exemption does not prevent every task cleaner. Also check lock-screen visibility, sound and vibration in notification settings.';

  @override
  String get accountReminderLastTest => 'Latest test (tap to refresh)';

  @override
  String get accountReminderTestNone => 'Not tested yet';

  @override
  String get accountReminderTestPending => 'Waiting for the system';

  @override
  String get accountReminderTestPosted => 'Notification posted by system';

  @override
  String get accountReminderTestExpired => 'Expired; no further retry';

  @override
  String get accountReminderTestFailed => 'Scheduling failed; test again';

  @override
  String get accountReminderTestBlocked => 'Notifications blocked at delivery';

  @override
  String get accountReminderSettingsFailed =>
      'Could not open settings. Find this app in your phone\'s settings.';

  @override
  String accountEntryReminderTestTitle(String name) {
    return '$name · Test reminder';
  }

  @override
  String get accountEntryReminderTestBody =>
      'This is an account entry reminder test; no entry is recorded. A late notification may have been delayed or restored by the system.';

  @override
  String get accountEntryReminderTestScheduled =>
      'The system accepted the test for 1 minute from now. Check background settings, then go Home or lock the screen.';

  @override
  String get accountEntryReminderTestInexact =>
      'Test scheduled. Exact alarm permission is unavailable, so the system may delay delivery.';

  @override
  String get accountEntryReminderTestFailed =>
      'Could not schedule the test. Check system notification permission and the Account entry reminder notification category, then retry.';

  @override
  String accountEntryReminderNotification(
    String book,
    String account,
    String type,
    String amount,
  ) {
    return '$book · $account\nRecord an $type entry of $amount?';
  }

  @override
  String get appTitle => 'Veri Fin';

  @override
  String get statRangeLabel => 'Range';

  @override
  String get backupInvalidFile => 'The backup file is invalid or corrupted.';

  @override
  String get fileEmptyError => 'The file is empty.';

  @override
  String get dbErrorTitle => 'Couldn\'t open your data';

  @override
  String get dbErrorBody =>
      'Your data is most likely still safe on this device. Please do not clear the app\'s data or uninstall the app.';

  @override
  String get dbErrorHint =>
      'If you just installed an older version, please reinstall the latest version and try again. If the problem persists, take a screenshot of this page to report it.';

  @override
  String get dbErrorDetail => 'Error details';

  @override
  String get tabHome => 'Home';

  @override
  String get tabAssets => 'Assets';

  @override
  String get tabReports => 'Reports';

  @override
  String get tabProfile => 'Me';

  @override
  String get quickEntry => 'Quick Entry';

  @override
  String get pressBackAgainToExit => 'Press back again to exit';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languagePickerTitle => 'Select language';

  @override
  String get localeFollowSystem => 'Follow system';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonBack => 'Back';

  @override
  String get commonProcessing => 'Processing…';

  @override
  String get badgeRefunded => 'Received';

  @override
  String get badgeReimbursable => 'Reimbursable';

  @override
  String get reimbursementFilterName => 'Reimbursement';

  @override
  String get reimbursementFilterTitle => 'Reimbursement status';

  @override
  String get reimbursementStatusAll => 'All';

  @override
  String get reimbursementNotReimbursable => 'Not reimbursable';

  @override
  String get reimbursementReimbursed => 'Received';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get calendarPrevMonth => 'Previous month';

  @override
  String get calendarNextMonth => 'Next month';

  @override
  String get weekdayMon => 'Mon';

  @override
  String get weekdayTue => 'Tue';

  @override
  String get weekdayWed => 'Wed';

  @override
  String get weekdayThu => 'Thu';

  @override
  String get weekdayFri => 'Fri';

  @override
  String get weekdaySat => 'Sat';

  @override
  String get weekdaySun => 'Sun';

  @override
  String get entryAddTags => 'Add tags';

  @override
  String get iconGroupGeneric => 'General icons';

  @override
  String get accountIconPickerTitle => 'Choose account icon';

  @override
  String get accountIconSearchHint =>
      'Search icons, banks, or payment platforms';

  @override
  String get accountIconSearchEmpty => 'No icon found';

  @override
  String get accountIconSearchEmptyDesc =>
      'Try a full name, common abbreviation, or acronym.';

  @override
  String get accountHandleTitle => 'Manage this account?';

  @override
  String accountHandleMessage(String name, int count) {
    return 'Account \"$name\" already has $count related transactions. You can hide the account, or delete it together with those transactions.';
  }

  @override
  String get accountHide => 'Hide account';

  @override
  String get accountDeleteWithEntries => 'Delete account & transactions';

  @override
  String get accountDeleteTitle => 'Delete this account?';

  @override
  String accountDeleteMessage(String name) {
    return 'Account \"$name\" cannot be restored once deleted.';
  }

  @override
  String accountRecurringRulesDisabled(int count) {
    return 'Disabled $count recurring rule(s) that used this account and cleared their account; please review them';
  }

  @override
  String get tagCreateTitle => 'New tag';

  @override
  String get tagNameLabel => 'Tag name';

  @override
  String get entryTypeExpense => 'Expense';

  @override
  String get entryTypeIncome => 'Income';

  @override
  String get entryTypeTransfer => 'Transfer';

  @override
  String get entryTypeRefund => 'Refund';

  @override
  String get themeSystem => 'Follow system';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get accountTypeOnlinePayment => 'Online payment';

  @override
  String get accountTypeCreditAccount => 'Credit account';

  @override
  String get accountTypeCreditCard => 'Credit card';

  @override
  String get accountTypeDebitCard => 'Debit card';

  @override
  String get accountTypeInvestment => 'Investment';

  @override
  String get accountTypeCash => 'Cash';

  @override
  String get accountTypeBasicHint => 'Basic balance account';

  @override
  String get accountTypeCardHint => 'Supports card number and last four digits';

  @override
  String get accountTypeCreditHint =>
      'Supports credit limit, billing dates, and repayment';

  @override
  String get accountTypeCardCreditHint =>
      'Supports card number, credit limit, billing dates, and repayment';

  @override
  String get assetViewGroup => 'Group view';

  @override
  String get assetViewType => 'Type view';

  @override
  String get assetViewToggleToType => 'Switch to type view';

  @override
  String get assetViewToggleToGroup => 'Switch to group view';

  @override
  String get recurringDaily => 'Daily';

  @override
  String get recurringWeekly => 'Weekly';

  @override
  String get recurringMonthly => 'Monthly';

  @override
  String get recurringYearly => 'Yearly';

  @override
  String get genderUnset => 'Not set';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get panelTrendLabel => 'Spending trend';

  @override
  String get panelTrendDesc => 'Customizable data and trend chart';

  @override
  String get trendCustomizeTitle => 'Customize trend card';

  @override
  String get trendCustomizeEntry => 'Customize';

  @override
  String get trendCustomizeDisplayData => 'Displayed data';

  @override
  String get trendCustomizeChart => 'Chart';

  @override
  String get trendCustomizeTitleField => 'Card title';

  @override
  String get trendCustomizeTitleHint => 'Leave empty to show \"Overview\"';

  @override
  String get trendDefaultTitle => 'Overview';

  @override
  String get trendSlotBig => 'Headline number';

  @override
  String get trendSlotPill => 'Balance chip';

  @override
  String get trendSlotCard1 => 'Tile 1';

  @override
  String get trendSlotCard2 => 'Tile 2';

  @override
  String get trendSlotCard3 => 'Tile 3';

  @override
  String get trendSlotChart => 'Chart data';

  @override
  String get trendResetTitle => 'Reset trend card?';

  @override
  String get trendResetMessage =>
      'Restores the card title and all displayed data to defaults.';

  @override
  String get trendResetConfirm => 'Reset';

  @override
  String get pickMetricTitle => 'Pick data';

  @override
  String get pickChartSeriesTitle => 'Pick chart data';

  @override
  String get metricSeriesNet => 'Balance';

  @override
  String get metricGroupMonth => 'This month';

  @override
  String get metricGroupToday => 'Today';

  @override
  String get metricGroupWeek => 'This week';

  @override
  String get metricGroupYear => 'This year';

  @override
  String get metricGroupTotal => 'Total';

  @override
  String get metricGroupAssets => 'Assets';

  @override
  String get metricGroupReimburse => 'Reimbursement';

  @override
  String get metricMonthExpense => 'This month spending';

  @override
  String get metricMonthIncome => 'This month income';

  @override
  String get metricMonthNet => 'This month balance';

  @override
  String get metricDailyAvgExpense => 'Daily avg spending';

  @override
  String get metricDailyAvgIncome => 'Daily avg income';

  @override
  String get metricTodayExpense => 'Today spending';

  @override
  String get metricTodayIncome => 'Today income';

  @override
  String get metricTodayNet => 'Today balance';

  @override
  String get metricWeekExpense => 'This week spending';

  @override
  String get metricWeekIncome => 'This week income';

  @override
  String get metricWeekNet => 'This week balance';

  @override
  String get metricYearExpense => 'This year spending';

  @override
  String get metricYearIncome => 'This year income';

  @override
  String get metricTotalExpense => 'Total spending';

  @override
  String get metricTotalIncome => 'Total income';

  @override
  String get metricTotalNet => 'Total balance';

  @override
  String get metricTotalAssets => 'Total assets';

  @override
  String get metricTotalLiabilities => 'Liabilities';

  @override
  String get metricNetAssets => 'Net assets';

  @override
  String get metricReimbursablePending => 'Reimbursable';

  @override
  String get metricReimbursed => 'Received';

  @override
  String get panelRecentLabel => 'Recent transactions';

  @override
  String get panelRecentDesc => 'Shows the 5 most recent transactions';

  @override
  String get panelBudgetLabel => 'Monthly budget';

  @override
  String get panelBudgetDesc =>
      'This month\'s budget progress and category overspend alerts';

  @override
  String get panelCalendarDesc =>
      'View daily income and spending on a calendar';

  @override
  String get panelBudgetExecutionLabel => 'Budget execution';

  @override
  String get panelBudgetExecutionDesc =>
      'This month\'s budget, spending and category budget execution';

  @override
  String get panelCategoryRingLabel => 'Category breakdown';

  @override
  String get panelCategoryRingDesc =>
      'Donut chart of this month\'s spending by category';

  @override
  String get panelCategoryRankLabel => 'Category details';

  @override
  String get panelCategoryRankDesc =>
      'This month\'s category ranking and share';

  @override
  String get panelTagStatsLabel => 'Tag stats';

  @override
  String get panelTagStatsDesc =>
      'Spending amount and share per tag this month';

  @override
  String get panelDailyTrendLabel => 'Daily trend';

  @override
  String get panelDailyTrendDesc => 'Daily spending trend for the last 7 days';

  @override
  String get panelMonthlyStructureDesc =>
      'Bar chart of monthly spending this year';

  @override
  String panelCountLabel(int count, String page) {
    return '$count $page panels';
  }

  @override
  String panelPageTitle(String page) {
    return '$page panels';
  }

  @override
  String get panelSortHint => 'Drag the handles to reorder';

  @override
  String get panelToggleHint => 'Toggle and reorder';

  @override
  String get panelSortDone => 'Done sorting';

  @override
  String get panelSortStart => 'Reorder panels';

  @override
  String panelResetTitle(String page) {
    return 'Restore default $page panels?';
  }

  @override
  String get panelResetMessage =>
      'Restores the default order and enables all panels.';

  @override
  String get panelResetConfirm => 'Restore defaults';

  @override
  String panelKeepOneMessage(String page) {
    return 'Keep at least one $page panel enabled';
  }

  @override
  String get iconLabelCategory => 'Category';

  @override
  String get iconLabelDining => 'Dining';

  @override
  String get iconLabelTransport => 'Transport';

  @override
  String get iconLabelShopping => 'Shopping';

  @override
  String get iconLabelHousing => 'Housing';

  @override
  String get iconLabelEntertainment => 'Entertainment';

  @override
  String get iconLabelMedical => 'Medical';

  @override
  String get iconLabelSalary => 'Income';

  @override
  String get iconLabelInterest => 'Interest';

  @override
  String get iconLabelBonus => 'Bonus';

  @override
  String get iconLabelWork => 'Work';

  @override
  String get iconLabelTransferOut => 'Transfer out';

  @override
  String get iconLabelTransferIn => 'Transfer in';

  @override
  String get iconLabelRepayment => 'Repayment';

  @override
  String get iconLabelAdjust => 'Adjust';

  @override
  String get iconLabelCredit => 'Credit';

  @override
  String get iconLabelBank => 'Bank';

  @override
  String get iconLabelCash => 'Cash';

  @override
  String get iconLabelInvestment => 'Investment';

  @override
  String get iconLabelSavings => 'Savings';

  @override
  String get iconLabelCard => 'Card';

  @override
  String get iconLabelWallet => 'Wallet';

  @override
  String get iconGroupCredit => 'Credit accounts';

  @override
  String get iconGroupPayment => 'Payment platforms';

  @override
  String get iconGroupInvestment => 'Investments';

  @override
  String get iconGroupCard => 'Card networks';

  @override
  String get iconGroupDigital => 'Cross-border & digital';

  @override
  String get iconGroupBank => 'Banks';

  @override
  String get balanceAdjustNote => 'Balance adjustment';

  @override
  String get commonNone => 'None';

  @override
  String get commonDone => 'Done';

  @override
  String get homeNoEntriesTitle => 'No transactions yet';

  @override
  String get homeNoEntriesDesc =>
      'Tap the plus button to record your first entry.';

  @override
  String trendNet(String amount) {
    return 'Net $amount';
  }

  @override
  String get homeDaysTracked => 'Days tracked';

  @override
  String daysCount(int count) {
    return '$count days';
  }

  @override
  String get homeDailyAvgExpense => 'Daily average';

  @override
  String dateMonthDay(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat('MMM d', localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String monthBudgetTitle(DateTime month) {
    final intl.DateFormat monthDateFormat = intl.DateFormat.MMM(localeName);
    final String monthString = monthDateFormat.format(month);

    return '$monthString budget';
  }

  @override
  String get budgetRemaining => 'Remaining';

  @override
  String get budgetDailyRemaining => 'Daily remaining';

  @override
  String budgetTotalLabel(String amount) {
    return 'Budget $amount';
  }

  @override
  String get incomeExpenseTitle => 'Income & expense';

  @override
  String get homeNoStatsTitle => 'No data';

  @override
  String get homeNoStatsDesc => 'No records for this month.';

  @override
  String get statTypeTitle => 'Statistic type';

  @override
  String get statPeriodWeek => 'Week';

  @override
  String get statPeriodMonth => 'Month';

  @override
  String get statPeriodQuarter => 'Quarter';

  @override
  String get statPeriodYear => 'Year';

  @override
  String statQuarterRange(int year, int quarter) {
    return '$year Q$quarter';
  }

  @override
  String budgetCatOver(String category, String amount) {
    return '$category over by $amount';
  }

  @override
  String budgetCatUsed(String category, String percent) {
    return '$category used $percent%';
  }

  @override
  String entriesCount(int count) {
    return '$count entries';
  }

  @override
  String get categoryAll => 'All categories';

  @override
  String get tagPickerTitle => 'Select tags';

  @override
  String get coverBlueCity => 'Blue city';

  @override
  String get coverAurora => 'Aurora night';

  @override
  String get coverFinanceOffice => 'Finance office';

  @override
  String get coverDeepBlue => 'Deep blue';

  @override
  String get assetsUngrouped => 'Ungrouped';

  @override
  String get netAssets => 'Net worth';

  @override
  String get assetsActions => 'Asset actions';

  @override
  String get assetsChangeCover => 'Change card background';

  @override
  String assetsAmount(String amount) {
    return 'Total assets $amount';
  }

  @override
  String liabilitiesAmount(String amount) {
    return 'Liabilities $amount';
  }

  @override
  String netAssetsAmount(String amount) {
    return 'Net worth $amount';
  }

  @override
  String monthNumber(int month) {
    return 'M$month';
  }

  @override
  String get assetsEmptyTitle => 'No accounts yet';

  @override
  String get assetsEmptyDesc =>
      'Add an account from the top right; you can then view assets by type or group here.';

  @override
  String get assetsEmptyAddAction => 'Add your first account';

  @override
  String get assetsSortHint =>
      'Drag the handles on the right to reorder sections';

  @override
  String hiddenAccountsCount(int count) {
    return '$count hidden accounts';
  }

  @override
  String get assetsCoverTitle => 'Asset card background';

  @override
  String get assetDisplaySettingsTitle => 'Asset display settings';

  @override
  String get assetViewModeLabel => 'Account grouping';

  @override
  String get assetOrderHint =>
      'Drag section handles or long-press accounts to reorder';

  @override
  String get coverUseOnline => 'Use online image';

  @override
  String get coverEnterUrl => 'Enter image URL';

  @override
  String get coverPickLocal => 'Choose local image';

  @override
  String get coverClear => 'Clear background image';

  @override
  String get coverPickOnlineTitle => 'Choose online image';

  @override
  String get coverCustomTitle => 'Custom image';

  @override
  String get coverUrlLabel => 'Image URL';

  @override
  String get coverCropTitle => 'Crop background';

  @override
  String get coverGenerating => 'Generating background…';

  @override
  String get accountAdd => 'Add account';

  @override
  String get groupManage => 'Manage groups';

  @override
  String get sectionSort => 'Sort sections';

  @override
  String get sectionSortNeedTwo => 'Need at least 2 sections to sort';

  @override
  String get sortLabel => 'Sort';

  @override
  String get hiddenAccountsTitle => 'Hidden accounts';

  @override
  String get hiddenAccountsEmptyTitle => 'No hidden accounts';

  @override
  String get hiddenAccountsEmptyDesc => 'Hidden accounts appear here.';

  @override
  String get accountGroupsTitle => 'Account groups';

  @override
  String get groupAdd => 'New group';

  @override
  String get groupsEmptyTitle => 'No account groups yet';

  @override
  String get groupsEmptyDesc =>
      'Tap the plus at top right to create groups for organizing accounts.';

  @override
  String accountsCount(int count) {
    return '$count accounts';
  }

  @override
  String get commonRename => 'Rename';

  @override
  String get commonIcon => 'Icon';

  @override
  String get groupRenameTitle => 'Rename group';

  @override
  String get groupNameLabel => 'Group name';

  @override
  String get groupDeleteTitle => 'Delete group';

  @override
  String groupDeleteMessage(String name) {
    return 'Delete the group “$name”?';
  }

  @override
  String groupDeleteInUseMessage(String name, int count) {
    return 'Deleting “$name” will move its $count accounts to Ungrouped. Accounts and transactions will not be deleted.';
  }

  @override
  String get accountIconLabel => 'Account icon';

  @override
  String get accountSaveTooltip => 'Save account';

  @override
  String get accountTypeLabel => 'Account type';

  @override
  String get accountNameLabel => 'Account name';

  @override
  String get accountNameRequired => 'Account name is required';

  @override
  String get cardLast4Label => 'Last 4 digits';

  @override
  String get cardLast4Invalid => 'Enter 1-4 digits';

  @override
  String get cardLabel => 'Card number';

  @override
  String get cardNumberLabel => 'Full card number (optional)';

  @override
  String get cardNumberTitle => 'Full card number';

  @override
  String get cardLast4Follow => 'Follow number';

  @override
  String get cardCopyTooltip => 'Copy card number';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get accountSectionBasic => 'Basic info';

  @override
  String get accountSectionCard => 'Card details';

  @override
  String get accountSectionCredit => 'Credit';

  @override
  String get accountSectionDisplay => 'Display & bookkeeping';

  @override
  String get accountSectionDanger => 'Danger zone';

  @override
  String get accountBalanceLabel => 'Account balance';

  @override
  String get accountBalanceHint => 'Defaults to 0';

  @override
  String get accountNoteLabel => 'Account note';

  @override
  String get accountGroupLabel => 'Account group';

  @override
  String get accountTypePickerTitle => 'Choose account type';

  @override
  String get accountGroupPickerTitle => 'Choose account group';

  @override
  String get balanceAdjustTooltip => 'Adjust balance';

  @override
  String get currentBalance => 'Current balance';

  @override
  String get balanceTrend => 'Balance trend';

  @override
  String get dayShort => 'Day';

  @override
  String get monthShort => 'Month';

  @override
  String balanceAmount(String amount) {
    return 'Balance $amount';
  }

  @override
  String get viewReport => 'View report';

  @override
  String get addEntryTooltip => 'Add entry';

  @override
  String get noEntriesTitle => 'No transactions';

  @override
  String get accountNoEntriesDesc => 'This account has no transactions yet.';

  @override
  String accountEntriesTitle(String name) {
    return '$name transactions';
  }

  @override
  String get allEntries => 'All transactions';

  @override
  String get includeInAssets => 'Count in assets';

  @override
  String get commonType => 'Type';

  @override
  String get commonName => 'Name';

  @override
  String get notSet => 'Not set';

  @override
  String get clearOption => 'Don\'t set';

  @override
  String get statementDay => 'Statement day';

  @override
  String get dueDay => 'Due day';

  @override
  String get creditLimitLabel => 'Credit limit';

  @override
  String get creditLimitEditTitle => 'Set credit limit';

  @override
  String get creditUsedLabel => 'Used';

  @override
  String get creditAvailableLabel => 'Available';

  @override
  String get currentBillLabel => 'This cycle';

  @override
  String get creditRepayTitle => 'Repayment';

  @override
  String get creditRepayAction => 'Repay';

  @override
  String get creditRepayAmountLabel => 'Repayment amount';

  @override
  String get creditRepayFromAccount => 'Payment account';

  @override
  String get creditRepayNoAccountLabel => 'Repay without a payment account';

  @override
  String get creditRepayNoAccountHint =>
      'Record the credit repayment without deducting another account';

  @override
  String get creditRepayDefaultNote => 'Repayment';

  @override
  String get creditRepaySuccess => 'Repayment recorded';

  @override
  String get balanceAnchorTitle => 'Confirm account balance';

  @override
  String get balanceAnchorAction => 'Verified balance anchor';

  @override
  String get balanceAnchorDate => 'Verified at';

  @override
  String get balanceAnchorHint =>
      'Missing purchases or repayments before this time will no longer affect the current balance. This does not create a transaction.';

  @override
  String get balanceAnchorSaved => 'Balance verified';

  @override
  String balanceAnchorLatest(String date, String amount) {
    return 'Last verified: $date · $amount';
  }

  @override
  String get billingStatementsTitle => 'Statements';

  @override
  String get billingStatementsAction => 'Manage statements';

  @override
  String get billingStatementAdd => 'Add statement';

  @override
  String get statementAmountLabel => 'Statement amount';

  @override
  String get minimumPaymentLabel => 'Minimum payment';

  @override
  String get paidAmountLabel => 'Paid';

  @override
  String get statementDateLabel => 'Statement date';

  @override
  String get statementPeriodLabel => 'Period';

  @override
  String get dueDateLabel => 'Due date';

  @override
  String get billedOutstandingLabel => 'Billed due';

  @override
  String get unbilledAmountLabel => 'Current unbilled';

  @override
  String get latestStatementLabel => 'Previous statement';

  @override
  String get statementPaid => 'Paid';

  @override
  String get statementPartiallyPaid => 'Partially paid';

  @override
  String get statementOpen => 'Open';

  @override
  String get statementOverdue => 'Overdue';

  @override
  String get statementDisputed => 'Disputed';

  @override
  String statementRemaining(String amount) {
    return '$amount remaining';
  }

  @override
  String get repaymentAllocationsTitle => 'Repayments';

  @override
  String get billingStatementsEmpty => 'No statements yet';

  @override
  String get reconciliationSummaryTitle => 'Statement reconciliation';

  @override
  String reconciliationSummaryLine(
    int matched,
    int bankOnly,
    int conflicts,
    int localOnly,
  ) {
    return '$matched matched · $bankOnly bank-only · $conflicts amount conflicts · $localOnly local-only';
  }

  @override
  String reconciliationDuplicates(int count) {
    return '$count previously imported source records were skipped idempotently';
  }

  @override
  String get reconciliationSection => 'Reconciliation';

  @override
  String sourceRecordsCount(int count) {
    return '$count source records';
  }

  @override
  String get confirmReconciliationAction => 'Confirm match manually';

  @override
  String get reconciliationUnverified => 'Unverified';

  @override
  String get reconciliationAutoMatched => 'Auto-matched';

  @override
  String get reconciliationManuallyConfirmed => 'Manually confirmed';

  @override
  String get reconciliationAmountConflict => 'Amount conflict';

  @override
  String get reconciliationBankOnly => 'Bank-only';

  @override
  String get reconciliationLocalOnly => 'Local-only';

  @override
  String monthlyDayLabel(int day) {
    return 'Day $day of each month';
  }

  @override
  String get commonCurrency => 'Currency';

  @override
  String get currencyCny => 'CNY';

  @override
  String get commonNote => 'Note';

  @override
  String get commonNoneShort => 'None';

  @override
  String get commonGroup => 'Group';

  @override
  String get accountDelete => 'Delete account';

  @override
  String get deletableLabel => 'Deletable';

  @override
  String get hasEntriesLabel => 'Has transactions';

  @override
  String get balanceEditConfirmTitle => 'Confirm balance change?';

  @override
  String balanceEditConfirmMessage(String name, String amount) {
    return 'This sets the balance of \"$name\" to $amount.';
  }

  @override
  String get balanceEditRecord => 'Record as entry';

  @override
  String get balanceEditRecordDesc =>
      'Creates a balance-adjustment entry; if unchecked, the initial balance is changed directly without affecting statistics.';

  @override
  String get accountNameEditTitle => 'Edit account name';

  @override
  String get cardLast4EditTitle => 'Edit last 4 digits';

  @override
  String get pickDueDay => 'Choose due day';

  @override
  String get pickStatementDay => 'Choose statement day';

  @override
  String get accountNoteEditTitle => 'Edit account note';

  @override
  String get accountReportTitle => 'Account report';

  @override
  String get thisMonth => 'This month';

  @override
  String get dueToday => 'due today';

  @override
  String dueInDays(int days) {
    return '$days days left';
  }

  @override
  String monthlyRepayLine(int day) {
    return 'Repay on day $day of each month';
  }

  @override
  String get attachTakePhoto => 'Take photo';

  @override
  String get attachFromGallery => 'Choose from gallery';

  @override
  String get attachTitle => 'Attachments';

  @override
  String attachCount(int count) {
    return '$count images';
  }

  @override
  String get attachUnsupported =>
      'Adding attachments isn\'t supported on this platform';

  @override
  String get attachDeleteTooltip => 'Remove this image';

  @override
  String get entryDetailSubtitle => 'Entry detail';

  @override
  String get entryMoreInfo => 'More details';

  @override
  String get entrySaveReasonAmount => 'Enter an amount first';

  @override
  String get entrySaveReasonAccount =>
      'Add an account first, or choose \"No account\"';

  @override
  String get entrySaveReasonTransferAccount =>
      'Choose a destination account (must differ from the source)';

  @override
  String get entrySaveReasonTransferAmount =>
      'Enter both the source and destination amounts';

  @override
  String get refundSaveReasonOverCap =>
      'Refund can\'t exceed the refundable amount';

  @override
  String entryTagCount(int count) {
    return 'Tags $count';
  }

  @override
  String entryAttachmentCount(int count) {
    return 'Attachments $count';
  }

  @override
  String entryCategoryBranchTitle(String category) {
    return 'Choose a $category category';
  }

  @override
  String get commonCategory => 'Category';

  @override
  String get allLabel => 'All';

  @override
  String get transferOutAccount => 'From account';

  @override
  String get transferInAccount => 'To account';

  @override
  String get pleaseSelect => 'Select';

  @override
  String get feeLabel => 'Fee';

  @override
  String get feeNoneTapToFill => 'None (tap to set)';

  @override
  String get accountLabel => 'Account';

  @override
  String get noAccountLabel => 'No account';

  @override
  String get noAccountHint =>
      'Record just an amount; it won\'t affect any account balance';

  @override
  String get noUsableAccountTitle => 'No available account';

  @override
  String get noUsableAccountDesc =>
      'Add an account to start recording; if you already have hidden accounts, unhide one on the Assets page.';

  @override
  String get noteHint => 'Tap to add a note';

  @override
  String get commonSave => 'Save';

  @override
  String get unsavedChangesTitle => 'Save changes?';

  @override
  String get unsavedChangesMessage => 'This page has unsaved changes.';

  @override
  String get discardChanges => 'Don\'t save';

  @override
  String get amountEditTitle => 'Edit amount';

  @override
  String get transferFeeTitle => 'Transfer fee';

  @override
  String get pickTransferOutAccount => 'Choose source account';

  @override
  String get pickAccountTitle => 'Choose account';

  @override
  String get pickTransferInAccount => 'Choose destination account';

  @override
  String get timeAll => 'All time';

  @override
  String get timeYear => 'This year';

  @override
  String get timeQuarter => 'This quarter';

  @override
  String get timeWeek => 'This week';

  @override
  String get timeLast12Months => 'Last 12 months';

  @override
  String get timeLast30Days => 'Last 30 days';

  @override
  String get timeLast6Weeks => 'Last 6 weeks';

  @override
  String get sortDateDesc => 'Date, newest first';

  @override
  String get sortDateAsc => 'Date, oldest first';

  @override
  String get sortAmountDesc => 'Amount, high to low';

  @override
  String get sortAmountAsc => 'Amount, low to high';

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get dayEntriesTitle => 'Day\'s transactions';

  @override
  String get entriesListTitle => 'Transactions';

  @override
  String get exitMultiSelect => 'Exit multi-select';

  @override
  String get multiSelect => 'Multi-select';

  @override
  String entriesCountFull(int count) {
    return '$count transactions';
  }

  @override
  String get netLabel => 'Net';

  @override
  String get noMatchTitle => 'No matching transactions';

  @override
  String get noMatchDesc => 'Try a different keyword, account, or category.';

  @override
  String get emptyEntriesDesc => 'Saved transactions appear here by date.';

  @override
  String get filterTimeTitle => 'Filter by time';

  @override
  String get sortTitle => 'Sort order';

  @override
  String get filterAccountTitle => 'Filter by account';

  @override
  String get allAccounts => 'All accounts';

  @override
  String get filterCategoryTitle => 'Filter by category';

  @override
  String get filterTagTitle => 'Filter by tag';

  @override
  String get allTags => 'All tags';

  @override
  String get noTagFilter => 'No tags';

  @override
  String get hasTagFilter => 'Has tags';

  @override
  String get tagFilterQuickSection => 'Quick filters';

  @override
  String get tagFilterTagSection => 'Tags';

  @override
  String get unknownTag => 'Unknown tag';

  @override
  String get tagLabel => 'Tag';

  @override
  String deleteEntriesTitle(int count) {
    return 'Delete $count transactions?';
  }

  @override
  String get deleteEntriesMessage =>
      'This cannot be undone; related attachments are removed too.';

  @override
  String get changeCategoryTitle => 'Change category (same-type entries only)';

  @override
  String changedCategoryCount(int count) {
    return 'Changed category of $count transactions';
  }

  @override
  String get changeAccountTitle => 'Change account';

  @override
  String changedAccountCount(int count) {
    return 'Changed account of $count transactions';
  }

  @override
  String get batchAccountChangeUnsafe =>
      'Batch account changes require transactions with the same existing account currency and an actual account amount. Edit cross-currency, no-account, or conflicting transfers individually.';

  @override
  String yearLabel(int year) {
    return '$year';
  }

  @override
  String quarterLabel(int quarter) {
    return 'Q$quarter';
  }

  @override
  String weekNumber(int week) {
    return 'W$week';
  }

  @override
  String yearWeek(int year, int week) {
    return '$year W$week';
  }

  @override
  String get prevRange => 'Previous';

  @override
  String get nextRange => 'Next';

  @override
  String get searchHint => 'Search notes, categories, accounts, or amounts';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get prevDay => 'Previous day';

  @override
  String get nextDay => 'Next day';

  @override
  String get entryMissing => 'Transaction not found';

  @override
  String get deleteEntryTooltip => 'Delete transaction';

  @override
  String get saveEntryTooltip => 'Save transaction';

  @override
  String get amountLabel => 'Amount';

  @override
  String get dateLabel => 'Date';

  @override
  String get timeLabel => 'Time';

  @override
  String get markReimbursable => 'Mark reimbursable';

  @override
  String get reimbursableHint =>
      'Marking moves no money; a refund offsets the net amount once it arrives.';

  @override
  String get refundLabel => 'Refund / reimbursement';

  @override
  String refundedAmountLabel(String amount) {
    return 'Refunded $amount';
  }

  @override
  String get refundAmountTitle => 'Refund / reimbursement amount';

  @override
  String get refundRecordsTitle => 'Refunds';

  @override
  String get refundAdd => 'Add refund';

  @override
  String get refundEditTitle => 'Edit refund';

  @override
  String get refundStatusSettled => 'Received';

  @override
  String get refundStatusPending => 'Pending';

  @override
  String get refundToAccountLabel => 'Destination account';

  @override
  String get refundArrivalDateLabel => 'Arrival date';

  @override
  String get refundInitiatedDateLabel => 'Initiated date';

  @override
  String get refundAmountShort => 'Refund amount';

  @override
  String get refundIsSettledLabel => 'Received (money is back)';

  @override
  String get refundMarkSettled => 'Mark as received';

  @override
  String get refundEmpty => 'No refunds yet — add one below';

  @override
  String get refundDeleteConfirm =>
      'Delete this refund? The original expense\'s net will be restored.';

  @override
  String refundRemainingLabel(String amount) {
    return 'Refundable: $amount';
  }

  @override
  String refundOverCapNotice(String amount) {
    return 'Refund can\'t exceed the refundable amount; capped to $amount';
  }

  @override
  String refundNetLabel(String amount) {
    return 'Net expense $amount';
  }

  @override
  String refundSummaryLine(int count, String net) {
    return '$count refund(s) · net $net';
  }

  @override
  String refundPendingTotal(String amount) {
    return 'Pending $amount';
  }

  @override
  String get pendingRefundsTitle => 'Pending refunds';

  @override
  String get pendingRefundsSubtitle => 'Refunds requested but not yet received';

  @override
  String get pendingRefundsEmpty => 'No pending refunds';

  @override
  String pendingRefundsCount(int count) {
    return '$count on the way';
  }

  @override
  String get pickTypeTitle => 'Choose type';

  @override
  String get noteEditTitle => 'Edit note';

  @override
  String get transferNeedsTwoAccounts =>
      'Transfers need two different accounts; add a destination account first.';

  @override
  String get deleteEntryTitle => 'Delete this transaction?';

  @override
  String get deleteEntryMessage =>
      'This cannot be undone; the locally saved record will be removed.';

  @override
  String get todayLabel => 'Today';

  @override
  String get yesterdayLabel => 'Yesterday';

  @override
  String get selectAll => 'Select all';

  @override
  String get changeCategoryShort => 'Category';

  @override
  String get changeAccountShort => 'Account';

  @override
  String get budgetSettingsTitle => 'Budget settings';

  @override
  String yearMonth(DateTime month) {
    final intl.DateFormat monthDateFormat = intl.DateFormat(
      'MMM y',
      localeName,
    );
    final String monthString = monthDateFormat.format(month);

    return '$monthString';
  }

  @override
  String get budgetUsed => 'Used';

  @override
  String get budgetOverspentThisMonth => 'Over budget this month';

  @override
  String get budgetAvailableThisMonth => 'Available this month';

  @override
  String get budgetMonthExpense => 'This month\'s spending';

  @override
  String get budgetOverspentThisPeriod => 'Over budget this period';

  @override
  String get budgetAvailableThisPeriod => 'Available this period';

  @override
  String get budgetPeriodExpense => 'This period\'s spending';

  @override
  String get budgetCycleStartDayTitle => 'Budget cycle start day';

  @override
  String budgetCycleStartDayOption(int day) {
    return 'Day $day of each month';
  }

  @override
  String get budgetCycleNaturalMonth => 'Day 1 (calendar month)';

  @override
  String budgetCycleRange(DateTime start, DateTime end) {
    final intl.DateFormat startDateFormat = intl.DateFormat.MMMd(localeName);
    final String startString = startDateFormat.format(start);
    final intl.DateFormat endDateFormat = intl.DateFormat.MMMd(localeName);
    final String endString = endDateFormat.format(end);

    return '$startString – $endString';
  }

  @override
  String get periodExpenseCategories => 'This period\'s expense categories';

  @override
  String get periodEnded => 'Period ended';

  @override
  String periodTotalDays(int days) {
    return '$days days this period';
  }

  @override
  String get lastPeriodExpense => 'Last period\'s spending';

  @override
  String budgetUsageLinePeriod(String percent, String delta) {
    return 'Budget usage $percent%, $delta vs last period';
  }

  @override
  String get deltaFlatVsLastPeriod => 'Same as last period';

  @override
  String deltaMoreVsLastPeriod(String amount) {
    return '$amount more than last period';
  }

  @override
  String deltaLessVsLastPeriod(String amount) {
    return '$amount less than last period';
  }

  @override
  String get widgetPeriodBudgetAvailable => 'Budget left this period';

  @override
  String get widgetPeriodBudgetOverspent => 'Over budget this period';

  @override
  String get budgetOverAmountLabel => 'Over budget';

  @override
  String get budgetRemainingQuota => 'Remaining';

  @override
  String get budgetAmountLabel => 'Budget amount';

  @override
  String get categoryBudgetTitle => 'Category budgets';

  @override
  String get monthExpenseCategories => 'This month\'s expense categories';

  @override
  String get noExpenseCategories => 'No expense categories yet';

  @override
  String get setMonthBudgetTitle => 'Set this month\'s budget';

  @override
  String get monthBudgetAmountLabel => 'Monthly budget amount';

  @override
  String get dailyBudgetTitle => 'Daily budget';

  @override
  String get dailyBudgetNotSet => 'No daily limit set — tap to configure';

  @override
  String dailyBudgetLimitLabel(String amount) {
    return 'Daily limit $amount';
  }

  @override
  String get dailyBudgetTodaySpent => 'Spent today';

  @override
  String get dailyBudgetTodayLeft => 'Left today';

  @override
  String get dailyBudgetTodayOver => 'Over today';

  @override
  String get setDailyBudgetTitle => 'Set daily budget';

  @override
  String get dailyBudgetAmountLabel => 'Daily budget amount';

  @override
  String setCategoryBudgetTitle(String category) {
    return 'Set $category budget';
  }

  @override
  String get categoryBudgetAmountLabel => 'Category budget amount';

  @override
  String get budgetHistoryTitle => 'Budget history';

  @override
  String get last12MonthsSub => 'Last 12 months';

  @override
  String get monthSummary => 'Monthly summary';

  @override
  String get last6MonthsTrend => '6-month trend';

  @override
  String get budgetLegend => 'Budget';

  @override
  String expenseAmountLabel(String amount) {
    return 'Spent $amount';
  }

  @override
  String get historyCompare => 'History comparison';

  @override
  String get lastMonthExpense => 'Last month\'s spending';

  @override
  String get noExpenseYet => 'No spending';

  @override
  String get compareBaseline => 'Comparison baseline';

  @override
  String budgetUsageLine(String percent, String delta) {
    return 'Budget usage $percent%, $delta vs last month';
  }

  @override
  String get notSetBudget => 'No budget set';

  @override
  String overBy(String amount) {
    return 'Over by $amount';
  }

  @override
  String remainingAmount(String amount) {
    return '$amount left';
  }

  @override
  String budgetHistoryLine(String budget, String expense, String percent) {
    return 'Budget $budget · Spent $expense · $percent% used';
  }

  @override
  String get categoryBudgetOk => 'Category budgets on track';

  @override
  String categoryOverspent(String category) {
    return '$category over budget';
  }

  @override
  String categoryNearBudget(String category) {
    return '$category near budget';
  }

  @override
  String categoryBudgetOkDesc(int count) {
    return '$count category budgets set; none is close to overspending.';
  }

  @override
  String categoryOverspentDesc(String amount, String percent) {
    return 'Over by $amount; $percent% used this month.';
  }

  @override
  String categoryNearDesc(String amount, String percent) {
    return '$amount left; $percent% used this month.';
  }

  @override
  String catNoBudgetLine(String amount) {
    return 'No budget · spent $amount this month';
  }

  @override
  String catRemainLine(String amount, String percent) {
    return '$amount left · $percent% used';
  }

  @override
  String catOverLine(String amount, String percent) {
    return 'Over by $amount · $percent% used';
  }

  @override
  String get lastMonthNone => 'No spending last month';

  @override
  String lastMonthAmount(String amount) {
    return 'Last month $amount';
  }

  @override
  String get setLabel => 'Set';

  @override
  String get monthEnded => 'Month ended';

  @override
  String remainingDaysInclToday(int days) {
    return '$days days left incl. today';
  }

  @override
  String monthTotalDays(int days) {
    return '$days days this month';
  }

  @override
  String get budgetTipNoneTitle => 'No budget yet';

  @override
  String get budgetTipNoneDesc =>
      'Once you set this month\'s budget, progress, remaining quota, and daily allowance show here and on Home.';

  @override
  String get budgetTipOverTitle => 'Budget exceeded';

  @override
  String budgetTipOverDesc(String amount) {
    return 'Spending exceeds the budget by $amount; further spending still counts toward this month.';
  }

  @override
  String get budgetTipNearTitle => 'Budget nearly used up';

  @override
  String budgetTipNearDesc(String percent, String amount) {
    return '$percent% of this month\'s budget used; $amount left.';
  }

  @override
  String get budgetTipOkTitle => 'Budget on track';

  @override
  String budgetTipOkDesc(String amount) {
    return 'At the current pace, about $amount per day is available for the rest of the month.';
  }

  @override
  String get budgetTipEndedTitle => 'Month settled';

  @override
  String get budgetTipEndedDesc =>
      'This month has ended; switch months to review or adjust budgets.';

  @override
  String get deltaFlatVsLastMonth => 'Same as last month';

  @override
  String deltaMoreVsLastMonth(String amount) {
    return '$amount more than last month';
  }

  @override
  String deltaLessVsLastMonth(String amount) {
    return '$amount less than last month';
  }

  @override
  String get usageFlat => 'flat';

  @override
  String usageUp(String points) {
    return 'up $points pts';
  }

  @override
  String usageDown(String points) {
    return 'down $points pts';
  }

  @override
  String get statAnalysisTitle => 'Analytics';

  @override
  String get pickTimeRange => 'Select time range';

  @override
  String get okLabel => 'OK';

  @override
  String get customRange => 'Custom';

  @override
  String get overviewTitle => 'Overview';

  @override
  String get yoyMomTitle => 'YoY · MoM';

  @override
  String get yoyMomDesc =>
      'MoM compares to last month; YoY to the same month last year';

  @override
  String get momLabel => 'MoM';

  @override
  String get yoyLabel => 'YoY';

  @override
  String get billingCycleComparisonTitle => 'Billing-cycle YoY · MoM';

  @override
  String get billingCycleComparisonDesc =>
      'Compares net spending using the selected credit account\'s actual billing cycles';

  @override
  String get previousBillingCycleSpending => 'Previous-cycle net spending';

  @override
  String get sameBillingCycleLastYear => 'Same cycle last year';

  @override
  String reportChangeIncreased(String amount) {
    return 'Up $amount';
  }

  @override
  String reportChangeDecreased(String amount) {
    return 'Down $amount';
  }

  @override
  String get reportChangeUnchanged => 'No change';

  @override
  String reportChangeWithRatio(String change, String ratio) {
    return '$change · $ratio';
  }

  @override
  String get monthlyTrendTitle => 'Monthly trend';

  @override
  String get categoryRank => 'Category ranking';

  @override
  String get rankGroupCategory => 'Category';

  @override
  String get rankGroupSubCategory => 'Subcategory';

  @override
  String get rankGroupTag => 'Tag';

  @override
  String get rankGroupTagProjectScene => 'Tag / project / context';

  @override
  String get rankGroupAccount => 'Account';

  @override
  String get rankGroupMerchant => 'Merchant';

  @override
  String get reportGroupingLabel => 'Ranking dimension';

  @override
  String get reportPickCreditAccount => 'Choose credit account cycle';

  @override
  String get reportAllCurrencyAccounts => 'Combine all currency accounts';

  @override
  String get accountRank => 'Account ranking';

  @override
  String get merchantRank => 'Merchant ranking';

  @override
  String get noAccountRankData => 'No account data';

  @override
  String get noAccountRankDesc =>
      'No records can be summarized by account in this time range.';

  @override
  String get noMerchantData => 'No merchant data';

  @override
  String get noMerchantDesc =>
      'Imported statements and automatically recognized merchants will be summarized here.';

  @override
  String get merchantRankCoverageNote =>
      'Only transactions with structured merchant data are ranked; shares still use all transactions of this type as the denominator';

  @override
  String get deletedAccountLabel => 'Deleted account';

  @override
  String get tagRank => 'Tag ranking';

  @override
  String get tagRankOverlapNote =>
      'An entry can carry multiple tags, so the percentages may add up to more than 100%';

  @override
  String subCategoryOf(String name) {
    return 'Subcategories of \"$name\"';
  }

  @override
  String noDimData(String dim) {
    return 'No $dim data';
  }

  @override
  String chartTrendSemantics(int count) {
    return 'Line chart with $count data points; tap or swipe to read each value.';
  }

  @override
  String chartBarSemantics(int count) {
    return 'Bar chart with $count items; tap or swipe to read each value.';
  }

  @override
  String noDimDesc(String dim) {
    return 'No $dim records in this time range.';
  }

  @override
  String get reportsSubtitle => 'Budget & stats';

  @override
  String get noCategoryData => 'No category data';

  @override
  String get noCategoryDesc =>
      'Expense records will show a category ranking here.';

  @override
  String get thisYearLabel => 'This year';

  @override
  String get noTagData => 'No tag data';

  @override
  String get noTagDesc =>
      'Tag your transactions to see spending summarized by tag.';

  @override
  String get overBudgetLabel => 'Over budget';

  @override
  String get remainingBudgetLabel => 'Remaining budget';

  @override
  String get expenseOnlyNote => 'Expenses only';

  @override
  String usedPercent(String percent) {
    return '$percent% used';
  }

  @override
  String get monthBudgetLabel => 'This month\'s budget';

  @override
  String countItems(int count) {
    return '$count';
  }

  @override
  String overCountLabel(int count) {
    return '$count over budget';
  }

  @override
  String get normalLabel => 'OK';

  @override
  String get othersLabel => 'Others';

  @override
  String tagShareOfExpense(String percent) {
    return '$percent% of spending';
  }

  @override
  String get bookkeepingDays => 'Days tracked';

  @override
  String get bookkeepingYears => 'Years tracked';

  @override
  String get reminderPickTime => 'Choose reminder time';

  @override
  String get reminderAccountRepaymentDate => 'Repayment reminder date';

  @override
  String get reminderRepaymentOnDueDate => 'On the due date';

  @override
  String reminderRepaymentDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days before',
      one: '$days day before',
    );
    return '$_temp0';
  }

  @override
  String get reminderAccountRepaymentTime => 'Repayment reminder time';

  @override
  String reminderRepaymentUsesDefault(String value) {
    return 'Default · $value';
  }

  @override
  String get reminderRestoreDefaultTime => 'Use default';

  @override
  String get reminderTitle => 'Daily reminder';

  @override
  String get reminderDaily => 'Daily reminder';

  @override
  String get reminderDailyDescription =>
      'Remind me to record today\'s spending at the chosen time';

  @override
  String get reminderSectionDaily => 'Daily tracking';

  @override
  String get reminderSectionFinancial => 'Credit account alerts';

  @override
  String get reminderCycleBudget => 'Cycle budget alerts';

  @override
  String get reminderCycleBudgetDescription =>
      'Alert at 80%, reached, and over budget';

  @override
  String get reminderStatementDate => 'Statement date reminders';

  @override
  String get reminderStatementDateDescription =>
      'Remind me before a credit account statement is issued';

  @override
  String get reminderRepaymentDue => 'Payment due reminders';

  @override
  String get reminderRepaymentDueDescription =>
      'Alert when an unpaid statement is approaching its due date';

  @override
  String get reminderStatementReminderDate => 'Statement reminder date';

  @override
  String get reminderDefaultRepaymentDate => 'Default repayment reminder date';

  @override
  String get reminderOnDate => 'On the day';

  @override
  String reminderAdvanceDaysValue(int days) {
    return '$days days before';
  }

  @override
  String get reminderTimeLabel => 'Reminder time';

  @override
  String get reminderFinancialPreview => 'Upcoming credit account status';

  @override
  String get reminderScheduleDraftPreview =>
      'The reminder times below are a preview. Save to apply changes.';

  @override
  String get reminderNextDatesDisabled =>
      'Next reminder: statement and payment reminders are off';

  @override
  String get reminderNextDatesNone => 'Next reminder: none scheduled';

  @override
  String reminderNextScheduled(DateTime date, String time, String type) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Next reminder: $dateString $time · $type';
  }

  @override
  String get reminderNoCreditAccounts =>
      'No credit account has both statement and payment rules configured yet.';

  @override
  String get reminderStatementToday => 'Statement is issued today';

  @override
  String reminderDaysUntilStatement(int days) {
    return 'Statement in $days days';
  }

  @override
  String get reminderDueToday => 'Payment is due today';

  @override
  String reminderDaysUntilDue(int days) {
    return 'Payment due in $days days';
  }

  @override
  String reminderDueOverdue(int days) {
    return 'Overdue by $days days';
  }

  @override
  String reminderBilledAmount(String amount) {
    return 'Current statement $amount';
  }

  @override
  String reminderOutstandingAmount(String amount) {
    return 'Outstanding $amount';
  }

  @override
  String get reminderSettled => 'Current statement settled';

  @override
  String get reminderMissingRate =>
      'A missing exchange rate prevents the total from being calculated';

  @override
  String reminderBudgetWarning(int percent) {
    return '$percent% of cycle budget used';
  }

  @override
  String reminderBudgetUsage(int percent) {
    return '$percent% of cycle budget used';
  }

  @override
  String get reminderBudgetReached => 'Cycle budget reached';

  @override
  String reminderBudgetExceeded(String amount) {
    return 'Cycle budget exceeded by $amount';
  }

  @override
  String get reminderDescSupported =>
      'Reminders are calculated and delivered only on this device. Cycle budget alerts fire at 80%, reached, and over budget; statement and payment reminders use the selected lead time and clock time. Some phones (Xiaomi / Huawei / OPPO / vivo, etc.) restrict background apps; if reminders never arrive, allow notifications in system settings and add this app to battery / autostart allowlists. Use \"Send a test notification\" below to verify delivery.';

  @override
  String get reminderDescUnsupported =>
      'Local notifications aren\'t supported on this platform; this setting only works on Android / iOS phones.';

  @override
  String reminderDailyAt(String time) {
    return 'Daily $time';
  }

  @override
  String get recurringTitle => 'Recurring';

  @override
  String get recurringSubtitle =>
      'Due entries are recorded automatically when the app opens';

  @override
  String get recurringAddTooltip => 'New rule';

  @override
  String get recurringEmpty =>
      'No recurring rules yet. Tap + at top right to add one,\ne.g. monthly rent or salary.';

  @override
  String nextRun(String date) {
    return 'Next $date';
  }

  @override
  String get recurringNewTitle => 'New recurring rule';

  @override
  String get recurringEditTitle => 'Edit recurring rule';

  @override
  String get recurringDeleteTooltip => 'Delete rule';

  @override
  String get recurringDeleteTitle => 'Delete this recurring rule?';

  @override
  String get recurringDeleteMessage =>
      'This rule cannot be restored once deleted.';

  @override
  String get tapToFill => 'Tap to set';

  @override
  String get addAccountFirst => 'Add an account first';

  @override
  String get frequencyLabel => 'Frequency';

  @override
  String get startDateLabel => 'Start date';

  @override
  String get pickFrequencyTitle => 'Choose frequency';

  @override
  String get skipLabel => 'Skip';

  @override
  String get startBookkeeping => 'Start';

  @override
  String get nextStep => 'Next';

  @override
  String get onboardWelcomeTitle => 'Welcome to Veri Fin';

  @override
  String get onboardWelcomeDesc =>
      'A completely free, local-first budgeting app where your data stays yours.\n\nYour records live only on this device and are never uploaded; you can export a JSON backup anytime or encrypt and upload it to your own WebDAV.\n\nA few quick steps will get you started.';

  @override
  String get onboardAccountTitle => 'Create your first account';

  @override
  String get onboardAccountDesc =>
      'Accounts are the basis of bookkeeping, e.g. \"Cash\" or \"Salary card\". Just enter a name and current balance — you can also add accounts later on the Assets page.';

  @override
  String get onboardAccountNameLabel => 'Account name (optional)';

  @override
  String get onboardAccountNameHint => 'e.g. Cash / Salary card';

  @override
  String get onboardBalanceLabel => 'Current balance (optional)';

  @override
  String get onboardBudgetDesc =>
      'With a monthly budget set, Home and Reports show budget progress to help control spending. Leave blank to skip; you can change it anytime from the budget card on Home.';

  @override
  String get onboardBudgetLabel => 'This month\'s budget (optional)';

  @override
  String get onboardBudgetHint => 'e.g. 3000';

  @override
  String get onboardDoneTitle => 'All set';

  @override
  String get onboardDoneDesc =>
      'Tap the + button at the bottom right of Home to record an entry.\n\nOn the Me page you can manage ledgers, categories, tags and recurring entries, view analytics, and set reminders and backups.\n\nHappy budgeting!';

  @override
  String legalUpdated(String date) {
    return 'Updated: $date';
  }

  @override
  String get privacyAndTerms => 'Privacy Policy & Terms';

  @override
  String get agreeContinue => 'Agree and continue';

  @override
  String get disagreeExit => 'Disagree and exit';

  @override
  String get legalPrivacyPolicy => 'Privacy Policy';

  @override
  String get legalUserAgreement => 'Terms of Service';

  @override
  String get profileCenterSubtitle => 'Profile';

  @override
  String get settingsTooltip => 'Settings';

  @override
  String get entryCountStat => 'Transactions';

  @override
  String get bookkeepingMgmt => 'Bookkeeping';

  @override
  String get ledgerLabel => 'Ledgers';

  @override
  String get categoryMgmt => 'Categories';

  @override
  String get tagMgmt => 'Tags';

  @override
  String countRules(int count) {
    return '$count rules';
  }

  @override
  String get dataAndTools => 'Data & tools';

  @override
  String get reportShort => 'Reports';

  @override
  String get notEnabled => 'Off';

  @override
  String get dataManagement => 'Data management';

  @override
  String get backupRestoreShort => 'Backup / restore';

  @override
  String currentBookLabel(String name) {
    return 'Current: $name';
  }

  @override
  String get bookAdd => 'New ledger';

  @override
  String get bookNameLabel => 'Ledger name';

  @override
  String get defaultBookLabel => 'Default ledger';

  @override
  String get bookActions => 'Ledger actions';

  @override
  String get defaultBookUndeletable => 'Default ledger can\'t be deleted';

  @override
  String get bookRenameTitle => 'Rename ledger';

  @override
  String get bookDeleteTitle => 'Delete ledger?';

  @override
  String bookDeleteMessage(String name) {
    return 'Ledger \"$name\" and its transactions will be deleted. This cannot be undone.';
  }

  @override
  String get categoryMgmtSubtitle =>
      'Multi-level categories for entries and statistics';

  @override
  String get addTopCategory => 'New top-level category';

  @override
  String addCategoryTitle(String type) {
    return 'New $type category';
  }

  @override
  String addSubCategoryTitle(String parent) {
    return 'New subcategory under \"$parent\"';
  }

  @override
  String get categoryNameLabel => 'Category name';

  @override
  String get viewCategoryEntries => 'View transactions';

  @override
  String get changeIcon => 'Change icon';

  @override
  String get addSubCategory => 'New subcategory';

  @override
  String get moveTo => 'Move to…';

  @override
  String get deleteCategory => 'Delete category';

  @override
  String get noMoveTarget => 'No available destination';

  @override
  String moveCategoryTitle(String name) {
    return 'Move \"$name\" to';
  }

  @override
  String get topCategory => 'Top level';

  @override
  String get cannotMoveHere => 'Can\'t move the category here';

  @override
  String get mergeCategory => 'Merge into another category';

  @override
  String mergeCategoryPickTitle(String name) {
    return 'Merge \"$name\" into';
  }

  @override
  String get mergeCategoryConfirmTitle => 'Merge category?';

  @override
  String mergeCategoryConfirmMessage(String source, int count, String target) {
    return '$count transactions in \"$source\" will be moved into \"$target\", then \"$source\" will be deleted. This can\'t be undone.';
  }

  @override
  String get mergeCategoryConfirmButton => 'Merge';

  @override
  String mergedCategoryResult(int count, String target) {
    return 'Moved $count transactions into \"$target\"';
  }

  @override
  String get mergeCategoryFailed => 'Can\'t merge this category';

  @override
  String get renameCategoryTitle => 'Rename category';

  @override
  String get pickIconTitle => 'Choose icon';

  @override
  String get iconSectionBuiltin => 'Built-in icons';

  @override
  String get iconSectionEmoji => 'Emoji';

  @override
  String get iconEmojiHint => 'Type or paste an emoji';

  @override
  String get iconEmojiUse => 'Use';

  @override
  String get systemCategoryUndeletable => 'System categories can\'t be deleted';

  @override
  String categoryInUse(int count) {
    return '$count transactions use this category; it can\'t be deleted';
  }

  @override
  String categoryUsedByRecurring(int count) {
    return 'This category is used by $count recurring rule(s); update or delete them first';
  }

  @override
  String get moveSubFirst => 'Move or delete its subcategories first';

  @override
  String get keepOneCategory => 'Keep at least one category';

  @override
  String get deleteCategoryTitle => 'Delete category?';

  @override
  String deleteCategoryMessage(String name) {
    return 'Category \"$name\" cannot be restored once deleted.';
  }

  @override
  String get categoryUndeletable => 'This category can\'t be deleted right now';

  @override
  String catSubChildren(String type, int children, int count) {
    return '$type · $children subcategories · $count entries';
  }

  @override
  String catSubPlain(String type, int count) {
    return '$type · $count transactions';
  }

  @override
  String get tagMgmtSubtitle => 'Add multiple tags to entries';

  @override
  String get tagGroupProject => 'Project';

  @override
  String get tagGroupScene => 'Context';

  @override
  String get tagGroupPurpose => 'Purpose';

  @override
  String get tagGroupPerson => 'Person';

  @override
  String get tagGroupPlace => 'Place';

  @override
  String get tagGroupCustom => 'Custom';

  @override
  String get tagGroupAdd => 'Add dimension';

  @override
  String get tagGroupChoose => 'Choose dimension';

  @override
  String get tagGroupMode => 'Selection mode';

  @override
  String get tagGroupSingle => 'Single';

  @override
  String get tagGroupMultiple => 'Multiple';

  @override
  String get tagRulePlaceContains => 'Source text contains place';

  @override
  String get tagRuleStartDate => 'Start date';

  @override
  String get tagRuleEndDate => 'End date';

  @override
  String get tagReportDimensionFilter => 'Filter tag dimensions';

  @override
  String get tagReportCategoryFilter => 'Filter category';

  @override
  String get tagTemplatesTitle => 'Tag templates';

  @override
  String get tagTemplateSave => 'Save template';

  @override
  String get tagTemplateName => 'Template name';

  @override
  String get tagAliasAdd => 'Add alias';

  @override
  String get tagArchive => 'Archive tag';

  @override
  String get tagRestore => 'Restore tag';

  @override
  String get tagArchivedLabel => 'Archived';

  @override
  String get tagMerge => 'Merge tags';

  @override
  String get tagMergeTarget => 'Choose target tag';

  @override
  String tagMergeConfirm(String source, String target) {
    return 'Merge “$source” into “$target”? Existing entries keep their tag IDs; display and reports use the target tag.';
  }

  @override
  String get projectsTitle => 'Projects';

  @override
  String get projectsEmpty => 'No projects yet. Tap + to add one.';

  @override
  String get projectAdd => 'Add project';

  @override
  String get projectEdit => 'Edit project';

  @override
  String get projectName => 'Project name';

  @override
  String get projectBudget => 'Project budget (ledger base currency)';

  @override
  String get projectNote => 'Notes';

  @override
  String get projectStatus => 'Project status';

  @override
  String get projectStatusActive => 'Active';

  @override
  String get projectStatusCompleted => 'Completed';

  @override
  String get projectStatusArchived => 'Archived';

  @override
  String get projectInvalid => 'Check the project name, budget, and date range';

  @override
  String get projectCategoryBreakdown => 'Spending breakdown';

  @override
  String projectSpent(String amount) {
    return 'Spent $amount';
  }

  @override
  String projectRemaining(String amount) {
    return 'Remaining $amount';
  }

  @override
  String projectBudgetValue(String amount) {
    return 'Budget $amount';
  }

  @override
  String projectStartValue(String date) {
    return 'Starts $date';
  }

  @override
  String projectEndValue(String date) {
    return 'Ends $date';
  }

  @override
  String projectEntries(int count) {
    return '$count linked entries';
  }

  @override
  String get tagAdd => 'New tag';

  @override
  String get tagsEmpty => 'No tags yet; tap + at top right';

  @override
  String get deleteTag => 'Delete tag';

  @override
  String get tagRenameTitle => 'Rename tag';

  @override
  String get tagDeleteTitle => 'Delete tag?';

  @override
  String tagDeleteInUse(String name, int count) {
    return 'Tag \"$name\" is used by $count transactions; deleting removes it from them.';
  }

  @override
  String tagDeleteMessage(String name) {
    return 'Tag \"$name\" cannot be restored once deleted.';
  }

  @override
  String get personalInfo => 'Personal info';

  @override
  String get profileAvatarTitle => 'Profile photo';

  @override
  String get profileChangeAvatar => 'Tap to change photo';

  @override
  String get profileBasicSection => 'Basic details';

  @override
  String get profileDetailsSection => 'More details';

  @override
  String get nicknameLabel => 'Nickname';

  @override
  String get nicknameEmptyTitle => 'No nickname set';

  @override
  String get nicknameEmptyMessage =>
      'You haven\'t set a nickname. The default \"Veri Fin\" will be used. Save anyway?';

  @override
  String get bioLabel => 'Bio';

  @override
  String get genderLabel => 'Gender';

  @override
  String get birthdayLabel => 'Birthday';

  @override
  String get birthdayClear => 'Clear birthday';

  @override
  String get cityLabel => 'City';

  @override
  String get occupationLabel => 'Occupation';

  @override
  String get pickGenderTitle => 'Choose gender';

  @override
  String get cropAvatarTitle => 'Crop avatar';

  @override
  String get avatarGenerating => 'Generating avatar…';

  @override
  String get profileDefaultBio => 'Completely free · Own your data';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsSectionAmountDisplay => 'Amount display';

  @override
  String get settingsSectionGeneral => 'General';

  @override
  String get settingsSectionBookkeeping => 'Bookkeeping';

  @override
  String get settingsSectionAbout => 'About';

  @override
  String get themeMode => 'Theme';

  @override
  String get hapticsLabel => 'Haptic feedback';

  @override
  String get numberPadLayoutLabel => 'Number pad layout';

  @override
  String get numberPadLayoutPickerTitle => 'Choose number pad layout';

  @override
  String get numberPadLayoutStandard => 'Standard layout';

  @override
  String get numberPadLayoutPhone => 'Phone layout';

  @override
  String get amountTwoDecimalsLabel => 'Two decimal places';

  @override
  String get amountTwoDecimalsDesc =>
      'Always show amounts with two decimals (e.g. 12 becomes 12.00)';

  @override
  String get moneyUnitStyleLabel => 'Currency unit style';

  @override
  String get moneyUnitStyleSymbol => 'Symbol after (100 \$)';

  @override
  String get moneyUnitStyleCode => 'Code before (USD 100)';

  @override
  String get hideSingleCurrencyUnitLabel => 'Hide unit for one currency';

  @override
  String get hideSingleCurrencyUnitDesc =>
      'Hide the currency unit when a ledger uses only one currency (amounts, headers, card badges, AI answers)';

  @override
  String get runningBalanceLabel => 'Show running balance';

  @override
  String get runningBalanceDesc =>
      'Show the account balance after each entry in the transaction list';

  @override
  String runningBalancePrefix(Object amount) {
    return 'Balance $amount';
  }

  @override
  String moneyUnitLabel(String unit) {
    return 'Unit: $unit';
  }

  @override
  String get autoSuggestLabel => 'Auto-fill from history';

  @override
  String get autoSuggestDesc =>
      'Fill in type, category, tags and note for a new entry based on your past entries';

  @override
  String get appLockLabel => 'App lock';

  @override
  String get enabledLabel => 'On';

  @override
  String get checkUpdate => 'Check for updates';

  @override
  String get viewLabel => 'View';

  @override
  String get themePickerTitle => 'Choose theme';

  @override
  String get dataMgmtSubtitle => 'Back up and restore local data';

  @override
  String get exportData => 'Export to file';

  @override
  String get jsonBackup => 'Save to system Downloads';

  @override
  String get importData => 'Restore from file';

  @override
  String get restoreFromFile => 'Pick a backup file';

  @override
  String get importFromSheets => 'Import bills';

  @override
  String get dataSectionLocalBackup => 'Local backup';

  @override
  String get dataSectionMaintenance => 'Maintenance';

  @override
  String get downloadCsvTemplate => 'Download CSV template';

  @override
  String get excelHint => 'Excel can save as CSV';

  @override
  String get importBillFile => 'Import bill file';

  @override
  String get importBillFileHint => 'Alipay / WeChat / Mint';

  @override
  String get selectBillSource => 'Choose bill source';

  @override
  String get selectBillSourceHint =>
      'Pick the platform first, then its exported file — avoids format mis-detection';

  @override
  String get selectBillSourceNotice =>
      'Limited by each platform\'s export fields, some account details (balance, type, card number) may not exactly match the original app. You can review and adjust them on the import preview page.';

  @override
  String get platformAlipay => 'Alipay';

  @override
  String get platformAlipayHint => 'Transaction detail CSV';

  @override
  String get platformWechat => 'WeChat Pay';

  @override
  String get platformWechatHint => 'Payment bill xlsx';

  @override
  String get platformMint => 'Mint (Bohe)';

  @override
  String get platformMintHint => 'Bill CSV';

  @override
  String get platformYimuBill => 'YiMu · Bills';

  @override
  String get platformYimuBillHint => 'Bill export (.xls)';

  @override
  String get platformYimuTransfer => 'YiMu · Transfers';

  @override
  String get platformYimuTransferHint => 'Transfer export (.xls)';

  @override
  String get platformQianji => 'Qianji';

  @override
  String get platformQianjiHint => 'Detail export CSV';

  @override
  String get platformTally => 'Tally';

  @override
  String get platformTallyHint => 'Backup zip';

  @override
  String get platformCsvTemplate => 'CSV template';

  @override
  String get platformCsvTemplateHint => 'Veri Fin CSV template';

  @override
  String get importGroupSoftware => 'Apps / payment platforms';

  @override
  String get importGroupCsv => 'CSV file';

  @override
  String billImportGuideTitle(String source) {
    return 'How to export $source bills';
  }

  @override
  String get alipayImportGuide =>
      'In Alipay: Me → Bills → top-right \"…\" → Issue transaction statement → For personal reconciliation → pick a date range. The CSV arrives by email; download it to your phone, then choose it here.\n\nNon-income/expense rows (repayments, investments, transfers) are skipped automatically to avoid double counting. Menu paths may vary by app version.';

  @override
  String get wechatImportGuide =>
      'In WeChat: Me → Services → Wallet → Bills → top-right FAQ → Download bill → For personal reconciliation → pick a date range. The xlsx arrives by email; download it to your phone, then choose it here.\n\nNeutral transactions (withdrawals, investments, repayments) are skipped automatically. Menu paths may vary by app version.';

  @override
  String get mintImportGuide =>
      'In Mint (Bohe): Me → ledger/data settings → Export bill (CSV), save it to your phone, then choose it here. Menu paths may vary by app version.';

  @override
  String get yimuBillImportGuide =>
      'In YiMu (一木记账): Me → Import/Export → Export data → Export bills, choose Excel (.xls) and save it to your phone, then choose it here.\n\nImports income/expense bills only; categories use the second-level category. For transfers, use the separate \"YiMu · Transfers\" entry. Menu paths may vary by app version.';

  @override
  String get yimuTransferImportGuide =>
      'In YiMu (一木记账): Me → Import/Export → Export data → Export transfers, choose Excel (.xls) and save it to your phone, then choose it here.\n\nImports transfer records, keeping both accounts and the fee. For income/expense bills, use the separate \"YiMu · Bills\" entry. Menu paths may vary by app version.';

  @override
  String get qianjiImportGuide =>
      'In Qianji (钱迹): Me → Settings → Backup & export → Export bills → choose the \"CSV\" (detail) format with the \"All\" time range. You get a .csv file starting with \"QianJi\"; save it to your phone, then choose it here.\n\nExpense, income, transfer, credit-card repayment, refund and reimbursement are all imported: refunds offset the original expense via their linked bill (net = original − refund); categories restore the two-level hierarchy and tags are imported too. Qianji\'s debt/loan records (lend, collect, interest, etc.) are NOT imported — this app has no debt feature and can\'t represent them faithfully; they are mostly \"pay then get repaid\" round-trips, so skipping them doesn\'t affect your real income/expense. Menu paths may vary by app version.';

  @override
  String get tallyImportGuide =>
      'In Tally (记账): Settings → Data backup & restore → Export backup, which produces a .zip file starting with \"Tally\". Save it to your phone, then choose it here.\n\nPick the backup zip rather than the CSV bill export: the backup keeps exact transaction times, and income/expense/transfers, first- and second-level categories, accounts and notes are all imported (categories use the second-level category). Menu paths may vary by app version.';

  @override
  String get csvTemplateImportGuide =>
      'Download the CSV template first. For a foreign-currency transaction, provide its currency plus either the base amount or rate; cross-currency transfers also need the actual amount at both ends. Columns from other apps are rejected.';

  @override
  String get billImportCommonNote =>
      'Transactions are appended to the current ledger; unmatched accounts and categories are created by name. Nothing is deleted.';

  @override
  String get backupToLocalDir => 'Back up to local folder';

  @override
  String get backupDirLabel => 'Backup folder';

  @override
  String get notChosen => 'Not chosen';

  @override
  String get backupNow => 'Back up now';

  @override
  String get clearBackupDir => 'Clear backup folder';

  @override
  String get clearBackupDirConfirm =>
      'You will need to pick a backup folder again. Backup files already exported are not deleted.';

  @override
  String get stopLocalBackup => 'Stops local backups';

  @override
  String get autoBackup => 'Auto backup';

  @override
  String get backupFrequencyLabel => 'Backup frequency';

  @override
  String get backupIntervalLabel => 'Backup interval';

  @override
  String everyNHoursLabel(int n) {
    return 'Every $n hours';
  }

  @override
  String get retentionLabel => 'Copies to keep';

  @override
  String latestNCopies(int n) {
    return 'Latest $n';
  }

  @override
  String get backupEncryption => 'Backup encryption';

  @override
  String get encryptionKey => 'Encryption key';

  @override
  String get clearEncryptionKey => 'Clear encryption key';

  @override
  String get noEncryptHint => 'Future backups unencrypted';

  @override
  String get webdavSection => 'WebDAV cloud backup';

  @override
  String get webdavServer => 'WebDAV server';

  @override
  String get configuredLabel => 'Configured';

  @override
  String get notConfigured => 'Not configured';

  @override
  String get uploadToWebdav => 'Upload to WebDAV';

  @override
  String get uploadNow => 'Upload now';

  @override
  String get restoreFromWebdav => 'Restore from WebDAV';

  @override
  String get chooseBackup => 'Choose backup';

  @override
  String get autoUploadWebdav => 'Auto-upload to WebDAV';

  @override
  String get clearWebdav => 'Clear WebDAV config';

  @override
  String get disconnectLabel => 'Disconnect';

  @override
  String get resetData => 'Reset data';

  @override
  String get deleteAllLocal => 'Deletes all local data';

  @override
  String get neverBackedUp => 'Never backed up';

  @override
  String lastBackupAt(String time) {
    return 'Last $time';
  }

  @override
  String chosenBackupDir(String label) {
    return 'Backup folder selected: $label';
  }

  @override
  String backedUpFile(String name) {
    return 'Backed up: $name';
  }

  @override
  String get backupFailedRetry => 'Backup failed; please try again later';

  @override
  String get backupVerifyFailed =>
      'Backup verification failed after writing (the file may be corrupted); please retry or choose another folder';

  @override
  String get pickBackupFrequency => 'Choose auto-backup frequency';

  @override
  String get backupIntervalTitle => 'How often to back up';

  @override
  String get retentionTitle => 'How many backups to keep';

  @override
  String get encryptedSuffix => ' (encrypted)';

  @override
  String exportedTo(String hint) {
    return 'Exported local backup$hint to the Downloads folder';
  }

  @override
  String get exportFailed => 'Export failed; please try again later';

  @override
  String get enterBackupKeyTitle => 'Enter backup key';

  @override
  String get enterBackupKeyMessage =>
      'This backup is encrypted; enter the key set when it was exported.';

  @override
  String get backupKeyLabel => 'Backup key';

  @override
  String get changeKeyTitle => 'Change encryption key';

  @override
  String get setKeyTitle => 'Set encryption key';

  @override
  String get setKeyMessage =>
      'Exports and backups will be encrypted with this key; the same key is required to import. The key is stored only on this device — if forgotten, it can only be cleared and reset.';

  @override
  String get keyMinLabel => 'Key (at least 4 characters)';

  @override
  String get keyRepeatLabel => 'Repeat key';

  @override
  String get keyTooShort => 'Key must be at least 4 characters';

  @override
  String get keyMismatch => 'Keys don\'t match';

  @override
  String get keySet => 'Backup encryption key set';

  @override
  String get clearKeyTitle => 'Clear encryption key?';

  @override
  String get clearKeyMessage =>
      'New exports and backups will no longer be encrypted. Backups already encrypted with the old key still require it when importing.';

  @override
  String get clearLabel => 'Clear';

  @override
  String get webdavUrlLabel => 'Server folder URL';

  @override
  String get webdavUserLabel => 'Username';

  @override
  String get webdavPassLabel => 'Password';

  @override
  String get testingConnection => 'Testing connection…';

  @override
  String get connectionOk => 'Connection OK';

  @override
  String connectionFailed(String error) {
    return 'Connection failed: $error';
  }

  @override
  String get testConnection => 'Test connection';

  @override
  String get fillServerUrl => 'Enter the server URL';

  @override
  String get webdavSaved => 'WebDAV config saved';

  @override
  String get fabActionTitle => 'Quick-entry button';

  @override
  String get fabActionPickerTitle => 'Quick-entry button action';

  @override
  String get fabModeManual => 'Manual entry';

  @override
  String get fabModeAi => 'AI entry';

  @override
  String get fabModeManualTapAiLongPress => 'Tap: manual · Long-press: AI';

  @override
  String get defaultAccountTitle => 'Default account';

  @override
  String get defaultAccountPickerTitle => 'Default payment account';

  @override
  String get defaultAccountNone => 'No default';

  @override
  String get defaultAccountNoneHint =>
      'No account preselected when adding entries';

  @override
  String get setAsDefaultAccount => 'Set as default account';

  @override
  String get setAsDefaultAccountHint =>
      'Used as the default payment account for entries';

  @override
  String get calcIncomplete => 'Incomplete expression';

  @override
  String numberPadMax(String amount) {
    return 'Max $amount';
  }

  @override
  String get aiSettingsTitle => 'AI settings';

  @override
  String get aiConfigured => 'Configured';

  @override
  String get aiNotConfigured => 'Not set';

  @override
  String get aiChatTitle => 'AI Assistant';

  @override
  String get aiChatClearHistory => 'Clear chat history';

  @override
  String get aiChatHistoryLocalOnly =>
      'Chats stay on this device and are not included in backups';

  @override
  String get aiChatClearMessage =>
      'This deletes the current conversation and cannot be undone.';

  @override
  String get aiChatClearConfirm => 'Clear';

  @override
  String get aiChatThinking => 'Thinking…';

  @override
  String get aiChatQuerying => 'Querying…';

  @override
  String get aiChatUnconfiguredHint =>
      'Configure AI first to start asking about your finances';

  @override
  String get aiChatGoConfigure => 'Configure AI';

  @override
  String get aiChatEmptyTitle => 'Ask AI about your finances';

  @override
  String get aiChatInputHint => 'Ask about your finances…';

  @override
  String get aiChatHintTopCategory =>
      'Which categories did I spend the most on this month?';

  @override
  String get aiChatHintLargeExpense =>
      'What are my large expenses in the last 3 months?';

  @override
  String get aiChatHintMonthSummary =>
      'How\'s my income and spending this month?';

  @override
  String get aiChatNoData => 'No data';

  @override
  String get aiChatNoMatchingTx => 'No matching transactions';

  @override
  String get aiClearConfig => 'Clear configuration';

  @override
  String get aiClearConfigMessage =>
      'This clears the base URL, API key and model. You\'ll need to re-enter them to use AI features.';

  @override
  String get aiConfigCleared => 'Configuration cleared';

  @override
  String get aiSettingsIntro =>
      'Enter the request URL, API key and model of any OpenAI-compatible service. Your input is only sent to the service configured here; the config stays on this device and is not backed up.';

  @override
  String get aiBaseUrlLabel => 'Request URL (base)';

  @override
  String get aiBaseUrlHint => 'e.g. https://api.openai.com/v1';

  @override
  String get aiApiKeyLabel => 'API Key';

  @override
  String get aiModelLabel => 'Model';

  @override
  String get aiModelHint => 'e.g. gpt-4o-mini';

  @override
  String get aiFillAllFields =>
      'Please fill in the request URL, API key and model';

  @override
  String get aiSettingsSaved => 'Saved';

  @override
  String get aiToolModeTitle => 'Tool calling protocol';

  @override
  String get aiToolModeAuto => 'Auto (recommended)';

  @override
  String get aiToolModeNative => 'Native Tool Calls';

  @override
  String get aiToolModePrompt => 'Compatibility mode';

  @override
  String get aiToolModeAutoHint =>
      'Prefer native tools and fall back when unsupported';

  @override
  String get aiToolModeNativeHint => 'Always use structured Tool Calls';

  @override
  String get aiToolModePromptHint =>
      'For models or gateways without native tool support';

  @override
  String get aiDetectCapabilities => 'Detect capabilities';

  @override
  String get aiDetectingCapabilities =>
      'Checking connection, streaming, and Tool Calls…';

  @override
  String get aiConnectionReady => 'Connection successful';

  @override
  String get aiStreamingReady => 'Streaming successful';

  @override
  String get aiNativeToolsSupported => 'Native Tool Calls: supported';

  @override
  String get aiNativeToolsUnsupported =>
      'Native Tool Calls: unsupported; compatibility mode will be used';

  @override
  String get aiActualProtocolNative => 'Active protocol: native Tool Calls';

  @override
  String get aiActualProtocolPrompt => 'Active protocol: compatibility mode';

  @override
  String get aiActualProtocolAuto => 'Active protocol: automatic detection';

  @override
  String get aiCapabilityProbeNotice =>
      'Capability detection sends a few small test requests without any financial data.';

  @override
  String get aiStepRunning => 'Running';

  @override
  String get aiStepSucceeded => 'Done';

  @override
  String get aiStepFailed => 'Failed';

  @override
  String get aiStepRetrying => 'Retrying';

  @override
  String get aiToolSummary => 'Query cash-flow summary';

  @override
  String get aiToolCategoryRanking => 'Query category ranking';

  @override
  String get aiToolTagRanking => 'Query tag ranking';

  @override
  String get aiToolQueryTransactions => 'Query transactions';

  @override
  String get aiToolLargestTransactions => 'Query large transactions';

  @override
  String get aiToolTrend => 'Query cash-flow trend';

  @override
  String get aiToolCompare => 'Query month-over-month comparison';

  @override
  String get aiToolAccountsOverview => 'Query account balances';

  @override
  String get aiToolNetWorth => 'Query net worth';

  @override
  String get aiToolCreditCardBill => 'Query credit card bill';

  @override
  String get aiToolBudgetStatus => 'Query budget status';

  @override
  String get aiToolUnknown => 'Call read-only tool';

  @override
  String get aiAgentRetryTitle => 'Reconnecting';

  @override
  String get aiAgentRetryNetwork =>
      'The connection was interrupted; retrying safely';

  @override
  String get aiAgentRetryProtocol =>
      'Native Tool Calls are unsupported; switching to compatibility mode';

  @override
  String get aiAgentRetryResource =>
      'The service is temporarily busy; retrying';

  @override
  String aiStepKeyword(String keyword) {
    return 'Keyword “$keyword”';
  }

  @override
  String aiStepLimit(int count) {
    return 'Up to $count items';
  }

  @override
  String aiStepTransactionsFound(int count) {
    return 'Found $count transactions';
  }

  @override
  String aiStepItemsFound(int count) {
    return 'Received $count results';
  }

  @override
  String get aiStepDataReady => 'Data ready';

  @override
  String get aiRangeLastMonth => 'Last month';

  @override
  String get aiRangeThisYear => 'This year';

  @override
  String get aiRangeLastYear => 'Last year';

  @override
  String get aiRangeLast7Days => 'Last 7 days';

  @override
  String get aiRangeLast30Days => 'Last 30 days';

  @override
  String get aiRangeLast3Months => 'Last 3 months';

  @override
  String get aiRangeLast6Months => 'Last 6 months';

  @override
  String get aiRangeLast12Months => 'Last 12 months';

  @override
  String get aiTypeExpense => 'Expense';

  @override
  String get aiTypeIncome => 'Income';

  @override
  String get aiTypeTransfer => 'Transfer';

  @override
  String get aiRetryAnswer => 'Answer again';

  @override
  String get aiPrivacyNotice =>
      'AI features send your text and the read-only financial summaries needed to answer your questions to your configured third-party service. The configuration and full ledger remain on this device.';

  @override
  String get aiOptionalNotice =>
      'AI is optional — recording, reports and backups all work without it.';

  @override
  String get aiEntryTitle => 'AI entry';

  @override
  String get aiEntryInputHint =>
      'Describe it in one sentence, e.g. \"taxi 32 yesterday\"';

  @override
  String get aiEntryParse => 'Parse';

  @override
  String get aiEntryParsing => 'Parsing…';

  @override
  String get aiEntryEmptyInput => 'Please enter a description first';

  @override
  String get aiEntryNotConfiguredTitle => 'AI not configured';

  @override
  String get aiEntryNotConfiguredBody =>
      'Please set the request URL, API key and model in Profile → Settings → AI Settings first.';

  @override
  String get aiEntryGoToSettings => 'Go to settings';

  @override
  String get aiEntryReviewHint =>
      'Parsed into a draft by AI — review or edit, then save';

  @override
  String get aiEntryNoResult =>
      'AI returned no recognizable result — try rephrasing';

  @override
  String get aiEntryNoAmount =>
      'Couldn\'t recognize an amount — include it, e.g. \"taxi 32\"';

  @override
  String get aiWarningCategoryUnmatched =>
      'Category not matched — a default was used, please confirm';

  @override
  String get aiWarningAccountUnmatched =>
      'Account not matched — set to no account, please confirm';

  @override
  String get aiWarningCurrencyUnmatched =>
      'Currency not recognized — using the account or base currency, please confirm';

  @override
  String get screenshotEntryButton => 'Scan a screenshot';

  @override
  String get screenshotEntryUnsupported =>
      'Image text recognition is not supported on this device';

  @override
  String get screenshotEntryNoText =>
      'No text was recognized in the image — try a clearer screenshot';

  @override
  String get captureEntryRecognizing => 'Reading the bill…';

  @override
  String get captureEntryNoTransaction =>
      'No transaction was found — make sure the content is a bill screenshot or bill text';

  @override
  String get captureEntryFailedTitle => 'Recognition failed';

  @override
  String get captureEntryPrivacyNotice =>
      'Recognition runs on this device and the image is never uploaded; only the recognized text is sent to your configured AI service for parsing.';

  @override
  String get uploadingWebdav => 'Uploading to WebDAV…';

  @override
  String uploadedFile(String name) {
    return 'Uploaded: $name';
  }

  @override
  String uploadFailed(String error) {
    return 'Upload failed: $error';
  }

  @override
  String readFailed(String error) {
    return 'Read failed: $error';
  }

  @override
  String get noWebdavBackups => 'No backups found on WebDAV';

  @override
  String get chooseRestoreBackup => 'Choose a backup to restore';

  @override
  String get restoreFromThisTitle => 'Restore from this backup?';

  @override
  String restoreFromThisMessage(String name) {
    return '\"$name\" will replace the current local data. Consider backing up first.';
  }

  @override
  String get restoreLabel => 'Restore';

  @override
  String get restoredFromWebdav => 'Data restored from WebDAV';

  @override
  String get restoreFailedFormat => 'Restore failed: invalid backup format';

  @override
  String restoreFailedError(String error) {
    return 'Restore failed: $error';
  }

  @override
  String get clearWebdavTitle => 'Clear WebDAV config?';

  @override
  String get clearWebdavMessage =>
      'Auto-upload will stop; backups already on the server are not deleted.';

  @override
  String get csvTemplateSaved => 'CSV template saved to the Downloads folder';

  @override
  String get csvTemplateSaveFailed =>
      'Failed to save the template; try again later';

  @override
  String get exportTransactionsCsv => 'Export transactions CSV';

  @override
  String get transactionsCsvExported =>
      'Transactions CSV exported to Downloads';

  @override
  String get transactionsCsvExportFailed =>
      'Failed to export transactions CSV; try again later';

  @override
  String get chooseFile => 'Choose file';

  @override
  String importedEntries(int count) {
    return 'Imported $count transactions';
  }

  @override
  String skippedRows(int count) {
    return ', $count rows skipped';
  }

  @override
  String importFailedWithMessage(String message) {
    return 'Import failed: $message';
  }

  @override
  String get importFailedCheckFile => 'Import failed; check the file and retry';

  @override
  String lineError(int line, String message) {
    return 'Line $line: $message';
  }

  @override
  String moreLines(int count) {
    return '\n… $count more rows';
  }

  @override
  String importDoneTitle(int count) {
    return 'Import finished ($count succeeded)';
  }

  @override
  String get importNothingTitle => 'No transactions were imported';

  @override
  String get allImported => 'All rows imported.';

  @override
  String skippedFollowing(String lines) {
    return 'These rows were skipped:\n$lines';
  }

  @override
  String get gotIt => 'Got it';

  @override
  String get importPreviewTitle => 'Import preview';

  @override
  String importPreviewTargetBook(String book) {
    return 'Import into \"$book\"';
  }

  @override
  String ledgerBookSwitched(String book) {
    return 'Switched to \"$book\"';
  }

  @override
  String get importPreviewHint =>
      'Tap to exclude / restore, long-press to edit';

  @override
  String importPreviewSelectedOf(int selected, int total) {
    return 'Importing $selected / $total';
  }

  @override
  String importPreviewNewAccounts(int count) {
    return '$count new account(s)';
  }

  @override
  String importPreviewNewCategories(int count) {
    return '$count new categor(ies)';
  }

  @override
  String importPreviewSkipped(int count) {
    return '$count row(s) couldn\'t be parsed';
  }

  @override
  String get importPreviewSkippedTitle => 'Skipped rows';

  @override
  String get importPreviewSelectAll => 'Select all';

  @override
  String get importPreviewDeselectAll => 'Deselect all';

  @override
  String importPreviewConfirm(int count) {
    return 'Import ($count)';
  }

  @override
  String importPreviewConfirmAccountsOnly(int count) {
    return 'Import ($count accounts)';
  }

  @override
  String get importPreviewNothingSelected => 'Nothing selected to import';

  @override
  String get importPreviewNothingToImport => 'No data to import';

  @override
  String importedAccounts(int count) {
    return 'Imported $count accounts';
  }

  @override
  String get importAccountMapping => 'Import accounts';

  @override
  String get importCategoryMapping => 'Import categories';

  @override
  String get importTagMapping => 'Import tags';

  @override
  String mappingSummary(int newCount, int mappedCount) {
    return '$newCount new · $mappedCount mapped';
  }

  @override
  String get mappingRowNew => 'Create new';

  @override
  String mappingRowRenamed(String name) {
    return 'New · renamed to \"$name\"';
  }

  @override
  String mappingRowMapped(String name) {
    return 'Mapped to \"$name\"';
  }

  @override
  String mappingAccountSheetTitle(String name) {
    return 'Account \"$name\"';
  }

  @override
  String mappingCategorySheetTitle(String name) {
    return 'Category \"$name\"';
  }

  @override
  String mappingTagSheetTitle(String name) {
    return 'Tag \"$name\"';
  }

  @override
  String get mappingKeepNewAccount => 'Create this account';

  @override
  String get mappingKeepNewCategory => 'Create this category';

  @override
  String get mappingKeepNewTag => 'Create this tag';

  @override
  String get mappingMapToExistingAccount => 'Map to existing account';

  @override
  String get mappingMapToExistingCategory => 'Map to existing category';

  @override
  String get mappingMapToExistingTag => 'Map to existing tag';

  @override
  String get mappingRenameAccount => 'Rename new account';

  @override
  String get mappingRenameCategory => 'Rename new category';

  @override
  String get mappingRenameTag => 'Rename new tag';

  @override
  String get mappingRenameTooltip => 'Rename';

  @override
  String get mappingNewNameLabel => 'New name';

  @override
  String get importLocalTitle => 'Import local backup?';

  @override
  String get importLocalMessage =>
      'Importing replaces current local transactions, accounts, ledgers, budgets, profile and settings. Consider exporting current data first.';

  @override
  String get importedLocal => 'Local data imported';

  @override
  String get resetAllTitle => 'Reset all data?';

  @override
  String get resetAllMessage =>
      'This deletes local transactions, accounts, ledgers, budgets, profile and theme preference. It cannot be undone.';

  @override
  String get continueLabel => 'Continue';

  @override
  String get resetConfirmTitle => 'Confirm reset';

  @override
  String get resetConfirmMessage =>
      'Confirming immediately clears all local data and restores defaults. This cannot be undone.';

  @override
  String get resetConfirmAction => 'Confirm reset';

  @override
  String get currentVersion => 'Current version';

  @override
  String get latestVersion => 'Latest version';

  @override
  String get checkingLabel => 'Checking…';

  @override
  String get queryingGithub => 'Querying GitHub Releases…';

  @override
  String get updateCheckFailed => 'Update check failed; try again later.';

  @override
  String downloadingPercent(int percent) {
    return 'Downloading $percent%';
  }

  @override
  String get downloadingLabel => 'Downloading…';

  @override
  String get closeLabel => 'Close';

  @override
  String get retryLabel => 'Retry';

  @override
  String get downloadingShort => 'Downloading';

  @override
  String get continueDownload => 'Continue download';

  @override
  String downloadPausedPercent(int percent) {
    return 'Saved $percent% · ready to resume';
  }

  @override
  String get downloadNewVersion => 'Download update';

  @override
  String get installNow => 'Install now';

  @override
  String get includePrereleaseLabel => 'Include pre-release (Beta)';

  @override
  String get prereleaseNoticeInline =>
      'This is a pre-release (beta) build and may be unstable or buggy.';

  @override
  String get prereleaseWarningTitle => 'Download pre-release?';

  @override
  String get prereleaseWarningMessage =>
      'Pre-release builds may be unstable, buggy, or cause data issues. Only proceed if you understand the risks. Download and install anyway?';

  @override
  String get prereleaseDownloadAnyway => 'Download anyway';

  @override
  String get backupFreqManual => 'Manual only';

  @override
  String get backupFreqOnOpen => 'On app open';

  @override
  String get backupFreqOnEntry => 'After each entry';

  @override
  String get backupFreqEveryN => 'At intervals';

  @override
  String patternTooShort(int count) {
    return 'Connect at least $count dots';
  }

  @override
  String get bioUnlockReason => 'Verify biometrics to unlock Veri Fin';

  @override
  String get verifyFailedRetry => 'Verification failed; try again';

  @override
  String get enterPassword => 'Enter password';

  @override
  String get drawPatternUnlock => 'Draw your pattern to unlock';

  @override
  String get enterPinUnlock => 'Enter your 6-digit PIN to unlock';

  @override
  String get bioUnlock => 'Biometric unlock';

  @override
  String get patternMismatch => 'Patterns don\'t match; draw again';

  @override
  String get pinMismatch => 'PINs don\'t match; set again';

  @override
  String get drawAgainConfirm => 'Draw again to confirm';

  @override
  String get drawPatternHint => 'Draw an unlock pattern (at least 4 dots)';

  @override
  String get enterAgainConfirm => 'Enter again to confirm';

  @override
  String get setPinHint => 'Set a 6-digit PIN';

  @override
  String get setPatternTitle => 'Set pattern';

  @override
  String get setPinTitle => 'Set PIN';

  @override
  String get verifyPasswordTitle => 'Verify password';

  @override
  String get drawCurrentPattern => 'Draw your current unlock pattern';

  @override
  String get enterCurrentPin => 'Enter your current 6-digit PIN';

  @override
  String get appLockSubtitle =>
      'Verified on launch and on return to foreground';

  @override
  String get lockMethodAndPassword => 'Lock method & password';

  @override
  String get appLockHelp =>
      'Supports a 6-digit PIN or a 3×3 pattern. The secret is stored on this device only as a salted hash — never uploaded and unrecoverable; if forgotten, choose \"Forgot password\" on the lock screen to reset all local data and set it again. Biometric unlock uses the system biometrics (fingerprint / face, as supported by the device); this app stores no biometric data, and re-verification is required after system biometrics change.';

  @override
  String get appLockForgot => 'Forgot password?';

  @override
  String get appLockDisableFailed =>
      'Could not turn off the app lock. Please try again.';

  @override
  String get bioEnableReason => 'Verify biometrics to enable biometric unlock';

  @override
  String get bioNotPassed => 'Biometric verification failed; not enabled';

  @override
  String get closeAppLockTitle => 'Turn off app lock';

  @override
  String get changeAppLockTitle => 'Change app lock';

  @override
  String get appLockUpdated => 'App lock updated';

  @override
  String get pinSubtitle => '6-digit PIN';

  @override
  String get patternSubtitle => '3×3 pattern';

  @override
  String get lockKindPin => 'PIN';

  @override
  String get lockKindPattern => 'Pattern';

  @override
  String get bioSignInTitle => 'Biometric unlock';

  @override
  String get bioHint => 'Verify identity';

  @override
  String get bioNotRecognized => 'Not recognized; try again';

  @override
  String get bioRequiredTitle => 'Biometrics required';

  @override
  String get bioSuccess => 'Verified';

  @override
  String get bioSetupDescription => 'Enroll biometrics in system settings';

  @override
  String get bioGoToSettings => 'Go to settings';

  @override
  String get bioGoToSettingsDesc =>
      'No biometrics enrolled; add them in system settings';

  @override
  String get widgetTodayExpense => 'Today\'s spending';

  @override
  String get widgetBudgetAvailable => 'Budget left this month';

  @override
  String get widgetRefreshRequired => 'Open app to refresh';

  @override
  String get widgetBudgetOverspent => 'Over budget this month';

  @override
  String get widgetNetWorth => 'Total assets';

  @override
  String get widgetGalleryTitle => 'Desktop widgets';

  @override
  String get widgetGallerySubtitle =>
      'Preview the fixed VeriFin widget templates';

  @override
  String get widgetGalleryShort => 'Template preview';

  @override
  String get widgetAddToHome => 'Add to home screen';

  @override
  String get widgetPinRequested =>
      'Add request sent — confirm in the system dialog';

  @override
  String get widgetPinUnsupported =>
      'This launcher doesn\'t support one-tap add — add it manually as shown below';

  @override
  String get widgetHowToAddTitle => 'How to add manually';

  @override
  String get widgetHowToAddDesc =>
      'Long-press an empty spot on your home screen → choose Widgets → find Veri Fin → drag the widget you want onto the screen.';

  @override
  String get widgetQuickEntryName => 'Today\'s spending + quick entry';

  @override
  String get widgetQuickEntryDesc =>
      'See today\'s spending and tap to add an entry';

  @override
  String get widgetBudgetName => 'Budget left this month';

  @override
  String get widgetBudgetDesc => 'How much you can still spend this month';

  @override
  String get widgetNetWorthName => 'Total assets';

  @override
  String get widgetNetWorthDesc => 'Sum of all visible account balances';

  @override
  String get widgetTrendName => 'Cash flow trend';

  @override
  String get widgetTrendDesc => 'See how your cash flow changes over time';

  @override
  String get widgetConfigure => 'Configure';

  @override
  String get widgetMetricTodayExpense => 'Today\'s spending';

  @override
  String get widgetMetricPeriodExpense => 'Period spending';

  @override
  String get widgetMetricPeriodIncome => 'Period income';

  @override
  String get widgetMetricBudgetRemaining => 'Budget remaining';

  @override
  String get widgetMetricBudgetUsed => 'Budget used';

  @override
  String get widgetMetricBudgetRate => 'Budget usage';

  @override
  String get widgetMetricNetWorth => 'Net worth';

  @override
  String get widgetMetricTotalAssets => 'Total assets';

  @override
  String get widgetMetricTotalLiabilities => 'Total liabilities';

  @override
  String get widgetMetricBalance => 'Account balance';

  @override
  String get widgetMetricTransactionCount => 'Transactions';

  @override
  String get widgetMetricSavingsRate => 'Savings rate';

  @override
  String get widgetNoChart => 'No chart';

  @override
  String get widgetChartExpense => 'Spending trend';

  @override
  String get widgetChartIncome => 'Income trend';

  @override
  String get widgetChartNet => 'Balance trend';

  @override
  String get widgetChartBudgetUsage => 'Budget usage';

  @override
  String get widgetChartNetWorth => 'Net worth trend';

  @override
  String get widgetRange7d => 'Last 7 days';

  @override
  String get widgetRange30d => 'Last 30 days';

  @override
  String get widgetRange90d => 'Last 90 days';

  @override
  String get widgetRangeCycle => 'Current budget cycle';

  @override
  String get widgetRangeYear => 'This year';

  @override
  String get widgetCurrentBook => 'Current book';

  @override
  String get widgetConfigTitle => 'Configure widget';

  @override
  String get widgetSaveConfig => 'Save';

  @override
  String get widgetTemplate => 'Widget template';

  @override
  String get widgetBook => 'Book';

  @override
  String get widgetPrimaryMetric => 'Primary metric';

  @override
  String get widgetChart => 'Chart';

  @override
  String get widgetDateRange => 'Date range';

  @override
  String get widgetHideAmounts => 'Hide amounts, show trend only';

  @override
  String get widgetConfigSaved => 'Widget configuration saved';

  @override
  String get myWidgetsTitle => 'My widgets';

  @override
  String get myWidgetsSubtitle =>
      'Create and manage your desktop finance cards';

  @override
  String get widgetCreateNew => 'Create widget';

  @override
  String get widgetEmpty => 'No saved widgets yet';

  @override
  String get widgetEmptyHint =>
      'Tap the plus button to create your first finance widget';

  @override
  String get widgetTemplatesSection => 'Base templates';

  @override
  String get widgetTemplateCreate => 'Create from template';

  @override
  String get widgetEdit => 'Edit';

  @override
  String get widgetDuplicate => 'Duplicate';

  @override
  String get widgetDelete => 'Delete';

  @override
  String get widgetAddSaved => 'Add to home screen';

  @override
  String get widgetName => 'Widget name';

  @override
  String get widgetSize => 'Desktop size';

  @override
  String get widgetBackground => 'Background';

  @override
  String get widgetThemeBackground => 'Theme background';

  @override
  String get widgetSolidBackground => 'Solid color';

  @override
  String get widgetPhotoBackground => 'Local image';

  @override
  String get widgetPickPhoto => 'Choose image';

  @override
  String get widgetSaveDesign => 'Save to my widgets';

  @override
  String get widgetDesignSaved => 'Saved to my widgets';

  @override
  String get widgetDesignDeleted => 'Widget deleted';

  @override
  String get widgetDesignNameDefault => 'My finance card';

  @override
  String get widgetPreview => 'Preview';

  @override
  String get widgetSecondaryMetric => 'Secondary metric';

  @override
  String get widgetNoSecondaryMetric => 'No secondary metric';

  @override
  String get widgetTapAction => 'Tap opens';

  @override
  String get widgetActionApp => 'Open app';

  @override
  String get widgetActionEntry => 'Quick entry';

  @override
  String get widgetActionBudget => 'Budget';

  @override
  String get widgetActionTrend => 'Analytics';

  @override
  String get widgetActionAssets => 'Assets';

  @override
  String get widgetActionProfile => 'Me';

  @override
  String get reminderNotifBody => 'Don\'t forget to record today\'s spending!';

  @override
  String get reminderChannelDesc => 'Daily bookkeeping reminder notifications';

  @override
  String get reminderFinancialChannelTitle => 'Bills and budget alerts';

  @override
  String get reminderFinancialChannelDescription =>
      'Credit statement dates, payment due dates, and cycle budget alerts';

  @override
  String get reminderTestButton => 'Send a test notification';

  @override
  String get reminderDelayedTestButton => 'Test reminder in 1 minute';

  @override
  String get reminderDelayedTestTitle => 'Billing and budget reminder test';

  @override
  String get reminderDelayedTestScheduled =>
      'Test reminder scheduled for 1 minute from now. You can go to the home screen or lock your phone while you wait.';

  @override
  String get reminderDelayedTestInexact =>
      'Test reminder scheduled for about 1 minute from now. Android may deliver it later.';

  @override
  String get reminderDelayedTestFailed =>
      'Could not schedule the test reminder. Make sure Bills and budget alerts are enabled in system settings and try again.';

  @override
  String get reminderTestBody =>
      'This is a test notification — if you can see it, notifications work.';

  @override
  String get reminderTestSent =>
      'Test notification sent — check your notification shade. If daily reminders never arrive, it\'s usually background restrictions: allow notifications for this app and add it to battery / autostart allowlists in system settings.';

  @override
  String get backupFileTypeLabel => 'Backup file';

  @override
  String get cropAdjustHint => 'Adjust image position';

  @override
  String get cropDone => 'Finish cropping';

  @override
  String get zoomLabel => 'Zoom';

  @override
  String get horizontalLabel => 'Horizontal';

  @override
  String get verticalLabel => 'Vertical';

  @override
  String get resetLabel => 'Reset';

  @override
  String get saveFailed => 'Save failed, please try again';

  @override
  String get appLog => 'App logs';

  @override
  String get appLogSubtitle =>
      'Records errors and key events; copy and send to the developer when reporting issues';

  @override
  String get appLogEmpty => 'No log records yet';

  @override
  String get appLogCopyAll => 'Copy all';

  @override
  String get appLogCopied => 'Copied to clipboard';

  @override
  String get appLogClear => 'Clear logs';

  @override
  String get appLogClearConfirm => 'Clear all logs?';

  @override
  String appLogCount(int count) {
    return '$count records';
  }

  @override
  String get cleartextWarnTitle => 'Cleartext transmission risk';

  @override
  String get cleartextWarnBody =>
      'This address uses unencrypted http; your key/username and password will be sent in cleartext and could be intercepted by a third party on the same network or link. Continue only if you trust this network (e.g. a local/self-hosted service).';

  @override
  String get cleartextWarnContinue => 'Save anyway';

  @override
  String get reminderPermissionDenied =>
      'Notification permission denied; reminders won\'t show. Please allow notifications in system settings and try again.';

  @override
  String get backingUp => 'Backing up…';

  @override
  String get aiErrNotConfigured =>
      'AI not configured: please fill in the base URL, API key and model first';

  @override
  String get aiErrNotSupported =>
      'AI requests are not supported on this platform';

  @override
  String get aiErrTimeout =>
      'Request timed out; check your network or try again later';

  @override
  String get aiErrNetwork => 'Cannot connect to the server';

  @override
  String get aiErrTls =>
      'TLS handshake failed; check whether the base URL uses https';

  @override
  String get aiErrBadUrl => 'Invalid request URL; check the base URL format';

  @override
  String get aiErrAuthFailed =>
      'Invalid API key or unauthorized; check your key';

  @override
  String get aiErrNotFound =>
      'Endpoint not found; check the base URL and model name';

  @override
  String get aiErrRateLimited => 'Too many requests or insufficient quota';

  @override
  String get aiErrServer => 'The server returned an error';

  @override
  String get aiErrBadResponse => 'Could not parse the server response';

  @override
  String get aiErrUpstream => 'The server returned an error';

  @override
  String get aiErrUnknown => 'Request failed';

  @override
  String get budgetTitle => 'Budget';

  @override
  String budgetInheritChip(String amount) {
    return 'Using default $amount';
  }

  @override
  String get budgetOverrideScopeMonth => 'this month';

  @override
  String get budgetOverrideScopePeriod => 'this period';

  @override
  String budgetOverrideChip(String scope) {
    return 'Custom for $scope · tap to adjust';
  }

  @override
  String budgetSetChip(String scope) {
    return 'Tap to set a budget for $scope';
  }

  @override
  String get budgetSettingsSectionOverall => 'Overall budget & cycle';

  @override
  String get budgetSettingsSectionCategory => 'Default category budgets';

  @override
  String get defaultMonthlyBudgetTitle => 'Default monthly budget';

  @override
  String get defaultMonthlyBudgetDesc =>
      'Applied to every month; adjust individual months as needed';

  @override
  String get setDefaultMonthlyBudgetTitle => 'Set default monthly budget';

  @override
  String get defaultCategoryBudgetTitle => 'Default category budgets';

  @override
  String get defaultCategoryBudgetDesc =>
      'Set once, applied every month; tap a category to set its default';

  @override
  String setDefaultCategoryBudgetTitle(String category) {
    return 'Set default budget for $category';
  }

  @override
  String get budgetClearAction => 'Clear budget';

  @override
  String budgetOverrideSheetTitle(String subject, String period) {
    return '$subject · $period';
  }

  @override
  String budgetOverrideSetAmount(String scope) {
    return 'Set a custom amount for $scope';
  }

  @override
  String budgetOverrideAdjustAmount(String scope) {
    return 'Adjust the amount for $scope';
  }

  @override
  String budgetOverrideRestore(String amount) {
    return 'Restore default (uses $amount)';
  }

  @override
  String budgetOverrideClear(String scope) {
    return 'Clear the custom amount for $scope';
  }

  @override
  String budgetOverrideAmountTitle(String scope) {
    return 'Set budget for $scope';
  }

  @override
  String get budgetCycleNotSet => 'Not set';

  @override
  String get commonClear => 'Clear';

  @override
  String get currencySearchHint => 'Search by code, name, or symbol';

  @override
  String get currencySearchEmpty => 'No currency found';

  @override
  String get currencySearchEmptyDesc =>
      'Try an ISO code or another currency name.';

  @override
  String currencyPickerMeta(String symbol, int digits) {
    return 'Symbol $symbol · $digits decimal places';
  }

  @override
  String get ledgerBaseCurrency => 'Ledger base currency';

  @override
  String get ledgerBaseCurrencyDesc =>
      'Budgets, reports, and total assets use this currency.';

  @override
  String get selectBaseCurrency => 'Select ledger base currency';

  @override
  String get selectAccountCurrency => 'Select account currency';

  @override
  String get selectRateCurrency => 'Select a currency for exchange rates';

  @override
  String get ledgerCurrencyLocked =>
      'This ledger contains financial data, so its base currency is locked. Create another ledger to use a different base currency.';

  @override
  String get ledgerCurrencyLockedShort => 'Locked by financial data';

  @override
  String get ledgerCurrencyChangeTitle => 'Change base currency?';

  @override
  String ledgerCurrencyChangeMessage(String code, String name) {
    return 'This empty ledger will use $code ($name); its zero-balance accounts will change to the same currency.';
  }

  @override
  String get legacyCurrencySetupTitle =>
      'Confirm the currency of existing amounts';

  @override
  String get legacyCurrencySetupDesc =>
      'This ledger was created before multi-currency support. Confirm what its existing numbers represent before adding foreign-currency accounts or rates.';

  @override
  String get legacyCurrencyStart => 'Confirm currency';

  @override
  String legacyCurrencyConfirmCurrent(String code) {
    return 'Existing amounts are $code';
  }

  @override
  String get legacyCurrencyChooseAnother =>
      'Existing amounts are another currency';

  @override
  String legacyCurrencyConfirmTitle(String code) {
    return 'Interpret existing amounts as $code?';
  }

  @override
  String legacyCurrencyConfirmMessage(
    int accounts,
    int entries,
    int rules,
    int budgets,
    String code,
  ) {
    return 'This updates $accounts accounts, $entries transactions, $rules recurring rules, and $budgets budget settings. Every number stays unchanged; only its currency is interpreted as $code. This cannot be reinterpreted again.';
  }

  @override
  String get legacyCurrencyApply => 'Confirm and apply';

  @override
  String legacyCurrencySaved(String code) {
    return 'Existing amounts are now interpreted as $code';
  }

  @override
  String accountBalanceCurrencyLabel(String code) {
    return 'Opening balance ($code)';
  }

  @override
  String get accountCurrencyLocked =>
      'The account currency is locked because it has a balance, credit limit, or transaction history.';

  @override
  String get entryCurrencyLockedByRefund =>
      'The original currency is locked because this transaction has refunds. Resolve the linked refunds first.';

  @override
  String get entrySaveValidationFailed =>
      'The transaction amounts, currencies, or linked data are incomplete. Review them and try again.';

  @override
  String get importValidationFailed =>
      'The imported amounts, currencies, or links are incomplete. No ledger data was written.';

  @override
  String entryConversionRateTrace(String date, String status) {
    return 'Using local rates effective $date$status';
  }

  @override
  String assetValuationRateTrace(String date, String status) {
    return 'Oldest asset valuation rate: $date$status';
  }

  @override
  String homeRecurringRatePending(int count) {
    return '$count recurring entries are waiting for rates';
  }

  @override
  String homeRecurringRatePendingDesc(String codes) {
    return 'Missing $codes. Tap to resolve.';
  }

  @override
  String balanceAdjustMissingRate(String code) {
    return 'No valid $code-to-base exchange rate is available, so the balance adjustment transaction cannot be created.';
  }

  @override
  String get currencyRatesTitle => 'Currencies & rates';

  @override
  String get currencyRatesHelpTitle => 'About exchange rates';

  @override
  String get currencyRatesOfflineDesc =>
      'Rates stay on this device. Maintain them manually or enable Frankfurter daily updates. Confirmed conversions stay fixed in statistics; other transactions and current assets use the latest rate.';

  @override
  String get exchangeRateCurrencies => 'Foreign currency rates';

  @override
  String get exchangeRateAdd => 'Add exchange rate';

  @override
  String get exchangeRateEmpty => 'No foreign exchange rates yet';

  @override
  String get exchangeRateEmptyDesc =>
      'Add a currency and maintain its rate against the ledger base currency by date.';

  @override
  String exchangeRateEquation(String currency, String rate, String base) {
    return '1 $currency = $rate $base';
  }

  @override
  String get exchangeRateNotSet => 'No rate set';

  @override
  String get creditRepayMissingRateHint =>
      'No exchange rate set — tap “Transferred out” above to enter the amount actually debited, or maintain the rate first.';

  @override
  String exchangeRateDateAndStatus(String date, String status) {
    return '$date · $status';
  }

  @override
  String get exchangeRateStale => 'May be outdated';

  @override
  String get exchangeRateSourceManual => 'Manual';

  @override
  String get exchangeRateSourceImported => 'Imported';

  @override
  String exchangeRateHistory(String currency) {
    return '$currency rate history';
  }

  @override
  String exchangeRateAgainst(String base) {
    return 'Against $base';
  }

  @override
  String get exchangeRateHistoryEmpty => 'No rate history yet';

  @override
  String get exchangeRateHistoryEmptyDesc =>
      'Use the add button to create the first effective rate.';

  @override
  String get exchangeRateDeleteTitle => 'Delete this exchange rate?';

  @override
  String get exchangeRateDeleteMessage =>
      'Saved transactions will not change, but asset valuation or pending recurring transactions may later be missing a rate.';

  @override
  String get exchangeRateEffectiveDate => 'Select effective date';

  @override
  String exchangeRateInputTitle(String currency, String base) {
    return 'How many $base equal 1 $currency?';
  }

  @override
  String get exchangeRateSaved => 'Exchange rate saved';

  @override
  String get entryCurrencyLabel => 'Transaction currency';

  @override
  String get entryCurrencyPickTitle => 'Choose transaction currency';

  @override
  String get entryOriginalAmountLabel => 'Original amount';

  @override
  String get entryAccountAmountExpense => 'Actual account charge';

  @override
  String get entryAccountAmountIncome => 'Actual account credit';

  @override
  String get entryLedgerAmountLabel => 'Recorded in ledger';

  @override
  String get entryTransferOutAmount => 'Amount sent';

  @override
  String get entryTransferInAmount => 'Amount received';

  @override
  String get entryRateLabel => 'Conversion rate';

  @override
  String entryRateEquation(String source, String rate, String target) {
    return '1 $source = $rate $target';
  }

  @override
  String entryRateEditTitle(String source, String target) {
    return 'How many $target equal 1 $source?';
  }

  @override
  String entryMissingRate(String currencies) {
    return 'A local rate for $currencies is missing. Enter the actual amount or add a rate first.';
  }

  @override
  String get entryRememberRate => 'Remember as rate for this date';

  @override
  String get entryRememberRateHint =>
      'Off by default. When enabled, this transaction\'s rate is saved to the current ledger rate table.';

  @override
  String get entryConversionSummary => 'Amount summary';

  @override
  String get entryConversionSourceRateTable =>
      'Statistics use the latest rate when no conversion is confirmed. Original and account amounts stay unchanged.';

  @override
  String get entryConversionSourceManual =>
      'Confirmed conversions stay fixed in statistics. Account balances use actual posted amounts.';

  @override
  String entryAmountInputTitle(String label, String currency) {
    return 'Enter $label ($currency)';
  }

  @override
  String get entryCurrencySaveMissing =>
      'Complete the actual amounts required for this multi-currency transaction first.';

  @override
  String get refundAccountAmountLabel => 'Actual account credit';

  @override
  String get refundBaseAmountLabel => 'Base-currency offset';

  @override
  String get refundCurrencyLockedHint =>
      'The refund keeps the original expense currency and cannot be changed.';

  @override
  String get recurringRatePolicyLabel => 'Multi-currency conversion';

  @override
  String get recurringRatePolicyLatest => 'Use latest local rate each time';

  @override
  String get recurringRatePolicyFixed => 'Keep current amounts fixed';

  @override
  String get recurringMissingRate => 'Rate required';

  @override
  String recurringMissingRateCount(int count) {
    return '$count rules are waiting for a rate before they can be posted';
  }

  @override
  String get recurringRetryNow => 'Post due entries now';

  @override
  String recurringGeneratedCount(int count) {
    return 'Posted $count due transactions';
  }

  @override
  String get recurringGenerateFailed => 'Catch-up failed, please retry';

  @override
  String assetValuationMissing(int count) {
    return '$count accounts need an exchange rate';
  }

  @override
  String assetValuationMissingDesc(String currencies) {
    return 'A rate from $currencies to the base currency is missing, so an incomplete asset total is not shown.';
  }

  @override
  String get assetTrendMissingRate =>
      'Historical asset trend needs exchange rates. Add local rates for the affected dates to show it.';

  @override
  String get widgetRateMissing => 'Rate missing';

  @override
  String baseCurrencyAmountLabel(String currency) {
    return 'Base currency $currency';
  }

  @override
  String get importSaveExchangeRates => 'Save imported rates';

  @override
  String get importSaveExchangeRatesHint =>
      'Off by default. When enabled, only rates used by included transactions are saved.';

  @override
  String aiTitleSummary(String range) {
    return '$range · Income & expense summary';
  }

  @override
  String aiTitleCategoryRanking(String range, String type) {
    return '$range · $type category ranking';
  }

  @override
  String aiTitleTagRanking(String range, String type) {
    return '$range · $type tag ranking';
  }

  @override
  String aiTitleTransactions(int count) {
    return 'Transactions ($count)';
  }

  @override
  String aiTitleLargestTransactions(
    String range,
    String extreme,
    String type,
    int count,
  ) {
    return '$range · Top $count $extreme $type';
  }

  @override
  String aiTitleTrend(String range, String type) {
    return '$range · $type trend';
  }

  @override
  String aiTitleCompare(String label) {
    return '$label · MoM & YoY';
  }

  @override
  String get aiTitleCreditCards => 'Cards & credit accounts';

  @override
  String aiTitleBudgetExecution(String period) {
    return '$period · Budget execution';
  }

  @override
  String get aiStatNet => 'Net';

  @override
  String get aiStatSpent => 'Spent';

  @override
  String get aiStatTotalLiabilities => 'Total liabilities';

  @override
  String get aiStatLastYearMonthExpense => 'Same month last year (expense)';

  @override
  String get aiStatLastMonthIncome => 'Last month\'s income';

  @override
  String get aiStatLastYearMonthIncome => 'Same month last year (income)';

  @override
  String get aiHeaderCurrency => 'Currency';

  @override
  String get aiHeaderBalance => 'Balance';

  @override
  String get aiHeaderCurrentDebt => 'Current debt';

  @override
  String get aiExtremeMax => 'largest';

  @override
  String get aiExtremeMin => 'smallest';

  @override
  String get aiGranularityMonthly => 'monthly';

  @override
  String get aiGranularityDaily => 'daily';

  @override
  String get aiOverBudget => 'Over budget';

  @override
  String get aiNoBudgetAttention =>
      'No categories over budget or near the limit.';

  @override
  String get aiNoAccounts => 'This book has no accounts yet.';

  @override
  String get aiNoCreditAccounts => 'This book has no credit accounts.';

  @override
  String get aiNoBudgetData => 'This book has no budget data.';

  @override
  String get aiNoMatchingTransactions => 'No matching transactions.';

  @override
  String get aiNoBaseline => 'Baseline is 0, so a ratio can\'t be computed';

  @override
  String aiMonthYearLabel(int year, int month) {
    return '$year-$month';
  }

  @override
  String aiBudgetPeriodLabel(int year, int month) {
    return 'Budget period $year-$month';
  }

  @override
  String get aiSepSemicolon => '; ';

  @override
  String get aiSepComma => ', ';

  @override
  String get aiSepEnum => ', ';

  @override
  String aiSummaryLine(
    String range,
    String income,
    int incomeCount,
    String expense,
    int expenseCount,
    String net,
  ) {
    return '$range income $income ($incomeCount entries), expense $expense ($expenseCount entries), net $net.';
  }

  @override
  String aiRankingRowLine(
    String label,
    String amount,
    String percent,
    int count,
  ) {
    return '$label $amount ($percent%, $count entries)';
  }

  @override
  String aiNoRecords(String range, String type) {
    return '$range: no $type records.';
  }

  @override
  String aiNoTagRecords(String range, String type) {
    return '$range: no tagged $type records.';
  }

  @override
  String aiCategoryRankingSummary(String range, String type, String detail) {
    return '$range $type category ranking: $detail';
  }

  @override
  String aiTagRankingSummary(String range, String type, String detail) {
    return '$range $type tag ranking: $detail';
  }

  @override
  String aiFoundTransactions(int count, String detail) {
    return 'Found $count transactions: $detail';
  }

  @override
  String aiEntryNote(String note) {
    return ' ($note)';
  }

  @override
  String aiLargestSummary(
    String range,
    String extreme,
    int count,
    String type,
    String detail,
  ) {
    return '$range: $count $extreme $type — $detail';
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
    return '$range $type trend ($granularity, $count points, total $total): $points';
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
    return '$label expense $expense (MoM $expenseMom, YoY $expenseYoy); income $income (MoM $incomeMom, YoY $incomeYoy).';
  }

  @override
  String aiAccountsSummary(int count, String accounts, String total) {
    return '$count accounts: $accounts. $total.';
  }

  @override
  String aiAssetsTotalLine(String amount) {
    return 'Total of asset accounts $amount';
  }

  @override
  String aiTotalMissingRateLine(String codes) {
    return 'Total unavailable, missing rates for $codes';
  }

  @override
  String aiMissingRatesNetWorth(String codes, String page) {
    return 'Some accounts are missing exchange rates ($codes), so total assets and net assets can\'t be shown. Add them under $page.';
  }

  @override
  String aiNetWorthSummary(String assets, String liabilities, String net) {
    return 'Total assets $assets, total liabilities $liabilities, net assets $net.';
  }

  @override
  String aiCardDebtLine(String name, String amount, String currency) {
    return '$name owes $amount $currency';
  }

  @override
  String aiCardAvailableLine(String amount) {
    return ', available $amount';
  }

  @override
  String aiCardBillLine(String amount) {
    return ', this cycle $amount';
  }

  @override
  String aiCardDueLine(int day, String due) {
    return ', due on day $day ($due)';
  }

  @override
  String aiBudgetNotSet(String period, String amount) {
    return '$period has no budget set; $amount spent this period.';
  }

  @override
  String aiBudgetAttention(String items) {
    return 'Needs attention: $items.';
  }

  @override
  String aiBudgetAttentionRow(
    String label,
    String spent,
    String budget,
    String status,
  ) {
    return '$label $spent/$budget ($status)';
  }

  @override
  String aiDailyRemainingLine(String amount) {
    return ', $amount/day remaining';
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
    return '$period budget $budget, spent $spent, remaining $remaining$daily. $attention';
  }

  @override
  String get creditAccountEditTitle => 'Credit account settings';

  @override
  String get creditAccountNameLabel => 'Credit account name';

  @override
  String get creditInstitutionLabel => 'Bank or provider';

  @override
  String get creditAccountParentLabel => 'Credit account';

  @override
  String get creditAccountCreateNew => 'Create a new credit account';

  @override
  String get creditAccountSaved => 'Credit account saved';

  @override
  String creditChildAccountsSummary(int count, String currencies) {
    return '$count currency accounts · $currencies';
  }

  @override
  String get creditDueRuleLabel => 'Payment due rule';

  @override
  String get creditDueRuleFixedDay => 'Fixed day next month';

  @override
  String get creditDueRuleDaysAfter => 'Days after statement';

  @override
  String get creditDaysAfterStatementLabel => 'Days after statement';

  @override
  String creditDaysAfterStatement(int days) {
    return '$days days after statement';
  }

  @override
  String get creditCycleBudgetLabel => 'Billing-cycle budget';

  @override
  String homeCreditAccountsCount(int count) {
    return 'Credit accounts · $count';
  }

  @override
  String get homeCreditExpand => 'Show all';

  @override
  String get homeCreditCollapse => 'Show less';

  @override
  String get creditCycleSetupHint =>
      'Set the statement day and payment rule to see cycle details';

  @override
  String creditCycleRange(String start, String end) {
    return 'Current cycle $start - $end';
  }

  @override
  String get creditCycleMissingRate =>
      'Some currency accounts are missing rates; totals are hidden';

  @override
  String get creditCycleNetSpending => 'Cycle net spending';

  @override
  String get creditCycleCurrentDebt => 'Current cycle debt';

  @override
  String get creditCycleTotalDebt => 'Total current debt';

  @override
  String get creditNextStatement => 'Next statement';

  @override
  String get creditDueDateLabel => 'Payment due';

  @override
  String creditCycleBudgetProgress(String spent, String budget) {
    return 'Budget $spent / $budget';
  }

  @override
  String creditCycleBudgetOver(String amount) {
    return 'Over by $amount';
  }

  @override
  String get commonRefresh => 'Refresh';

  @override
  String get commonAdd => 'Add';

  @override
  String get autoCaptureTitle => 'Automatic capture';

  @override
  String get autoCaptureTileTitle => 'Auto bookkeeping';

  @override
  String get autoCaptureShort => 'Smart capture';

  @override
  String get autoCaptureSubtitle =>
      'Raw events are saved before they can become ledger entries';

  @override
  String autoCapturePendingSummary(int count) {
    return '$count pending';
  }

  @override
  String get autoCaptureTodayRecognized => 'Today';

  @override
  String get autoCaptureTodayCaptured => 'Captured today';

  @override
  String get autoCaptureNoCapture => 'No raw event captured yet';

  @override
  String autoCaptureLastCaptured(String date, String time) {
    return 'Last captured: $date $time';
  }

  @override
  String get autoCapturePostedCount => 'Auto-posted';

  @override
  String get autoCapturePendingCount => 'Review';

  @override
  String get autoCaptureDuplicateCount => 'Duplicates';

  @override
  String get autoCaptureUnrecognizedCount => 'Unrecognized';

  @override
  String get autoCaptureDiagnosticsTitle => 'Capture diagnostics';

  @override
  String get autoCaptureDiagnosticNotificationAccess => 'Notification access';

  @override
  String get autoCaptureDiagnosticListener => 'Listener service';

  @override
  String get autoCaptureDiagnosticNativeSwitch => 'Native capture switch';

  @override
  String get autoCaptureDiagnosticListenAll => 'Include all sources';

  @override
  String get autoCaptureDiagnosticNativeQueue => 'Native pending queue';

  @override
  String get autoCaptureDiagnosticAuthorized => 'Authorized';

  @override
  String get autoCaptureDiagnosticNotAuthorized => 'Not authorized';

  @override
  String get autoCaptureDiagnosticConnected => 'Connected';

  @override
  String get autoCaptureDiagnosticDisconnected => 'Disconnected';

  @override
  String get autoCaptureDiagnosticEnabled => 'On';

  @override
  String get autoCaptureDiagnosticDisabled => 'Off';

  @override
  String get autoCaptureDiagnosticUnavailable => 'Unavailable';

  @override
  String autoCaptureDiagnosticQueueCount(int count) {
    return '$count';
  }

  @override
  String get autoCaptureDiagnosticReconnect => 'Reconnect';

  @override
  String get autoCaptureDiagnosticReconnectFailed =>
      'Android did not accept the reconnect request. Turn Veri Fin off and on again in Notification access.';

  @override
  String get autoCaptureNativeConfigSyncFailed =>
      'Your setting was saved, but the native capture switch did not sync. Refresh diagnostics and try again.';

  @override
  String get autoCaptureDiagnosticRecentNotification =>
      'Most recent system notification';

  @override
  String get autoCaptureDiagnosticNoNotification =>
      'No diagnosable system notification received yet';

  @override
  String get autoCaptureDiagnosticUnknownSource => 'Unknown source';

  @override
  String get autoCaptureDiagnosticTextExtraction => 'Text extraction';

  @override
  String get autoCaptureDiagnosticFinancialFilter => 'Financial filter';

  @override
  String get autoCaptureDiagnosticQueueResult => 'Queue result';

  @override
  String get autoCaptureDiagnosticOutcome => 'Outcome';

  @override
  String get autoCaptureDiagnosticSucceeded => 'Succeeded';

  @override
  String get autoCaptureDiagnosticFailed => 'Failed';

  @override
  String get autoCaptureDiagnosticPassed => 'Passed';

  @override
  String get autoCaptureDiagnosticRejected => 'Rejected';

  @override
  String get autoCaptureDiagnosticEnqueued => 'Enqueued';

  @override
  String get autoCaptureDiagnosticDuplicate => 'Deduplicated';

  @override
  String get autoCaptureDiagnosticNotRun => 'Not run';

  @override
  String get autoCaptureDiagnosticOutcomeNativeDisabled =>
      'Native switch is off';

  @override
  String get autoCaptureDiagnosticOutcomeSourceBlocked =>
      'Source is outside the listening scope';

  @override
  String get autoCaptureDiagnosticOutcomeTextUnavailable =>
      'No text in standard notification fields';

  @override
  String get autoCaptureDiagnosticOutcomeFinancialRejected =>
      'Missing numbers or transaction keywords';

  @override
  String get autoCaptureDiagnosticOutcomeQueued => 'Saved to the native queue';

  @override
  String get autoCaptureDiagnosticOutcomeDuplicate =>
      'Duplicate notification; not queued again';

  @override
  String get autoCaptureDiagnosticOutcomeQueueWriteFailed =>
      'Failed to save the native queue';

  @override
  String get autoCaptureSourcesTitle => 'Sources and safeguards';

  @override
  String get autoCaptureNotificationTitle => 'Payment notifications';

  @override
  String get autoCaptureNotificationDesc =>
      'Listen to selected payment sources and save raw events first';

  @override
  String get autoCaptureNotificationPermissionNeeded =>
      'Notification access is required in system settings';

  @override
  String get autoCaptureSmsTitle => 'Transaction SMS supplement';

  @override
  String get autoCaptureSmsDesc =>
      'Optional; receives only new messages after activation and never reads history';

  @override
  String get autoCaptureSmsUnavailable =>
      'The Google Play build does not include SMS permission; use notification capture or the GitHub build';

  @override
  String get autoCaptureSmsPermissionDenied =>
      'SMS permission was not granted; SMS capture remains off';

  @override
  String get autoCaptureAppSourcesTitle => 'Notification apps & account types';

  @override
  String get autoCaptureAppSourcesDesc =>
      'Choose allowed or excluded apps and the account type used for recognition.';

  @override
  String get autoCaptureAllowedMode => 'Only selected apps';

  @override
  String get autoCaptureExcludedMode => 'All apps except selected';

  @override
  String get autoCaptureAllowedModeHint =>
      'Check apps to recognize. If none are selected, no notifications are captured.';

  @override
  String get autoCaptureExcludedModeHint =>
      'Check apps to exclude. Other notifications still pass the financial content filter.';

  @override
  String get autoCaptureAccountTypeHint =>
      'Types limit matching to accounts in the current ledger. Multiple accounts need a name or card suffix; ambiguous matches remain for review.';

  @override
  String get autoCaptureAppsSearch => 'Search app name or package';

  @override
  String get autoCaptureAppsReadFailed =>
      'Could not read installed apps. Retry or edit previously configured sources.';

  @override
  String get autoCaptureAppsVisibilityHint =>
      'Shows installed apps with launcher entries and known notification sources. Android may limit visibility of some system apps.';

  @override
  String get autoCaptureAppNotVisible =>
      'Known source · app currently unavailable';

  @override
  String get autoCaptureAppsEmpty => 'No matching apps';

  @override
  String get autoCaptureAccountTypeAuto => 'Automatic matching';

  @override
  String get autoCaptureAppAccountType => 'Recognition account type';

  @override
  String autoCaptureAllowedAppsCount(int count) {
    return 'Allow $count apps';
  }

  @override
  String autoCaptureExcludedAppsCount(int count) {
    return 'Exclude $count apps';
  }

  @override
  String get autoCaptureListenAllTitle => 'Include banks and all sources';

  @override
  String get autoCaptureListenAllDesc =>
      'Covers bank apps by reading all notifications, then applying a financial-keyword filter; wider privacy scope';

  @override
  String get autoCaptureAiAssistTitle => 'AI-assisted recognition';

  @override
  String get autoCaptureAiAssistDesc =>
      'When local rules are insufficient, sends the raw text to your configured AI; results always require confirmation';

  @override
  String get autoCaptureAiAssistNotConfigured =>
      'Configure an AI endpoint, API key, and model first';

  @override
  String get autoCaptureAiAssistedLabel => 'AI-assisted';

  @override
  String get autoCaptureAutoPostTitle => 'Auto-post high confidence';

  @override
  String get autoCaptureAutoPostDesc =>
      'Creates an entry only when amount, account, type, and category are clear';

  @override
  String get autoCaptureRulesTitle => 'Capture rules';

  @override
  String get autoCaptureRulesSubtitle =>
      'Local rules take priority over history and later AI assistance';

  @override
  String get autoCaptureRulesEmpty =>
      'No rules yet. Add an explainable deterministic rule from the top right.';

  @override
  String get autoCaptureQueueTitle => 'Pending and recent auto-posts';

  @override
  String get autoCaptureReplayRecent => 'Replay recent events';

  @override
  String get entryPostDate => 'Bank posting date';

  @override
  String get entryPostingDate => 'Posting date (optional)';

  @override
  String get entryPostingDateUnset => 'Not set; use transaction time';

  @override
  String get entryPostingTime => 'Posting time (optional)';

  @override
  String get entryPostingTimeUnset => 'Exact time not recorded';

  @override
  String get entryPostingDateClear => 'Clear posting date';

  @override
  String get entryPostingTimeClear => 'Keep date only';

  @override
  String get entryPostingDateHint =>
      'Bills use the posting date and time when provided, otherwise the transaction time. A bank-confirmed billing cycle still takes priority.';

  @override
  String get entryPostingPrecision => 'Posting time precision';

  @override
  String get entryTimePrecisionDate => 'Date only';

  @override
  String get entryTimePrecisionMinute => 'To the minute';

  @override
  String get entryTimePrecisionSecond => 'To the second';

  @override
  String get statementPostBillRefund => 'Refunds after statement';

  @override
  String get statementCorrectPaid =>
      'Correct actual payments (exclude refunds)';

  @override
  String get statementPaidCorrected =>
      'Actual payments corrected; refunds remain separate';

  @override
  String get statementPaidCorrectionRejected =>
      'Correction rejected: below existing repayment allocations';

  @override
  String get entryTimeSource => 'Transaction time source';

  @override
  String get entryPostingSource => 'Bank posting date source';

  @override
  String get entryAmountSource => 'Amount verification source';

  @override
  String get entryMerchantSource => 'Merchant source';

  @override
  String autoCaptureReplayResult(int count) {
    return 'Parsed $count events again';
  }

  @override
  String get autoCaptureQueueEmpty => 'Nothing needs attention';

  @override
  String get autoCaptureReview => 'Review entry';

  @override
  String get autoCaptureMerge => 'Merge into entry';

  @override
  String get autoCaptureUndo => 'Undo auto-post';

  @override
  String get autoCaptureRetry => 'Parse again';

  @override
  String get autoCaptureIgnore => 'Ignore';

  @override
  String get autoCaptureMisidentified => 'Mark incorrect';

  @override
  String get autoCaptureSelectVisible => 'Select current list';

  @override
  String get autoCaptureBatchMisidentified => 'Mark selected incorrect';

  @override
  String get autoCaptureBatchDelete => 'Delete selected';

  @override
  String get autoCaptureBatchMisidentifiedTitle =>
      'Mark selected events incorrect?';

  @override
  String autoCaptureBatchMisidentifiedMessage(int count) {
    return 'Mark $count selected events incorrect and remove them from the pending list. Original text is kept; existing transactions stay unchanged.';
  }

  @override
  String get autoCaptureBatchDeleteTitle => 'Delete selected capture records?';

  @override
  String autoCaptureBatchDeleteMessage(int count) {
    return 'Permanently delete $count selected capture records and their original text. Existing transactions stay unchanged.';
  }

  @override
  String autoCaptureBatchMisidentifiedResult(int count) {
    return 'Marked $count events incorrect';
  }

  @override
  String autoCaptureBatchDeleteResult(int count) {
    return 'Deleted $count capture records';
  }

  @override
  String get autoCaptureBatchChanged =>
      'The selected records have changed. Select them again.';

  @override
  String get autoCaptureNeedsMoreInfo =>
      'Could not create an entry draft. Check the notification or update a rule, then retry.';

  @override
  String get autoCaptureConfirmRefundTitle => 'Create this refund?';

  @override
  String get autoCaptureConfirmRefundMessage =>
      'This event will be linked to the selected original expense and saved as a settled refund. Confirm the amount, account, and original expense are correct.';

  @override
  String get autoCaptureSelectRefundExpenseTitle => 'Select original expense';

  @override
  String get autoCaptureSelectRefundExpenseHint =>
      'Select the expense this refund belongs to. Confirming will reduce that expense\'s net amount.';

  @override
  String get autoCaptureNoRefundExpenseCandidate =>
      'No eligible original expense was found. Check that the original transaction exists in the selected ledger and has enough refundable amount remaining.';

  @override
  String get autoCaptureRuleCreateTitle => 'New capture rule';

  @override
  String get autoCaptureRuleEditTitle => 'Edit capture rule';

  @override
  String get autoCaptureRuleName => 'Rule name';

  @override
  String get autoCaptureRuleConditions => 'Match conditions (all required)';

  @override
  String get autoCaptureRuleActions => 'Actions when matched';

  @override
  String get autoCaptureRuleSourceKind => 'Source channel';

  @override
  String get autoCaptureRuleSourceId =>
      'Source package or SMS sender (optional)';

  @override
  String get autoCaptureRuleKeyword => 'Text contains';

  @override
  String get autoCaptureRuleCardLast4 => 'Card last four';

  @override
  String get autoCaptureRuleAmount => 'Exact amount';

  @override
  String get autoCaptureRuleMatchKind => 'Detected type';

  @override
  String get autoCaptureRuleSetKind => 'Set transaction type';

  @override
  String get autoCaptureRuleAccount => 'Set account';

  @override
  String get autoCaptureRuleToAccount => 'Set destination account';

  @override
  String get autoCaptureRuleCategory => 'Set category';

  @override
  String get autoCaptureRuleTags => 'Set project/scene tags';

  @override
  String get autoCaptureRuleMerchant => 'Normalize merchant';

  @override
  String get autoCaptureRuleAny => 'Any';

  @override
  String get autoCaptureRuleNoChange => 'No change';

  @override
  String get autoCaptureRuleInvalid =>
      'Add at least one match condition and one action';

  @override
  String get autoCaptureRuleDeleteTitle => 'Delete capture rule?';

  @override
  String get autoCaptureRuleDeleteMessage =>
      'Processed events stay unchanged, but future events will no longer use this rule.';

  @override
  String get autoCaptureSourceNotification => 'Notification';

  @override
  String get autoCaptureSourceSms => 'SMS';

  @override
  String get autoCaptureSourceShared => 'Shared text';

  @override
  String get autoCaptureSourceManual => 'Manual import';

  @override
  String get autoCaptureKindCreditRepayment => 'Credit card payment';

  @override
  String get autoCaptureKindCreditLineRepayment => 'Credit-line payment';

  @override
  String get autoCaptureKindCashback => 'Cashback/reward';

  @override
  String get autoCaptureKindUnknown => 'Unknown';

  @override
  String get attentionCenterTitle => 'Issue center';

  @override
  String get attentionCenterSubtitle =>
      'Review and resolve financial data that needs attention';

  @override
  String get attentionCenterShort => 'Data issues';

  @override
  String attentionCenterPendingCount(int count) {
    return '$count pending';
  }

  @override
  String reminderEnabledAt(String time) {
    return 'Enabled · $time';
  }

  @override
  String get attentionCenterEmptyTitle => 'Nothing needs attention';

  @override
  String get attentionCenterEmptyDescription =>
      'No definite issues were found in transactions, exchange rates, statements, or automatic capture data.';

  @override
  String get attentionIssueAmountConflict => 'Amount conflicts';

  @override
  String get attentionIssueDuplicateTransaction => 'Possible duplicates';

  @override
  String get attentionIssueUnmatchedRefund => 'Unmatched refunds';

  @override
  String get attentionIssueUnallocatedRepayment => 'Unlinked repayments';

  @override
  String get attentionIssueMissingExchangeRate => 'Missing exchange rates';

  @override
  String get attentionIssueBankOnlyTransaction => 'Official source only';

  @override
  String get attentionIssueLocalOnlyTransaction => 'Local record only';

  @override
  String get attentionIssueLowConfidenceCapture => 'Low-confidence capture';

  @override
  String get attentionIssueCaptureReview => 'Capture review';

  @override
  String get attentionIssueCaptureFailure => 'Capture failures';

  @override
  String get attentionIssueAmountConflictDetail =>
      'The official source amount differs from the local record';

  @override
  String get attentionIssueDuplicateDetail =>
      'This closely resembles an existing transaction and needs merge review';

  @override
  String get attentionIssueRefundDetail =>
      'The refund has no reliable original expense match';

  @override
  String get attentionIssueRepaymentDetail =>
      'Some repayment amount is not assigned to an official statement';

  @override
  String attentionIssueMissingRateDetail(int count) {
    return 'Affects $count accounts or due recurring rules';
  }

  @override
  String get attentionIssueBankOnlyDetail =>
      'The official source has a record that is missing locally';

  @override
  String get attentionIssueLocalOnlyDetail =>
      'The local transaction has no matching official-source record';

  @override
  String get attentionIssueLowConfidenceDetail =>
      'Key details have low confidence, so this will not be posted automatically';

  @override
  String get attentionIssueCaptureReviewDetail =>
      'The automatic capture result needs manual review';

  @override
  String get attentionIssueCaptureFailureDetail =>
      'The original event was kept and can be retried from automatic capture';

  @override
  String get attentionCapturedEventFallback => 'Automatic capture record';

  @override
  String attentionMissingRateTitle(String code) {
    return '$code exchange rate';
  }

  @override
  String get attentionAllocateRepaymentTitle =>
      'Link repayment to official statements?';

  @override
  String get attentionAllocateRepaymentMessage =>
      'This repayment will be assigned by due date, earliest first. Any amount beyond billed outstanding balances will remain unassigned.';

  @override
  String get attentionAllocateRepaymentAction => 'Link automatically';

  @override
  String get attentionAllocateRepaymentSuccess =>
      'Linked to outstanding statements';

  @override
  String get attentionAllocateRepaymentNoChange =>
      'There are no outstanding statements to assign';

  @override
  String get restorePreviewTitle => 'Review restore';

  @override
  String restorePreviewSummary(int entries, int accounts, int statements) {
    return 'Restore $entries transactions, $accounts accounts, and $statements official statements.';
  }

  @override
  String restorePreviewAccount(String name, String amount) {
    return '$name: $amount';
  }

  @override
  String restorePreviewIssues(int missing, int orphan) {
    return 'Missing accounts: $missing; orphan refunds: $orphan.';
  }

  @override
  String get restorePreviewLegacyRefund =>
      'Legacy refund amounts will become separate transactions during restore and are included in this preview.';

  @override
  String get sourceEvidenceSourceId => 'Source';

  @override
  String get sourceEvidenceTransactionId => 'Source transaction ID';

  @override
  String get sourceEvidenceTransactionDate => 'Source transaction time';

  @override
  String get sourceEvidencePostingDate => 'Source posting date';

  @override
  String get sourceEvidenceAmount => 'Source amount';

  @override
  String get sourceEvidenceMerchant => 'Source merchant';

  @override
  String get entryAuditTitle => 'Change history';

  @override
  String get entryAuditExpand => 'Expand';

  @override
  String get entryAuditCollapse => 'Collapse';

  @override
  String get entryAuditActorUser => 'User';

  @override
  String get entryAuditActorCapture => 'Auto capture';

  @override
  String get entryAuditActorImport => 'Statement import';

  @override
  String get entryAuditActorStatement => 'Formal statement';

  @override
  String get entryAuditActorSystem => 'System';

  @override
  String get entryAuditCreated => 'Created transaction';

  @override
  String get entryAuditEdited => 'Edited transaction';

  @override
  String get entryAuditReconciled => 'Reconciled transaction';

  @override
  String get entryAuditRefundChanged => 'Edited refund';

  @override
  String get entryAuditAmount => 'Transaction amount';

  @override
  String get entryAuditAccountAmount => 'Account amount';

  @override
  String get entryAuditToAccountAmount => 'Incoming amount';

  @override
  String get entryAuditBaseAmount => 'Base amount';

  @override
  String get entryAuditConversionSource => 'Conversion source';

  @override
  String get entryAuditAccount => 'Payment account';

  @override
  String get entryAuditToAccount => 'Receiving account';

  @override
  String get entryAuditNote => 'Note';

  @override
  String get entryAuditTime => 'Transaction time';

  @override
  String get entryAuditPrecision => 'Time precision';

  @override
  String get entryAuditPostDate => 'Posting date';

  @override
  String get entryAuditBillingCycle => 'Billing cycle';

  @override
  String get entryAuditTags => 'Tags';

  @override
  String get entryAuditFee => 'Fee';

  @override
  String get entryAuditRefundOf => 'Original expense';

  @override
  String get entryAuditSettledAt => 'Refund settlement time';

  @override
  String get entryAuditSources => 'Source records';

  @override
  String get referenceAmountLabel => 'Converted amount (optional)';

  @override
  String get referenceAmountHint =>
      'A confirmed conversion stays fixed in statistics. Leave blank to show only the original amount; statistics use the latest rate.';

  @override
  String exchangeRateValue(Object value) {
    return 'Rate $value';
  }

  @override
  String get creditChildren => 'Currency accounts';

  @override
  String get creditParentTransactions => 'All currency transactions';

  @override
  String get creditParentPick => 'Match transaction currency automatically';

  @override
  String get entryPostingAccount => 'Posting account';

  @override
  String entryPostingAutomatic(String currency) {
    return 'Auto ($currency)';
  }

  @override
  String creditCreateCurrency(Object currency) {
    return 'Create a $currency account under this parent?';
  }

  @override
  String get creditRepaymentScope => 'Repayment scope';

  @override
  String get creditRepaymentCurrent => 'Current billed amount';

  @override
  String get creditRepaymentAll => 'All outstanding debt';

  @override
  String get creditRepaymentReferenceRequired =>
      'Partial repayment requires confirmed conversions for unpaid foreign expenses in scope. Paying all current bills is exempt; amounts beyond current bills still require confirmation.';

  @override
  String get creditFillReference => 'Complete conversions';

  @override
  String get creditRepaymentEditBatch =>
      'This belongs to a grouped repayment. Editing replaces all currency payments in this batch.';

  @override
  String get creditDeleteBatch =>
      'Deleting this record reverses every payment and debit in this repayment batch.';

  @override
  String creditChildAmount(Object currency) {
    return '$currency repayment';
  }

  @override
  String get creditSourceTotal => 'Actual total debit';

  @override
  String get creditHierarchyReview =>
      'Conflicting legacy accounts were kept separate. Review their credit parent settings to group them.';

  @override
  String get automaticExchangeRates => 'Automatic exchange rates';

  @override
  String get automaticExchangeRatesHint =>
      'Frankfurter daily reference rates, refreshed on opening the app. Only currency codes are sent. Same-day manual rates take priority.';

  @override
  String get refreshExchangeRates => 'Refresh rates';

  @override
  String get exchangeRatesOnline => 'Online reference rate';

  @override
  String exchangeRatesSynced(Object date) {
    return 'Last synced: $date';
  }

  @override
  String get exchangeRatesSyncFailed =>
      'Rate update failed. Cached rates remain available.';

  @override
  String statisticsMissingRates(Object currencies) {
    return 'Missing $currencies rates. Totals are incomplete until rates are added.';
  }

  @override
  String get clearReferenceAmount => 'Clear conversion';

  @override
  String get creditNetValue => 'Value in ledger currency';

  @override
  String get creditLinkParent => 'Parent account';

  @override
  String get creditMoveParent => 'Move to an existing parent';

  @override
  String get creditMoveParentConflict =>
      'Currency or billing settings conflict. Review the accounts first.';

  @override
  String get creditRepaymentNoDebt => 'No outstanding debt to repay.';

  @override
  String get creditRepaymentTooMuch =>
      'The payment cannot exceed this currency account’s debt.';

  @override
  String get creditAddCurrencyChild => 'Add currency subaccount';

  @override
  String creditCurrencyChildAdded(String currency) {
    return 'Added $currency subaccount';
  }

  @override
  String assetTrendMissingRateDetails(String currency, String date) {
    return 'Missing a $currency rate effective on or before $date. Add it in Currencies & rates; automatic updates do not backfill historical rates.';
  }

  @override
  String get accountParentLabel => 'Parent account';

  @override
  String get accountParentCreateNew => 'Create parent account';

  @override
  String get accountParentSettings => 'Parent account settings';

  @override
  String get accountParentNameLabel => 'Parent account name';

  @override
  String get accountParentEnable => 'Enable currency subaccounts';

  @override
  String get accountPrimaryCurrency => 'Parent account currency';

  @override
  String get accountParentValuation => 'Value in parent account currency';

  @override
  String get accountCurrencyChildExists =>
      'This parent account already has this currency. Choose another currency.';

  @override
  String get notificationCaptureLogTitle => 'Notification capture logs';

  @override
  String get notificationCaptureLogPrivacy =>
      'Logs stay on this device for the last 3 days. Allowed sources retain the text provided by the system, including notifications that fail transaction screening. Blocked or excluded sources retain no text. Content omitted by the source app cannot be recovered. Logs do not change recognition or ledger entries.';

  @override
  String get notificationCaptureLogEmpty =>
      'No capture logs in the last 3 days';

  @override
  String get notificationCaptureLogEmptyHint =>
      'Enable payment notification listening to see processing results for new notifications.';

  @override
  String get notificationCaptureLogReadFailed =>
      'Unable to read notification capture logs. Try again.';

  @override
  String get notificationCaptureLogRetry => 'Retry';

  @override
  String get notificationCaptureLogLoadMore => 'Load earlier logs';

  @override
  String get notificationCaptureLogClearTitle => 'Clear capture logs?';

  @override
  String get notificationCaptureLogClearMessage =>
      'Only notification capture logs will be deleted. Pending events, their saved notification text, and ledger entries are unchanged. This cannot be undone.';

  @override
  String get notificationCaptureLogCleared => 'Capture logs cleared';

  @override
  String get notificationCaptureLogClearFailed =>
      'Unable to clear capture logs. Your logs are unchanged. Try again.';

  @override
  String get notificationCaptureLogRecordedAt => 'Captured at';

  @override
  String get notificationCaptureLogOccurredAt => 'Notification time';

  @override
  String get notificationCaptureLogSourceId => 'Source package';

  @override
  String get notificationCaptureLogRawText => 'Notification text';

  @override
  String get notificationCaptureLogUnavailableText =>
      'The system did not provide readable notification text.';

  @override
  String get notificationCaptureLogPartialText =>
      'Some content could not be read or reached the storage limit.';

  @override
  String get notificationCaptureLogLegacyText =>
      'Older record; it may contain only part of the notification text.';

  @override
  String get notificationCaptureLogNoBody =>
      'Notification text was not retained for this result; only processing status is saved.';

  @override
  String get notificationCaptureLogDetails => 'View details and text';

  @override
  String get notificationCaptureLogCollapse => 'Collapse details';

  @override
  String get notificationCaptureLogEntryHint => 'Last 3 days';

  @override
  String get investTitle => 'Securities investments';

  @override
  String get investEnable => 'Enable securities holdings';

  @override
  String get investOpeningHoldingTitle => 'Opening holdings';

  @override
  String get investOpeningHoldingQuantity => 'Opening quantity';

  @override
  String get investOpeningOptionTitle => 'Opening option holding';

  @override
  String get investOpeningOptionHint =>
      'Record contracts already held at the opening date. Enter the total long-position cost or net short-opening proceeds; this does not change cash. Leave the cost blank if unknown.';

  @override
  String get investOpeningPortfolioHint =>
      'Enter cash and existing holdings at the same opening time. Add any stocks, funds and options you already hold. Cash includes frozen funds but excludes holdings value. Adding holdings does not charge cash again. Review and save everything together.';

  @override
  String get investOpeningEmpty =>
      'No opening holdings yet. Add them individually, or enable the account with cash only.';

  @override
  String get investOpeningAddStock => 'Add stock';

  @override
  String get investOpeningAddOption => 'Add option';

  @override
  String get investOpeningAddFund => 'Add fund';

  @override
  String get investOpeningRemove => 'Remove';

  @override
  String get investOpeningDuplicate =>
      'This security and direction are already listed. Edit the existing item instead of adding it again.';

  @override
  String get investOpeningContractConflict =>
      'The specifications for this option do not match. Check the existing item.';

  @override
  String get investOpeningPriceConflict =>
      'Long and short holdings of the same security must use the same reference price. Check the existing item.';

  @override
  String get investOpeningMarginConflict =>
      'Long and short holdings of the same option share one frozen margin. Enter the same total frozen amount.';

  @override
  String get investSetupHint =>
      'Confirm opening cash. If the old balance includes stocks, enter cash and holdings separately to avoid double counting.';

  @override
  String get investCash => 'Cash';

  @override
  String get investNetValue => 'Estimated net value';

  @override
  String get investMarketValue => 'Net holdings value';

  @override
  String get investPositionMarketValue => 'Position market value';

  @override
  String get investRealized => 'Realized P/L';

  @override
  String get investUnrealized => 'Unrealized P/L';

  @override
  String get investIncome => 'Net dividends, distributions and fees';

  @override
  String get investPositions => 'Holdings';

  @override
  String get investSortOriginal => 'Default order';

  @override
  String get investSortMarketValueDesc => 'Market value: high to low';

  @override
  String get investSortMarketValueAsc => 'Market value: low to high';

  @override
  String get investSortUnrealizedDesc => 'P&L: high to low';

  @override
  String get investSortUnrealizedAsc => 'P&L: low to high';

  @override
  String get investRecords => 'Investment records';

  @override
  String get investNewTrade => 'Record stock transaction';

  @override
  String get investEmpty => 'No securities holdings';

  @override
  String get investManualHint =>
      'Manual reference prices are in use. Quote validation only queries public data and does not change trades or valuations.';

  @override
  String get investSymbol => 'Symbol';

  @override
  String get investName => 'Security name';

  @override
  String get investMarket => 'Market';

  @override
  String get investMarketUS => 'US';

  @override
  String get investMarketCN => 'Mainland China';

  @override
  String get investMarketHK => 'Hong Kong';

  @override
  String get investBuy => 'Buy';

  @override
  String get investSell => 'Sell';

  @override
  String get investShort => 'Sell short';

  @override
  String get investCover => 'Buy to cover';

  @override
  String get investDividend => 'Dividend';

  @override
  String get investFee => 'Expense';

  @override
  String get investSplit => 'Stock split / consolidation';

  @override
  String get investTransferIn => 'Transfer in';

  @override
  String get investTransferOut => 'Transfer out';

  @override
  String get investQuantity => 'Quantity (shares)';

  @override
  String get investFundQuantity => 'Quantity (units)';

  @override
  String get investFundOpeningQuantity => 'Opening fund units (optional)';

  @override
  String get investFundNewTrade => 'Record fund transaction';

  @override
  String get investFundDistribution => 'Distribution';

  @override
  String get investFundMarketUS => 'US fund';

  @override
  String get investFundMarketCN => 'Mainland China fund';

  @override
  String get investFundMarketHK => 'Hong Kong fund';

  @override
  String get investPrice => 'Trade price';

  @override
  String get investTotalAmount => 'Total amount';

  @override
  String get investSplitNew => 'New shares';

  @override
  String get investSplitOld => 'Old shares';

  @override
  String get investFees => 'Fees / taxes';

  @override
  String get investReference => 'Manual reference price';

  @override
  String get investCost => 'Remaining total cost';

  @override
  String get investUnknown => 'Unknown / incomplete';

  @override
  String get investLong => 'Long';

  @override
  String get investShortPosition => 'Short';

  @override
  String get investOpeningCash => 'Opening cash';

  @override
  String get investOpeningQuantity => 'Opening shares (optional)';

  @override
  String get investOpeningCost => 'Opening total cost (blank if unknown)';

  @override
  String get investOpeningUnitCost => 'Opening unit cost';

  @override
  String get investOpeningUnitCostHint =>
      'Enter the average cost per share or unit. Total cost is calculated from the opening quantity; leave blank if unknown.';

  @override
  String get investAverageUnitCost => 'Average cost per share';

  @override
  String get investClearHolding => 'Clear holding';

  @override
  String get investDeleteOpeningHolding => 'Delete opening holding';

  @override
  String investClearHoldingConfirm(
    String name,
    int openingCount,
    int eventCount,
    int subscriptionCount,
    String before,
    String after,
  ) {
    return '$name\nDelete all long and short holdings and history for this security in this account:\n$openingCount opening records, $eventCount investment events and $subscriptionCount fund subscriptions (including payments, confirmations and refunds).\nCash: $before → $after\nExisting cash reconciliations remain. Other cash movements and profit/loss are recalculated from the remaining records. Other securities and accounts are not cleared. This cannot be undone.';
  }

  @override
  String investDeleteOpeningConfirm(
    String name,
    String direction,
    int openingCount,
    String before,
    String after,
  ) {
    return 'Delete the $direction opening holding for $name ($openingCount records). Later trades remain and are recalculated.\nCash: $before → $after\nUnsaved cost changes will not be saved. This cannot be undone.';
  }

  @override
  String get investRemoveTransferBlocked =>
      'This security has transfers between accounts. It cannot be removed independently because that would affect the other account.';

  @override
  String get investRemoveSettlementBlocked =>
      'This security is involved in physical option settlement. It cannot be removed independently because related stock or option records would be affected.';

  @override
  String get investRemoveHistoryBlocked =>
      'Removal would leave insufficient holdings or cash for later records. Nothing was changed. Check the related trades first.';

  @override
  String get investHoldingRemoveFailed =>
      'Nothing was deleted. Details have changed or saving failed. Reopen the confirmation and try again.';

  @override
  String get investHoldingRemoved => 'Holding records deleted';

  @override
  String get investCorrectOpeningCost => 'Correct opening holding';

  @override
  String get investOpeningShares => 'Opening shares';

  @override
  String get investOpeningTotalCost => 'Opening total cost';

  @override
  String get investCorrectOpeningCostHint =>
      'Check the opening shares and average cost per share. Their product gives the total cost; leave cost blank if unknown. Saving replays later trades and recalculates remaining holdings and profit/loss without changing cash or trade records. Insufficient shares for later sales, transfers or settlement will prevent saving. Saved valuations need to be checked again.';

  @override
  String get investOpeningQuantityInvalid =>
      'Enter positive opening shares with up to twelve integer digits and eight decimal places. Use the delete action to remove an opening holding.';

  @override
  String get investUnitCostInvalid =>
      'Enter a non-negative cost per share with up to eight decimal places, and check that the total cost is within the supported range.';

  @override
  String get investCostChanged =>
      'The holding details have changed. Go back and reopen opening holding correction. Your draft has not been saved.';

  @override
  String get investCostCorrectionFailed =>
      'The opening holding was not saved. Check whether the quantity and cost affect later sales, transfers or settlement. Original records remain unchanged if saving fails.';

  @override
  String get investFinance =>
      'This account is confirmed to allow actual financing / negative cash';

  @override
  String get investSaveError =>
      'Not saved. Check numbers, currency, cash, opening date and subsequent holdings.';

  @override
  String get marketNoSecurities =>
      'No securities have been recorded yet, so there are no quote details to show. Record a securities trade or existing holdings to view them here.';

  @override
  String get marketSettings => 'Networking and refresh';

  @override
  String get marketHoldings => 'Security reference quotes';

  @override
  String get marketEmptyHoldings =>
      'No holding quotes to show yet. Record a securities trade or existing holdings to view quotes and choose valuation prices here.';

  @override
  String get marketReferencePrice => 'Current reference quote';

  @override
  String get investSearchOnline => 'Search securities online';

  @override
  String get investSearchOnlineConsent =>
      'Click to send only your entered symbol or name to Tencent. The service can see your IP; account, holding and amount data are not sent. Results only complete the symbol and name. Review the name, market and instrument type.';

  @override
  String get investSearchOnlineFailed =>
      'Security search failed. Try again later or enter details manually.';

  @override
  String get investSearchNoResults =>
      'No matching securities found. You can enter the details manually.';

  @override
  String get investDelete => 'Delete investment record';

  @override
  String get investDeleteHint =>
      'Cash, costs and later holdings will be recalculated. Transfers must be handled as a complete batch.';

  @override
  String get investDate => 'Trade time';

  @override
  String get investNote => 'Note';

  @override
  String get investSplitHint =>
      'For a split, enter new shares as quantity and old shares as price. Total cost stays unchanged; confirm the reference price separately. For dividends or expenses, price is the total amount.';

  @override
  String get investOpeningDate => 'Opening effective time';

  @override
  String get investReprice => 'Change reference price';

  @override
  String get investTransfer => 'Transfer holdings';

  @override
  String get investTarget => 'Destination account';

  @override
  String get investCostEdit => 'Complete opening cost';

  @override
  String get investCashCheck => 'Confirm cash';

  @override
  String get investCashHint =>
      'Adjusts cash only; stock quantities and costs remain unchanged.';

  @override
  String get investShortHint =>
      'Short positions carry a repurchase obligation. Short-sale proceeds do not immediately increase net assets.';

  @override
  String get investEnableOpening => 'Enable and opening position';

  @override
  String get investCurrency => 'Settlement currency';

  @override
  String get investTransferHint =>
      'Both accounts must be enabled investments in the same book and currency.';

  @override
  String get investSave => 'Save';

  @override
  String get investNoQuotes => 'Missing reference prices; net value incomplete';

  @override
  String get investEventType => 'Action';

  @override
  String get investReferenceConsent =>
      'A new security uses the reference price you confirm here; you can change it later.';

  @override
  String get investCurrentCash => 'Current book cash';

  @override
  String get investNoOptions =>
      'Stock and option bookkeeping use manual reference prices. Public quotes are used only to validate sources.';

  @override
  String get investFetchedAt => 'Fetched at';

  @override
  String get optionTitle => 'Option trades and settlement';

  @override
  String get optionCall => 'Call';

  @override
  String get optionPut => 'Put';

  @override
  String get optionPhysical => 'Physical exercise / assignment';

  @override
  String get optionCashSettlement => 'Cash settlement';

  @override
  String get optionUnsupported => 'Nonstandard / incomplete';

  @override
  String get optionBuyOpen => 'Buy to open';

  @override
  String get optionSellClose => 'Sell to close';

  @override
  String get optionSellOpen => 'Sell to open';

  @override
  String get optionBuyClose => 'Buy to close';

  @override
  String get optionExpire => 'Confirm worthless expiry';

  @override
  String get optionMargin => 'Frozen cash margin';

  @override
  String get optionMarginAfter =>
      'Confirmed frozen total after this action (blank: unchanged; 0: release)';

  @override
  String get optionMarginHint =>
      'Frozen funds remain in cash. Cash less frozen funds is a reference, not broker buying power. Closing does not release funds automatically.';

  @override
  String get optionAvailableCash => 'Reference available cash';

  @override
  String get optionManualHint =>
      'Record actual option activity manually. Verify the contract code, expiry, multiplier and deliverables. Quote queries do not create contracts.';

  @override
  String get optionSelect => 'Select an existing contract';

  @override
  String get optionCode => 'Full contract code';

  @override
  String get optionUnderlying => 'Underlying stock symbol';

  @override
  String get optionUnderlyingName => 'Underlying stock name';

  @override
  String get optionExpiry => 'Contract expiry date';

  @override
  String get optionStrike => 'Strike price (contract identity)';

  @override
  String get optionMultiplier => 'Premium multiplier per contract';

  @override
  String get optionDeliverableShares => 'Actual shares delivered per contract';

  @override
  String get optionExerciseCash => 'Total exercise cash per contract';

  @override
  String get optionSpecification => 'Specification source / missing details';

  @override
  String get optionSpecConfirmed =>
      'I have verified settlement, deliverables and currency amounts';

  @override
  String get optionContracts => 'Contracts (positive integer)';

  @override
  String get optionPremium => 'Premium per unit';

  @override
  String get optionActualSettlement => 'Actual total cash settlement';

  @override
  String get optionSettlementConfirmed =>
      'I confirm the actual settlement / worthless expiry';

  @override
  String get optionUncoveredConsent =>
      'For a call assignment, allow uncovered shares to become a stock short position with a repurchase obligation';

  @override
  String get optionUnderlyingReference =>
      'Manual reference price for delivered stock';

  @override
  String get optionPreview => 'Preview resulting cash and holdings';

  @override
  String get optionAdjustmentHint =>
      'Enter premium multiplier, delivered shares and exercise cash independently. Do not infer adjusted-contract cash from strike times delivered shares.';

  @override
  String get optionVerifySpec => 'Verify contract specifications';

  @override
  String get optionSpecOnlyHint =>
      'Completes specifications without creating trades or cash movements. Pricing identity and settled deliverables are locked.';

  @override
  String get optionPending =>
      'Pending: expiry, unverified specifications or underlying adjustment. Holdings are retained.';

  @override
  String get optionValidationError =>
      'Not saved or preview unavailable. Check integer contracts, contract specifications, confirmation, holdings/cash, reference prices and later events. Unsupported deliverables remain pending.';

  @override
  String get marketTitle => 'Reference quotes';

  @override
  String get marketEnable => 'Enable reference quote requests';

  @override
  String get marketAutomatic =>
      'Refresh every 5 minutes while the app is in the foreground';

  @override
  String get marketRefresh => 'Refresh reference quotes';

  @override
  String get marketConsent =>
      'When enabled, only security/contract codes go to connected sources, which can see your IP. Quantities, costs, accounts, balances and notes are not sent. Automatic refresh checks current-ledger holdings and saved US options while the app is foregrounded and unlocked.';

  @override
  String get marketGatePending =>
      'No source has passed automatic valuation review. Manual reference prices remain available.';

  @override
  String get marketResearchConsent =>
      'When enabled, stock symbols go to Tencent, public fund identifiers and page language to CMS, and option underlying symbols, contract codes and expiry dates to Nasdaq. No account or key is required. Providers can see your IP; position sizes, costs, ledger accounts, balances and notes are not sent. Automatic refresh checks current-ledger holdings and saved US options only while the app is foregrounded and unlocked.';

  @override
  String get marketResearchNote =>
      'Reference prices are available for supported stocks, CMS USD Money Market Fund Class B daily NAV and Nasdaq US options. Choose separately for each security whether to use quotes for valuation. Unknown option quote times are labeled; fetch time is not trade time. Coverage is not guaranteed. Failed or missing option quotes use the original manual fallback price. Reference returns do not create income entries.';

  @override
  String get marketSourceResearch => 'Public reference source';

  @override
  String get marketSourceConnected => 'Connected';

  @override
  String get marketSecurityUnsupported =>
      'This source does not cover this security. Using the manual reference price.';

  @override
  String get marketQuoteOlderThanOneDay =>
      'This quote is more than 24 hours old, possibly from before the market closed. It remains in use if market valuation is enabled. Check its time.';

  @override
  String get marketOptionUnsupported =>
      'Check the full US option symbol against its contract details. No key is required. Unsupported contracts keep the manual price; TEST examples are never queried.';

  @override
  String get marketSourceReview => 'Source terms and field review';

  @override
  String get marketUseForValuation =>
      'Use eligible quotes for valuation (off: persistent manual price)';

  @override
  String get marketSaveFailed =>
      'Quote settings were not saved or the source is unavailable. Keep a manual reference price.';

  @override
  String get marketManualFallback => 'Manual fallback reference price';

  @override
  String get marketNoQuote =>
      'No eligible quote. Using the manual fallback price.';

  @override
  String get marketReady => 'Eligible quotes cached';

  @override
  String get marketUnavailable =>
      'This source/instrument is unavailable. Previous reference prices are retained.';

  @override
  String get marketFailed =>
      'Some quotes failed or were unavailable. Options use manual fallback prices; other sources keep valid cached quotes.';

  @override
  String get marketCooldown =>
      'This account\'s automatic refresh is not due yet. You can refresh manually.';

  @override
  String get marketNotCached =>
      'Quotes were not cached. Current results are available only in memory.';

  @override
  String get marketIdle => 'Not refreshed; networking is off by default';

  @override
  String get marketAttempt => 'Last attempt';

  @override
  String get marketNextRefresh => 'Next automatic refresh from';

  @override
  String get marketQuoteTime => 'Source quote time';

  @override
  String get marketQuoteTimeUnknown => 'Quote time unknown';

  @override
  String get marketNavDate => 'NAV date';

  @override
  String get marketStateUnknown =>
      'Trading state or delay may be unknown; cached quotes are not guaranteed real-time';

  @override
  String get marketEffectiveHint =>
      'Estimated net value uses cached quotes and manual fallback prices. Quotes never change actual trades, quantities or cash.';

  @override
  String get marketEffectivePrice => 'Market reference price';

  @override
  String get marketSetManual => 'Switch to a manual reference price';

  @override
  String get investHistory => 'Valuation history';

  @override
  String get investHistoryCapture => 'Save current valuation evidence';

  @override
  String get investHistorySaved => 'Current valuation evidence saved';

  @override
  String get investHistoryHint =>
      'Manually saved valuation evidence retains its prices and exchange rates, separately from automatic fund reference history. Missing dates stay empty. Earlier ledger edits require affected observations to be reviewed.';

  @override
  String get investHistoryEmpty =>
      'No manually saved valuation evidence yet. Save a current observation to view it here.';

  @override
  String get investHistoryGap =>
      'Some historical dates lack valid prices, exchange rates or valuation evidence. View saved observations in the investment account valuation history.';

  @override
  String get investHistoryInvalid =>
      'The ledger was revised or price evidence is incomplete. This observation cannot be used in historical totals.';

  @override
  String get investHistoryBase => 'Net value in the saved base currency';

  @override
  String get investHistoryRate => 'Saved reference exchange rate';

  @override
  String get investLongValue => 'Long position value';

  @override
  String get investShortObligation => 'Short position obligation';

  @override
  String get marketOpen => 'Source status: open';

  @override
  String get marketClosed => 'Source status: closed';

  @override
  String get marketHalted => 'Source status: halted';

  @override
  String marketDelayKnown(int minutes) {
    return 'Source-declared delay: $minutes minutes';
  }

  @override
  String get investHistorySingleObservation =>
      'One observation saved. A trend appears after at least two valid observations are saved.';

  @override
  String get investSecurityDetails => 'Security details';

  @override
  String get investTradeDetails => 'Trade details';

  @override
  String get investContractTerms => 'Contract terms';

  @override
  String get investValuationBasis => 'Valuation basis';

  @override
  String get marketAwaitingReview => 'Pending review';

  @override
  String get optionRightType => 'Option type';

  @override
  String get investCashShare => 'Cash share';

  @override
  String get investHoldingsShare => 'Holdings share';

  @override
  String get investShortShare => 'Short obligation share';

  @override
  String get investAllocationHint => 'Shares use this account\'s total assets.';

  @override
  String get investAllocationLiabilityHint =>
      'Shares use positive cash, long positions, and pending subscription assets. Short obligations and financing count as liabilities.';

  @override
  String get fundOperations => 'Fund actions';

  @override
  String get fundBuyByAmount => 'Buy by amount';

  @override
  String get fundRecordHolding => 'Record existing holding';

  @override
  String get fundAcquireEvent => 'Subscription confirmation';

  @override
  String get fundHoldingBaselineEvent => 'Holding baseline';

  @override
  String get fundChoose => 'Choose fund';

  @override
  String get fundCmsUsdName => 'CMS USD Money Market Fund Class B';

  @override
  String get fundNoEligible =>
      'No fund is available in this account yet. Manually add a Hong Kong or mainland China fund in the same currency.';

  @override
  String get fundAddManually => 'Add fund manually';

  @override
  String get fundEditIdentity => 'Edit fund details';

  @override
  String get fundCode => 'Fund code / ISIN';

  @override
  String get fundName => 'Fund name (including share class)';

  @override
  String get fundIdentityDraftHint =>
      'Enter the fund code, name and market. The currency follows this account. Details remain a draft until you save the subscription or existing holding on the previous page.';

  @override
  String get fundIdentityInvalid =>
      'Enter a valid fund code and name. Use up to 64 letters, digits, dots, underscores or hyphens for the code, and up to 160 characters for the name.';

  @override
  String get fundSearchOnline => 'Look up fund by ISIN';

  @override
  String get fundSearchConsent =>
      'Tapping looks up the ISIN in Tiger Community\'s public fund information, with existing official sources used when needed. Providers can see the ISIN and your IP address; no accounts, holdings or amounts are sent. Lookup is not limited to specific fund companies. Check third-party information against your broker\'s records and confirm the name, share class, currency and source before filling in.';

  @override
  String get fundSearchNoResults =>
      'No fund details were found for this ISIN. Continue entering details manually; public services may not have listed it yet.';

  @override
  String get fundSearchChooseResult =>
      'Public fund details found. Review the information below; it will only enter your draft after confirmation.';

  @override
  String get fundSearchFailed =>
      'Fund lookup failed. Try again later or continue entering details manually.';

  @override
  String get fundSearchInvalidIsin =>
      'Enter a valid 12-character ISIN, including the correct final check digit.';

  @override
  String get fundSearchResultTitle => 'Review lookup result';

  @override
  String get fundSearchShareClass => 'Share class';

  @override
  String get fundSearchNotProvided => 'Not provided by source';

  @override
  String get fundSearchCopySource => 'Copy source link';

  @override
  String get fundSearchCopyFailed =>
      'Could not copy the link. Long-press the source URL to copy it.';

  @override
  String get fundSearchConfirm => 'Confirm and fill in';

  @override
  String get fundSearchConfirmed =>
      'The confirmed details are now in your draft. Save to return to the subscription or existing-holdings form.';

  @override
  String get fundSearchIncomplete =>
      'The source details are incomplete or cannot be used in this form. Review the source and enter the details manually.';

  @override
  String fundSearchMarketHint(String market) {
    return 'The selected market is “$market”. Check it against your broker\'s records. Lookup does not choose a market from the ISIN prefix.';
  }

  @override
  String fundSearchCurrencyMismatch(
    String fundCurrency,
    String accountCurrency,
  ) {
    return 'This share class uses $fundCurrency, but this account uses $accountCurrency. It cannot be added to this account. Switch to an account in the matching currency.';
  }

  @override
  String get fundIdentityDraftTitle => 'Fund details draft';

  @override
  String get fundManualNavHint =>
      'Lookup does not supply transaction NAV or automatic returns. Enter NAV, actual units and the earning start date from broker records. Income per 10,000 units and seven-day annualized yield are not unit NAV.';

  @override
  String get fundCashAmount => 'Total cash payment, including fees';

  @override
  String get fundRequestFee => 'Fees included in total payment';

  @override
  String get fundEstimatedNav =>
      'Estimated NAV (optional; does not confirm a trade)';

  @override
  String get fundConfirmedNav => 'Broker-confirmed NAV';

  @override
  String get fundHoldingNav => 'Holding baseline NAV';

  @override
  String get fundConfirmedQuantityOptional =>
      'Broker-confirmed units (optional check)';

  @override
  String get fundEstimatedQuantity => 'Calculated reference units';

  @override
  String get fundUsedQuantity => 'Units used for this record';

  @override
  String get fundRequestedAt => 'Application time';

  @override
  String get fundPaidAt => 'Actual payment time';

  @override
  String get fundAlreadyPaid => 'Payment has actually occurred';

  @override
  String get fundExpectedConfirmationDate =>
      'Expected confirmation date (reference only)';

  @override
  String get fundHasExpectedConfirmationDate =>
      'Enter an expected confirmation date';

  @override
  String get fundConfirmedAt => 'Actual confirmation time';

  @override
  String get fundNavDate => 'Confirmed NAV date (Hong Kong date)';

  @override
  String get fundEarningStartDate => 'Return start date (Hong Kong date)';

  @override
  String get fundAccrualRule => 'Return attribution rule';

  @override
  String get fundAccrualDealNavDate => 'Actual dealing NAV date';

  @override
  String get fundAccrualExplicitStartDate =>
      'Separate start date (original rule)';

  @override
  String get fundDealNavBasisDate =>
      'Dealing NAV baseline date (Hong Kong date)';

  @override
  String get fundDealNavDateHint =>
      'CMS USD Money Market Fund Class B establishes the holding baseline on the actual dealing NAV date. Later NAV changes belong to their published intervals; a delayed confirmation notice does not defer returns. The dealing date establishes the baseline only; fees and dealing differences are shown separately. Hong Kong day-end is a daily reporting boundary, not an actual execution time. Enter the actual dealing NAV and date, not the latest available NAV.';

  @override
  String get fundLegacyAccrualHint =>
      'This record retains its separate start date. After checking actual dealing NAV, units and dates, you may switch to the dealing NAV date rule and review again. The saved record stays unchanged until you save.';

  @override
  String get fundConfirmationCheck =>
      'I checked broker units, NAV, amount differences and dates';

  @override
  String get fundSubmissionHint =>
      'An application is not a completed trade. Actual payment reduces cash and becomes a pending subscription asset. Public NAV is an estimate and never confirms your personal application automatically.';

  @override
  String get fundConfirmationHint =>
      'Enter the broker\'s confirmation. Confirmation, NAV and return start dates are stored separately. Before the return start date, the amount remains a pending activation asset without early returns.';

  @override
  String get fundOpeningHint =>
      'Enter actual units, total cost and the matching NAV at reconciliation. Unrealized profit/loss is calculated automatically. The baseline replaces units and cost without another cash payment or income entry; later trades are replayed.';

  @override
  String get fundNetAmount => 'Net subscription amount';

  @override
  String get fundTargetMarketValue =>
      'Cost plus reported unrealized profit/loss';

  @override
  String get fundQuantityValue => 'NAV value of the units used';

  @override
  String get fundAmountDifference => 'Target amount minus unit value';

  @override
  String get fundQuantityInferredHint =>
      'Units inferred from a subscription amount are a reference. Check broker-confirmed units; differences never overwrite actual payment or cost.';

  @override
  String get fundMismatchHint =>
      'Confirmed units differ from the entered amount. Check the difference first. Actual amounts remain unchanged and unrealized profit/loss is not recorded as income.';

  @override
  String get fundNoPreview =>
      'Enter valid amounts and the matching NAV to preview units. An unconfirmed application can leave NAV blank.';

  @override
  String get fundPendingTitle => 'Fund applications and in-transit assets';

  @override
  String get fundStatusUnpaid => 'Awaiting payment';

  @override
  String get fundStatusPending => 'Paid; awaiting confirmation';

  @override
  String get fundStatusScheduled => 'Confirmed; not yet effective';

  @override
  String get fundStatusEffective => 'Confirmed and effective';

  @override
  String get fundStatusRefundPending => 'Cancelled; awaiting refund';

  @override
  String get fundStatusRefunded => 'Refund received';

  @override
  String get fundStatusCancelled => 'Cancelled before payment';

  @override
  String get fundRecordPayment => 'Record payment or edit application';

  @override
  String get fundConfirmSubscription => 'Enter confirmation';

  @override
  String get fundEditConfirmation => 'Review confirmation';

  @override
  String get fundCancelSubscription => 'Cancel application or record refund';

  @override
  String get fundRefundReceived => 'Refund has actually arrived';

  @override
  String get fundCancelledAt => 'Actual cancellation time';

  @override
  String get fundRefundedAt => 'Actual refund time';

  @override
  String get fundRefundAmount => 'Actual refund amount';

  @override
  String get fundSaveCancellation => 'Save cancellation / refund';

  @override
  String get fundCancelHint =>
      'A paid amount awaiting refund remains an asset; unreturned money is not a loss. A confirmed subscription cannot be cancelled here; record a sale when appropriate.';

  @override
  String get fundDeleteRequest => 'Delete unpaid application';

  @override
  String get fundDeleteRequestHint =>
      'Only an unpaid, unconfirmed application can be deleted. Actual payments and confirmations cannot be erased by deleting an application.';

  @override
  String get fundHoldingCost => 'Existing holding total cost';

  @override
  String get fundHoldingQuantity => 'Actual units held (required)';

  @override
  String get fundHoldingMarketValue => 'Market value at entered NAV';

  @override
  String get fundCalculatedUnrealized => 'Calculated unrealized profit/loss';

  @override
  String get fundHoldingCalculationHint =>
      'Baseline profit/loss = actual units × corresponding NAV − total cost. No income entry is created. Any existing current reference price is retained and can be updated in Reference quotes.';

  @override
  String get fundHoldingNoPreview =>
      'Enter total cost, actual units and the matching NAV to calculate market value and unrealized profit/loss.';

  @override
  String get fundHoldingCheck =>
      'I checked actual units, total cost, NAV and all dates';

  @override
  String get fundLegacyInferredQuantityHint =>
      'These legacy units were inferred from an amount. Check the broker holding; unchanged units retain their original inferred status.';

  @override
  String get fundReportedUnrealized =>
      'Unrealized profit/loss at the same time (may be negative)';

  @override
  String get fundBaselineDate => 'Holding reconciliation time';

  @override
  String get fundReadCachedNav => 'Use cached NAV as a reference';

  @override
  String get fundPendingValue =>
      'Unconfirmed / not-yet-effective subscriptions';

  @override
  String get fundSaveRequest => 'Save subscription application';

  @override
  String get fundScheduleHint =>
      'An expected date never confirms a trade automatically. Enter actual payment, confirmation and refund times only after they occur. Returns follow the rule saved with the record; delayed display does not mean a later start.';

  @override
  String get fundSaveValidation =>
      'Check amounts, dates, NAV, units and confirmation. The record has not been saved.';

  @override
  String get fundPaidAmountLocked =>
      'The actual total payment is read-only. Its fee allocation may be corrected from the broker confirmation without another cash deduction.';

  @override
  String get fundTotalCost => 'Total holding cost, including fees';

  @override
  String get fundCashNotDeducted =>
      'An existing holding baseline does not deduct cash again.';

  @override
  String get fundReferenceHistoryTitle => 'Fund reference history';

  @override
  String get fundReferenceDailyProfit => 'NAV-period reference return';

  @override
  String get fundReferenceProfitIntervalLabel => 'Return interval';

  @override
  String fundReferenceProfitInterval(String start, String end) {
    return '$start to $end';
  }

  @override
  String get fundReferenceSubscriptionAdjustment =>
      'Of which: subscription fees and settlement adjustments';

  @override
  String get fundReferenceCumulativeProfit =>
      'Cumulative reference profit/loss';

  @override
  String get fundReferenceMarketValue => 'Fund reference value';

  @override
  String get fundReferenceAccountNetValue => 'Account reference net assets';

  @override
  String get fundReferenceAccountAssets => 'Account reference assets';

  @override
  String get fundReferenceAccountLiabilities => 'Account reference liabilities';

  @override
  String get fundReferenceCash => 'Historical cash';

  @override
  String get fundReferenceNav => 'NAV per unit';

  @override
  String get fundReferenceDetails => 'NAV-date details';

  @override
  String get fundReferenceHistoryEmpty =>
      'No eligible fund NAV history. Enable networking, refresh, and adopt eligible quotes for this fund in Reference quotes.';

  @override
  String get fundReferenceHistoryHint =>
      'Reference returns use published NAV dates, actual holdings and in-transit subscriptions in the account currency. Principal movements are excluded. Intervals spanning weekends are not split into daily cash income. Edits recalculate figures without creating income entries.';

  @override
  String get fundReferenceMissingPrices =>
      'Some dates lack valid same-date prices for other securities. Complete account assets remain unknown; current prices never fill the gaps. Fund value and reference returns remain available.';

  @override
  String fundReferenceMissingSecurities(String securities) {
    return 'Missing historical prices: $securities';
  }

  @override
  String get fundReferenceUnknownProfitHint =>
      'The first NAV period and intervals containing transfers or holding reconciliations have unknown returns. Incomplete costs also leave cumulative profit/loss unknown. Existing holdings continue cumulative profit/loss from the latest baseline. Reference returns do not mean cash was received.';

  @override
  String get fundReferenceSinglePoint =>
      'Only one NAV observation is available. A trend is not drawn yet.';

  @override
  String fundReferenceShowAll(int count) {
    return 'View all $count NAV dates';
  }

  @override
  String get fundReferenceShowRecent => 'Show only the latest 20 NAV dates';

  @override
  String fundReferenceHistoryLimited(int limit) {
    return 'Only the latest $limit NAV dates are shown.';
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
  String get ledgerBookType => 'Ledger type';

  @override
  String get ledgerBookTypeNormal => 'General ledger';

  @override
  String get ledgerBookTypeInvestment => 'Investment ledger';

  @override
  String get ledgerBookTypeHelp =>
      'Changes the default entry flow only. Existing accounts and transactions are kept.';

  @override
  String get ledgerBookCreatedSwitchFailed =>
      'The ledger was created, but switching failed. Select it in the ledger list.';

  @override
  String get accountEditInformation => 'Edit details';

  @override
  String get accountFundingEntries => 'Cash movements';

  @override
  String get accountPropertyYes => 'Yes';

  @override
  String get accountPropertyNo => 'No';

  @override
  String get entryNewRecord => 'New record';

  @override
  String get entryModeGeneral => 'Bookkeeping';

  @override
  String get entryModeInvestment => 'Investment';

  @override
  String get entryInvestmentAccount => 'Securities account';

  @override
  String get entryInvestmentInstrument => 'Investment activity';

  @override
  String get entrySelectInvestmentAccount => 'Choose securities account';

  @override
  String get entryNoSecuritiesAccount =>
      'This ledger has no available securities accounts.';

  @override
  String get entryCreateSecuritiesAccount => 'Create securities account';

  @override
  String get entryInitializeSecuritiesAccount => 'Set up an existing account';

  @override
  String get entrySavedCurrent =>
      'This record is saved. Other drafts are still unsaved.';

  @override
  String get entrySavedReadOnly =>
      'This record is saved. Switch to another draft to keep editing.';

  @override
  String get entryMultipleDraftsUnsaved =>
      'There are several unsaved drafts. Save submits only the current record. Discard exits and removes all unsaved drafts.';

  @override
  String get entrySaveCurrent => 'Save current';

  @override
  String get entryDiscardAll => 'Discard all and exit';

  @override
  String get entryBookUnavailable =>
      'The target ledger or account has changed. Go back and review it before retrying.';

  @override
  String get securitiesOpeningCashHint =>
      'Enter verified cash, or 0 for a zero cash account';

  @override
  String get securitiesOpeningCashRequired =>
      'Enter an opening cash amount of 0 or more';

  @override
  String get optionLookup => 'Look up contract and quote';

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
      'Use a USD account and a complete standard US option symbol. Enter other markets, adjusted contracts and TEST examples manually.';

  @override
  String get optionLookupNameFallback =>
      'The underlying name was not found. Keep or edit the name generated from the symbol.';

  @override
  String get optionLookupNetworkDisabled =>
      'Contract details parsed. Enable quote networking to look up an option reference price without a key. Enter the premium multiplier from broker records.';

  @override
  String get optionLookupUnavailable =>
      'No quote source is available for this contract. Enter a reference price manually.';

  @override
  String get optionLookupNoQuote =>
      'No valid reference price was found. Check the symbol or enter a price manually. The source may not cover this underlying, expiry or contract.';

  @override
  String get optionLookupFailed =>
      'The option reference lookup failed. Retry later or enter a price manually. Existing manual prices and contract details are retained.';

  @override
  String optionLookupDelayHint(int minutes) {
    return 'At least $minutes minutes delayed. Shows the latest available trade, which may be older.';
  }

  @override
  String get optionLookupRetry =>
      'Lookup details or quote settings changed. Look up the contract again.';

  @override
  String get optionLookupEnable => 'Enable quote networking and retry';

  @override
  String get optionLookupMidpoint => 'Reference price (bid/ask midpoint)';

  @override
  String get optionLookupLast => 'Reference price (last trade)';

  @override
  String get optionLookupOpeningHint =>
      'This lookup returns a reference price, not a historical opening price. Check it against the opening date before using it for past holdings.';

  @override
  String get optionLookupIdentityConflict =>
      'The underlying, expiry, right or strike does not match the complete symbol. Check that these fields match before continuing.';

  @override
  String get optionLookupUsePrice => 'Fill reference price';

  @override
  String get optionContractDetails => 'Contract details';

  @override
  String get optionSettlementDetails => 'Exercise and settlement';

  @override
  String get optionMoreFields => 'More information';

  @override
  String get optionContractDetailsHint => 'Name, underlying and contract terms';

  @override
  String get optionSettlementDetailsHint =>
      'Settlement method, deliverables and verification';

  @override
  String get optionMoreFieldsHint => 'Reference price, reserved cash and note';

  @override
  String get optionOpeningMoreFieldsHint => 'Reserved margin';

  @override
  String get optionExpand => 'Expand';

  @override
  String get optionCollapse => 'Collapse';

  @override
  String get optionMultiplierHelp =>
      'Total premium = contracts × trade price × multiplier. Nasdaq reference quotes do not provide a verified premium multiplier. Enter it manually from your broker’s contract specification.';

  @override
  String get optionLookupCompactHint =>
      'A full US symbol fills identity locally. Enable quote networking for Nasdaq reference prices without a key. Public underlying symbols, contract codes and expiry dates are sent; the provider can see your IP. Verify multipliers and delivery terms using broker records.';

  @override
  String get optionUseTradePrice =>
      'Use trade price as a provisional valuation';

  @override
  String get optionEnterReference => 'Enter a reference price or adopt a quote';

  @override
  String optionReferenceSummary(String price) {
    return 'Valuation basis: $price per unit';
  }

  @override
  String optionPremiumCalculation(
    String quantity,
    String price,
    String multiplier,
    String total,
  ) {
    return 'Total premium before fees: $quantity contracts × $price × $multiplier = $total';
  }

  @override
  String get optionFixFields =>
      'Not saved. Correct the highlighted fields, then try again.';

  @override
  String optionRequiredField(String field) {
    return 'Enter $field.';
  }

  @override
  String get optionQuantityError =>
      'Enter a positive whole number of contracts, such as 1 or 2.';

  @override
  String get optionMultiplierError =>
      'Enter a premium multiplier greater than 0, checked against the contract specification.';

  @override
  String get optionPositiveNumberError =>
      'Enter a valid number greater than 0 (up to eight decimal places).';

  @override
  String get optionNonNegativeNumberError =>
      'Enter a valid number of 0 or greater (up to eight decimal places).';

  @override
  String get optionSourceRequiredError =>
      'Enter the verification source, such as your broker’s contract details or settlement statement.';

  @override
  String get optionReferenceRequiredError =>
      'Enter a reference price, or select “Use trade price as a provisional valuation”.';

  @override
  String get optionOpeningReferenceRequiredError =>
      'Enter the reference premium at that time to value the holding.';

  @override
  String get optionAccountUnavailableError =>
      'This account is unavailable or the ledger has changed. Go back and reopen the editor.';

  @override
  String optionBeforeOpeningError(String date, String time) {
    return 'The trade is before the investment opening time ($date $time). Check the actual trade time; contracts already held at opening belong in opening holdings.';
  }

  @override
  String get optionCashInsufficientError =>
      'Cash is insufficient at this trade or a later trade. Check opening cash, actual deposits and their dates; financing is not enabled for this account.';

  @override
  String get optionPositionExceededError =>
      'The closing or settlement quantity exceeds the available position. Check the quantity and long/short side.';

  @override
  String get optionExpiredContractError =>
      'The trade is after expiration. Check the date or choose the actual expiry/settlement operation.';

  @override
  String get optionBeforeExpiryError =>
      'Worthless expiration cannot be confirmed before the expiration date. Check the operation date.';

  @override
  String get optionSpecificationRequiredError =>
      'Before settlement, select the actual settlement method, complete the specification and confirm it.';

  @override
  String get optionSettlementConfirmationError =>
      'Check the broker’s result and confirm the actual settlement or worthless expiration.';

  @override
  String get optionUnknownCostError =>
      'Physical settlement requires the full option cost. Fill in the unknown opening cost in the holding first.';

  @override
  String get optionUnderlyingSharesError =>
      'There are not enough underlying shares for put exercise. Check the shares held and contracts to settle.';

  @override
  String get optionUncoveredError =>
      'There are not enough shares to cover call assignment. Check the holding; continuing requires explicit consent to create a short stock position for the uncovered part.';

  @override
  String get optionIdentityLockedError =>
      'This contract has existing records. Its expiration, right, underlying or multiplier cannot be changed. Check that you selected the correct contract.';

  @override
  String get optionAdjustedContractError =>
      'The underlying has been adjusted and the contract needs review. Verify the adjusted contract specification first.';

  @override
  String get optionFeesExceedError =>
      'Fees exceed the premium received for this opening sale. Check fees, trade price and multiplier.';

  @override
  String get optionSubsequentEventError =>
      'This change would invalidate a later trade or settlement. Review the dates, quantities and costs of later records first.';

  @override
  String get optionOtherValidationError =>
      'The portfolio could not be validated. Check contract details, amount limits and existing trades. Your draft is preserved and has not been saved.';

  @override
  String get optionPreviewStaleError =>
      'Account data has changed. Preview cash and positions again before saving.';

  @override
  String get optionSaveFailedError =>
      'Saving failed and your draft is preserved. Preview again and retry; if it still fails, check the app log.';

  @override
  String optionCashPrecisionError(int digits) {
    return 'Use the account currency precision: at most $digits decimal places.';
  }
}
