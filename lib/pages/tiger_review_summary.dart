import 'package:flutter/material.dart';

import '../app/common_widgets.dart';
import '../app/investments/investment_widgets.dart';
import '../l10n/app_localizations.dart';

/// 展示老虎证券所选币种的期初现金或现金对账结果。金额均由调用方按币种格式化。
class TigerReviewSummary extends StatelessWidget {
  /// [cash] 是将要计入该币种期初的现金，[positionCount] 是同一币种的持仓条目数。
  /// 已有账户还传入 [ledgerCash] 和 [difference]，方便确认前比对现有余额。
  const TigerReviewSummary.opening({
    super.key,
    required String cash,
    required int this.positionCount,
    required this.updatedAt,
    this.ledgerCash,
    String? difference,
  }) : assert((ledgerCash == null) == (difference == null)),
       _amount = cash,
       _otherCash = difference;

  /// [difference] 是券商现金减账本现金的结果。
  /// [brokerCash] 和 [ledgerCash] 是同币种的两方金额，缺失值由上层传入相应提示。
  const TigerReviewSummary.reconciliation({
    super.key,
    required String difference,
    required String brokerCash,
    required String this.ledgerCash,
    required this.updatedAt,
  }) : _amount = difference,
       positionCount = null,
       _otherCash = brokerCash;

  final String _amount;

  /// 已按设备语言和时区格式化的抓取时间，在两种摘要中都随金额展示。
  final String updatedAt;
  final int? positionCount;

  /// 已格式化的本地现金。仅在所选币种已经有账本账户时显示。
  final String? ledgerCash;

  /// 期初以券商现金为主金额，附现金差额；对账以差额为主金额，附券商现金。
  final String? _otherCash;

  /// 从 [context] 取得当前主题与语言。主金额独占一行，长数值随容器自然换行；
  /// 两方现金复用证券概览的响应式指标组，字体增大后由组件决定横排或竖排。
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final foreground = theme.colorScheme.onSurface;
    final caption = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );
    return VeriCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  positionCount != null
                      ? l.investOpeningCash
                      : l.tigerCashDifference,
                  style: caption,
                ),
              ),
              if (positionCount case final count?) ...[
                const SizedBox(width: 12),
                Flexible(
                  child: Align(
                    alignment: AlignmentDirectional.topEnd,
                    child: Text(
                      '${l.investPositions}  $count',
                      style: caption,
                      textAlign: TextAlign.end,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 6),
          Text(
            _amount,
            style: theme.textTheme.displayMedium?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w700,
              height: 1.14,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          if ((ledgerCash, _otherCash) case (final ledger?, final other?)) ...[
            const SizedBox(height: 16),
            InvestmentMetricPair(
              first: SummaryMetric(
                label: positionCount == null
                    ? l.tigerBrokerCash
                    : l.tigerCashDifference,
                value: other,
                color: foreground,
                allowValueWrap: true,
              ),
              second: SummaryMetric(
                label: l.tigerLocalCash,
                value: ledger,
                color: foreground,
                allowValueWrap: true,
              ),
            ),
          ],
          const SizedBox(height: 12),
          Text(
            '${l.tigerOffline} · $updatedAt',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
