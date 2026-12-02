import 'package:flutter/material.dart';

import '../app/common_widgets.dart';
import '../app/investments/investment_widgets.dart';
import '../l10n/app_localizations.dart';

/// 展示老虎证券所选币种的期初现金或现金对账结果。金额均由调用方按币种格式化。
class TigerReviewSummary extends StatelessWidget {
  /// [cash] 是将要计入该币种期初的现金，[positionCount] 是同一币种的持仓条目数。
  const TigerReviewSummary.opening({
    super.key,
    required String cash,
    required int this.positionCount,
    required this.updatedAt,
  }) : _amount = cash,
       _comparison = null;

  /// [difference] 是券商现金减账本现金的结果。[brokerCashLabel] 为本地化券商现金标签，
  /// [brokerCash] 和 [ledgerCash] 是同币种的两方金额，缺失值由上层传入相应提示。
  const TigerReviewSummary.reconciliation({
    super.key,
    required String difference,
    required String brokerCashLabel,
    required String brokerCash,
    required String ledgerCash,
    required this.updatedAt,
  }) : _amount = difference,
       positionCount = null,
       _comparison = (
         label: brokerCashLabel,
         broker: brokerCash,
         ledger: ledgerCash,
       );

  final String _amount;

  /// 已按设备语言和时区格式化的抓取时间，在两种摘要中都随金额展示。
  final String updatedAt;
  final int? positionCount;
  final ({String label, String broker, String ledger})? _comparison;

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
                  _comparison == null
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
          if (_comparison case final amounts?) ...[
            const SizedBox(height: 16),
            InvestmentMetricPair(
              first: SummaryMetric(
                label: amounts.label,
                value: amounts.broker,
                color: foreground,
                allowValueWrap: true,
              ),
              second: SummaryMetric(
                label: l.tigerLocalCash,
                value: amounts.ledger,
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
