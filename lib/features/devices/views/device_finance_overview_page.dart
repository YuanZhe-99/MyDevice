import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/utils/adaptive_layout.dart';
import '../../ai/services/insight_prompts.dart';
import '../../ai/services/insight_service.dart';
import '../../ai/widgets/ai_insight_card.dart';
import '../models/device.dart';
import '../services/finance_insight_facts.dart';
import '../widgets/device_category_icon.dart';
import '../services/exchange_rate_service.dart';

enum _FinanceRange { year, threeYears, all }

class DeviceFinanceOverviewPage extends StatefulWidget {
  final List<Device> devices;
  final String defaultCurrency;

  /// Purpose: Create a device finance overview page instance.
  /// Inputs: None.
  /// Returns: A new `DeviceFinanceOverviewPage` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  const DeviceFinanceOverviewPage({
    super.key,
    required this.devices,
    required this.defaultCurrency,
  });

  /// Purpose: Create the mutable state object for this widget.
  /// Inputs: None.
  /// Returns: A new `State` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  @override
  State<DeviceFinanceOverviewPage> createState() =>
      _DeviceFinanceOverviewPageState();
}

class _DeviceFinanceOverviewPageState extends State<DeviceFinanceOverviewPage> {
  _FinanceRange _range = _FinanceRange.year;

  /// The last computed trend, reused while range, day and device list match.
  _TrendCache? _trendCache;

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Keep this method cheap because Flutter may call it often.
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    // The double gate: the window must have the shape to split, the body
    // must have room for both blocks, and the chart must have something to
    // draw — an empty chart renders a one-line placeholder that would strand
    // the summary beside a blank half. The page is pushed above the shell,
    // so its body width is the raw window less the 16 dp padding each side.
    final screen = MediaQuery.sizeOf(context);
    final buckets = _assetBuckets(l10n);
    final hasDistribution =
        buckets.isNotEmpty &&
        buckets.fold(0.0, (sum, bucket) => sum + bucket.amount) > 0;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.financialOverview)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final contentWidth = constraints.maxWidth - 32;
          final sideBySide =
              canSplitLayout(screen.width, screen.height) &&
              useFinanceSideBySide(contentWidth) &&
              hasDistribution;
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            children: [
              if (sideBySide)
                // IntrinsicHeight gives the row a height inside the unbounded
                // list so both cards can stretch to the taller one — the
                // chart's — instead of the summary hanging off the top.
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        width: financeSummaryPaneWidth(contentWidth),
                        child: _buildSummaryCard(l10n, theme, fixedColumns: 1),
                      ),
                      const SizedBox(width: listTileGap),
                      Expanded(child: _buildAssetDistribution(l10n, theme)),
                    ],
                  ),
                )
              else ...[
                _buildSummaryCard(l10n, theme),
                const SizedBox(height: 12),
                _buildAssetDistribution(l10n, theme),
              ],
              const SizedBox(height: 12),
              _buildTrendCard(l10n, theme),
              // On-device AI (v1.6.0). Renders nothing unless the platform
              // has a model and the user turned it on; the top margin
              // travels with the card so a hidden card leaves no gap.
              AiInsightCard(
                module: InsightModule.deviceFinance,
                compact: !sideBySide,
                margin: const EdgeInsets.only(top: 12),
                sections: [
                  AiInsightSection(l10n.aiFinanceCosts, const {
                    'costSummary',
                    'costAdvice',
                    'reviewDevice',
                  }),
                  AiInsightSection(l10n.aiFinanceRecurring, const {
                    'recurringSummary',
                  }),
                ],
                buildRequest: (language, now) {
                  InsightFacts? facts({required bool names}) =>
                      buildDeviceFinanceInsightFacts(
                        now: now,
                        devices: widget.devices,
                        defaultCurrency: widget.defaultCurrency,
                        includeNames: names,
                      );
                  final full = facts(names: true);
                  return full == null
                      ? null
                      : AiInsightRequest(
                          facts: full,
                          language: language,
                          now: now,
                          fallbackFacts: facts(names: false),
                        );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  /// Purpose: Build and return summary card for the current context.
  /// Inputs: `l10n`, `theme`; `fixedColumns` — a column count to use instead
  /// of `financeSummaryColumns`, which the side-by-side layout sets to 1 so
  /// the three metrics stack in their narrow pane.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _buildSummaryCard(
    AppLocalizations l10n,
    ThemeData theme, {
    int? fixedColumns,
  }) {
    final cs = theme.colorScheme;
    final devicesWithFinance = widget.devices
        .where((device) => device.hasFinancialData)
        .length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        // The single-column pane is a plain Column rather than the
        // LayoutBuilder below: LayoutBuilder has no intrinsic height, and the
        // side-by-side row measures its children's to stretch both cards.
        child: fixedColumns == 1
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _metric(
                    theme,
                    l10n.financialTotalCost,
                    _moneyText(_totalFinancialCost()),
                  ),
                  const SizedBox(height: 14),
                  _metric(
                    theme,
                    l10n.financialDailyCost,
                    _moneyText(_totalDailyCost()),
                  ),
                  const SizedBox(height: 14),
                  _metric(
                    theme,
                    l10n.financialDevicesWithFinance,
                    '$devicesWithFinance',
                    valueColor: cs.primary,
                  ),
                ],
              )
            : LayoutBuilder(
                builder: (context, constraints) {
                  final columns =
                      fixedColumns ??
                      financeSummaryColumns(constraints.maxWidth);
                  final itemWidth =
                      (constraints.maxWidth - (columns - 1) * 16) / columns;
                  return Wrap(
                    spacing: 16,
                    runSpacing: 14,
                    children: [
                      SizedBox(
                        width: itemWidth,
                        child: _metric(
                          theme,
                          l10n.financialTotalCost,
                          _moneyText(_totalFinancialCost()),
                        ),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child: _metric(
                          theme,
                          l10n.financialDailyCost,
                          _moneyText(_totalDailyCost()),
                        ),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child: _metric(
                          theme,
                          l10n.financialDevicesWithFinance,
                          '$devicesWithFinance',
                          valueColor: cs.primary,
                        ),
                      ),
                    ],
                  );
                },
              ),
      ),
    );
  }

  /// Purpose: Build and return asset distribution for the current context.
  /// Inputs: `l10n`, `theme`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _buildAssetDistribution(AppLocalizations l10n, ThemeData theme) {
    final buckets = _assetBuckets(l10n);
    final total = buckets.fold(0.0, (sum, bucket) => sum + bucket.amount);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.financialAssetDistribution,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            if (buckets.isEmpty || total <= 0)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Text(
                    l10n.financialNoData,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              )
            else ...[
              SizedBox(
                height: 220,
                child: PieChart(
                  PieChartData(
                    centerSpaceRadius: 44,
                    sectionsSpace: 2,
                    sections: [
                      for (final bucket in buckets)
                        PieChartSectionData(
                          color: bucket.color,
                          value: bucket.amount,
                          title:
                              '${(bucket.amount / total * 100).toStringAsFixed(0)}%',
                          radius: 72,
                          titleStyle: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              for (final bucket in buckets) ...[
                _distributionRow(theme, bucket, total),
                const SizedBox(height: 8),
              ],
            ],
          ],
        ),
      ),
    );
  }

  /// Purpose: Build and return trend card for the current context.
  /// Inputs: `l10n`, `theme`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _buildTrendCard(AppLocalizations l10n, ThemeData theme) {
    final today = _dateOnly(DateTime.now());
    var cache = _trendCache;
    if (cache == null ||
        cache.range != _range ||
        cache.today != today ||
        !identical(cache.devices, widget.devices)) {
      final historyStart = _historyStart(today);
      final futureEnd = DateTime(
        today.year,
        today.month,
        today.day + _historyDays(today, historyStart),
      );
      final scale = _TrendScale.fromRange(historyStart, today, futureEnd);
      cache = _TrendCache(
        range: _range,
        today: today,
        devices: widget.devices,
        scale: scale,
        data: _buildTrendData(scale, today),
      );
      _trendCache = cache;
    }
    final scale = cache.scale;
    final trendData = cache.data;
    final hasData =
        trendData.historySpots.any((spot) => spot.y != 0) ||
        trendData.futureSpots.any((spot) => spot.y != 0);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.financialDailyCostLogTrend,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: SegmentedButton<_FinanceRange>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: _FinanceRange.year,
                    label: Text(l10n.financialRange1Year),
                  ),
                  ButtonSegment(
                    value: _FinanceRange.threeYears,
                    label: Text(l10n.financialRange3Years),
                  ),
                  ButtonSegment(
                    value: _FinanceRange.all,
                    label: Text(l10n.financialRangeAll),
                  ),
                ],
                selected: {_range},
                onSelectionChanged: (selection) {
                  setState(() => _range = selection.first);
                },
              ),
            ),
            const SizedBox(height: 12),
            if (!hasData)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: Center(
                  child: Text(
                    l10n.financialNoData,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              )
            else
              _buildLineChartPanel(
                context: context,
                l10n: l10n,
                scale: scale,
                series: [
                  _ChartSeries(
                    label: l10n.financialHistory,
                    color: theme.colorScheme.primary,
                    spots: trendData.historySpots,
                  ),
                  _ChartSeries(
                    label: l10n.financialFutureTrend,
                    color: theme.colorScheme.primary,
                    spots: trendData.futureSpots,
                    dashed: true,
                  ),
                ],
                minY: trendData.minY,
                maxY: trendData.maxY,
              ),
          ],
        ),
      ),
    );
  }

  /// Purpose: Build and return line chart panel for the current context.
  /// Inputs: None.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _buildLineChartPanel({
    required BuildContext context,
    required AppLocalizations l10n,
    required _TrendScale scale,
    required List<_ChartSeries> series,
    required double minY,
    required double maxY,
  }) {
    final bounds = _chartBounds(minY, maxY);
    final transformedMinY = _logTransform(bounds.minY);
    final transformedMaxY = _logTransform(bounds.maxY);
    final yRange = transformedMaxY - transformedMinY;
    final horizontalInterval = yRange > 0 ? yRange / 4 : 1.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 20,
          runSpacing: 8,
          children: series.map((s) => _legendDot(s)).toList(),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 260,
          child: LineChart(
            LineChartData(
              minX: 0,
              maxX: (scale.pointCount - 1).toDouble(),
              minY: transformedMinY,
              maxY: transformedMaxY,
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: horizontalInterval,
              ),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: scale.labelInterval,
                    getTitlesWidget: (value, _) {
                      final idx = value.round();
                      if ((value - idx).abs() > 0.01 ||
                          idx < 0 ||
                          idx >= scale.pointCount) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          scale.xLabel(idx),
                          style: const TextStyle(fontSize: 10),
                        ),
                      );
                    },
                  ),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 48,
                    interval: horizontalInterval,
                    getTitlesWidget: (value, _) {
                      if (value == transformedMinY ||
                          value == transformedMaxY) {
                        return const SizedBox.shrink();
                      }
                      return Text(
                        _formatAxisValue(_logInverse(value)),
                        style: const TextStyle(fontSize: 10),
                      );
                    },
                  ),
                ),
              ),
              borderData: FlBorderData(show: false),
              lineBarsData: series
                  .where((series) => series.spots.isNotEmpty)
                  .map(
                    (series) => LineChartBarData(
                      spots: [
                        for (final spot in series.spots)
                          FlSpot(spot.x, _logTransform(spot.y)),
                      ],
                      isCurved: series.spots.length > 2,
                      curveSmoothness: 0.16,
                      preventCurveOverShooting: true,
                      color: series.color,
                      barWidth: 2.5,
                      dashArray: series.dashed ? [7, 5] : null,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: !series.dashed,
                        color: series.color.withAlpha(20),
                      ),
                    ),
                  )
                  .toList(),
              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipItems: (spots) => spots.map((spot) {
                    var idx = spot.x.round();
                    if (idx < 0) idx = 0;
                    if (idx >= scale.pointCount) idx = scale.pointCount - 1;
                    final s = series[spot.barIndex];
                    return LineTooltipItem(
                      '${scale.tooltipLabel(idx)}\n'
                      '${s.label}: ${_moneyText(_logInverse(spot.y))}',
                      TextStyle(
                        color: s.color,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Purpose: Provide the internal metric helper for this file.
  /// Inputs: `theme`, `label`, `value`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _metric(
    ThemeData theme,
    String label,
    String value, {
    Color? valueColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.labelMedium),
        const SizedBox(height: 4),
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            color: valueColor,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  /// Purpose: Provide the internal distribution row helper for this file.
  /// Inputs: `theme`, `bucket`, `total`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _distributionRow(ThemeData theme, _AssetBucket bucket, double total) {
    final share = total <= 0 ? 0.0 : bucket.amount / total;
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: bucket.color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      bucket.label,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(_moneyText(bucket.amount)),
                ],
              ),
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: share,
                minHeight: 4,
                color: bucket.color,
                backgroundColor: bucket.color.withAlpha(28),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${bucket.count}',
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  /// Purpose: Provide the internal legend dot helper for this file.
  /// Inputs: `series`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _legendDot(_ChartSeries series) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 18,
          height: 2,
          decoration: BoxDecoration(
            color: series.dashed ? Colors.transparent : series.color,
            borderRadius: BorderRadius.circular(1),
          ),
          child: series.dashed
              ? LayoutBuilder(
                  builder: (context, constraints) => Row(
                    children: [
                      Container(width: 7, color: series.color),
                      const SizedBox(width: 4),
                      Container(width: 7, color: series.color),
                    ],
                  ),
                )
              : null,
        ),
        const SizedBox(width: 6),
        Text(series.label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  /// Purpose: Build and return trend data for the current context.
  /// Inputs: `scale`, `today`.
  /// Returns: `_TrendData`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  _TrendData _buildTrendData(_TrendScale scale, DateTime today) {
    final historySpots = <FlSpot>[];
    final futureSpots = <FlSpot>[];
    final values = <double>[];

    for (var i = 0; i < scale.pointCount; i++) {
      final date = scale.dates[i];
      final value = _totalDailyCostAt(date);
      values.add(value);
      final spot = FlSpot(i.toDouble(), value);
      if (!date.isAfter(today)) historySpots.add(spot);
      if (!date.isBefore(today)) futureSpots.add(spot);
    }

    final minY = values.fold(0.0, (min, value) => math.min(min, value));
    final maxY = values.fold(0.0, (max, value) => math.max(max, value));

    return _TrendData(
      historySpots: historySpots,
      futureSpots: futureSpots,
      minY: minY,
      maxY: maxY,
    );
  }

  /// Purpose: Provide the internal asset buckets helper for this file.
  /// Inputs: `l10n`.
  /// Returns: `List<_AssetBucket>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  List<_AssetBucket> _assetBuckets(AppLocalizations l10n) {
    final totals = <DeviceCategory, double>{};
    final counts = <DeviceCategory, int>{};
    for (final device in widget.devices) {
      if (!device.hasFinancialData) continue;
      final amount = math.max(0.0, device.totalCost());
      if (amount <= 0) continue;
      totals.update(
        device.category,
        (value) => value + amount,
        ifAbsent: () => amount,
      );
      counts.update(device.category, (value) => value + 1, ifAbsent: () => 1);
    }

    final buckets = <_AssetBucket>[];
    for (final entry in totals.entries) {
      buckets.add(
        _AssetBucket(
          label: deviceCategoryLabel(l10n, entry.key),
          amount: entry.value,
          count: counts[entry.key] ?? 0,
          color: _chartColors[buckets.length % _chartColors.length],
        ),
      );
    }
    buckets.sort((a, b) => b.amount.compareTo(a.amount));
    return buckets;
  }

  /// Purpose: Provide the internal history start helper for this file.
  /// Inputs: `today`.
  /// Returns: `DateTime`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  DateTime _historyStart(DateTime today) {
    return switch (_range) {
      _FinanceRange.year => DateTime(today.year - 1, today.month, today.day),
      _FinanceRange.threeYears => DateTime(
        today.year - 3,
        today.month,
        today.day,
      ),
      _FinanceRange.all =>
        _earliestPurchaseDate() ??
            DateTime(today.year - 1, today.month, today.day),
    };
  }

  /// Purpose: Count how many calendar days the future projection spans.
  /// Inputs: `today`, `historyStart`.
  /// Returns: `int` - the history length in calendar days, at least 30.
  /// Side effects: None.
  /// Notes: Internal helper. Counts calendar days, not 24-hour blocks, so a
  /// daylight-saving change inside the range cannot shift the count; the
  /// caller adds it with `DateTime(y, m, d + n)`.
  int _historyDays(DateTime today, DateTime historyStart) {
    return math.max(calendarDaysBetween(historyStart, today).abs(), 30);
  }

  /// Purpose: Provide the internal earliest purchase date helper for this file.
  /// Inputs: None.
  /// Returns: `DateTime?`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  DateTime? _earliestPurchaseDate() {
    DateTime? earliest;
    for (final device in widget.devices) {
      final date = device.purchaseDate;
      if (date == null) continue;
      final normalized = _dateOnly(date);
      if (earliest == null || normalized.isBefore(earliest)) {
        earliest = normalized;
      }
    }
    return earliest;
  }

  /// Purpose: Provide the internal total daily cost at helper for this file.
  /// Inputs: `date`.
  /// Returns: `double`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  double _totalDailyCostAt(DateTime date) {
    return widget.devices.fold(
      0.0,
      (sum, device) => sum + (_averageDailyCostAt(device, date) ?? 0),
    );
  }

  /// Purpose: Provide the internal average daily cost at helper for this file.
  /// Inputs: `device`, `date`.
  /// Returns: `double?`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  double? _averageDailyCostAt(Device device, DateTime date) {
    if (!device.hasFinancialData || device.purchaseDate == null) return null;

    final purchaseDate = _dateOnly(device.purchaseDate!);
    if (date.isBefore(purchaseDate)) return null;

    var serviceEnd = date;
    if (!device.isInService && device.retiredDate != null) {
      final retiredDate = _dateOnly(device.retiredDate!);
      if (retiredDate.isBefore(serviceEnd)) serviceEnd = retiredDate;
    }
    if (serviceEnd.isBefore(purchaseDate)) return null;

    final days = math.max(1, calendarDaysBetween(purchaseDate, serviceEnd) + 1);
    final purchase = device.purchasePrice?.convertedAmount ?? 0;
    final recurring = device.recurringCosts.fold(
      0.0,
      (sum, cost) => sum + cost.dailyConvertedAmount * days,
    );
    final sold =
        device.isSold &&
            (device.retiredDate == null ||
                !_dateOnly(device.retiredDate!).isAfter(date))
        ? device.soldPrice?.convertedAmount ?? 0
        : 0.0;

    return (purchase + recurring - sold) / days;
  }

  /// Purpose: Provide the internal total financial cost helper for this file.
  /// Inputs: None.
  /// Returns: `double`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  double _totalFinancialCost() =>
      widget.devices.fold(0, (sum, device) => sum + device.totalCost());

  /// Purpose: Provide the internal total daily cost helper for this file.
  /// Inputs: None.
  /// Returns: `double`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  double _totalDailyCost() => widget.devices.fold(
    0,
    (sum, device) => sum + (device.averageDailyCost() ?? 0),
  );

  ({double minY, double maxY}) _chartBounds(double minY, double maxY) {
    if (minY == maxY) {
      final padding = minY.abs() * 0.1;
      final safePadding = padding == 0 ? 1.0 : padding;
      return (minY: math.min(0, minY - safePadding), maxY: maxY + safePadding);
    }

    final padding = (maxY - minY).abs() * 0.1;
    return (minY: math.min(0, minY - padding), maxY: maxY + padding);
  }

  /// Purpose: Provide the internal log transform helper for this file.
  /// Inputs: `value`.
  /// Returns: `double`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  double _logTransform(double value) {
    if (value == 0) return 0;
    final sign = value < 0 ? -1 : 1;
    return sign * math.log(value.abs() + 1) / math.ln10;
  }

  /// Purpose: Provide the internal log inverse helper for this file.
  /// Inputs: `value`.
  /// Returns: `double`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  double _logInverse(double value) {
    if (value == 0) return 0;
    final sign = value < 0 ? -1 : 1;
    return (sign * (math.pow(10, value.abs()) - 1)).toDouble();
  }

  /// Purpose: Provide the internal date only helper for this file.
  /// Inputs: `date`.
  /// Returns: `DateTime`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// Purpose: Provide the internal money text helper for this file.
  /// Inputs: `amount`.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  String _moneyText(double amount) {
    final symbol = DeviceExchangeRateService.currencySymbol(
      widget.defaultCurrency,
    );
    return '$symbol${amount.toStringAsFixed(2)}';
  }

  /// Purpose: Provide the internal format axis value helper for this file.
  /// Inputs: `value`.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  String _formatAxisValue(double value) {
    final abs = value.abs();
    final sign = value < 0 ? '-' : '';
    if (abs >= 1000000) {
      return '$sign${(abs / 1000000).toStringAsFixed(1)}m';
    }
    if (abs >= 1000) {
      return '$sign${(abs / 1000).toStringAsFixed(1)}k';
    }
    return value.toStringAsFixed(0);
  }

  static const _chartColors = [
    Colors.blue,
    Colors.orange,
    Colors.green,
    Colors.red,
    Colors.purple,
    Colors.teal,
    Colors.amber,
    Colors.pink,
    Colors.cyan,
    Colors.indigo,
    Colors.lime,
    Colors.brown,
  ];
}

class _TrendScale {
  final List<DateTime> dates;
  final double labelInterval;
  final DateFormat _dateLabel;
  final DateFormat _tooltipLabel;

  /// Purpose: Create a trend scale instance.
  /// Inputs: None.
  /// Returns: A new `_TrendScale` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  _TrendScale({
    required this.dates,
    required this.labelInterval,
    required DateFormat dateLabel,
    required DateFormat tooltipLabel,
  }) : _dateLabel = dateLabel,
       _tooltipLabel = tooltipLabel;

  /// Purpose: Create a from range instance.
  /// Inputs: `historyStart`, `today`, `futureEnd`.
  /// Returns: A new `_TrendScale.fromRange` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  factory _TrendScale.fromRange(
    DateTime historyStart,
    DateTime today,
    DateTime futureEnd,
  ) {
    final deduped = trendScaleDates(historyStart, today, futureEnd);

    final interval = (deduped.length / 6).ceil();
    return _TrendScale(
      dates: deduped,
      labelInterval: (interval < 1 ? 1 : interval).toDouble(),
      dateLabel: DateFormat('M/d'),
      tooltipLabel: DateFormat('yyyy-MM-dd'),
    );
  }

  /// Purpose: Return the current point count value.
  /// Inputs: None.
  /// Returns: `int`.
  /// Side effects: None.
  /// Notes: None.
  int get pointCount => dates.length;

  /// Purpose: Return the display label for x label.
  /// Inputs: None.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  String xLabel(int index) => _dateLabel.format(dates[index]);

  /// Purpose: Return the display label for tooltip label.
  /// Inputs: None.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  String tooltipLabel(int index) => _tooltipLabel.format(dates[index]);
}

class _TrendData {
  final List<FlSpot> historySpots;
  final List<FlSpot> futureSpots;
  final double minY;
  final double maxY;

  /// Purpose: Create a trend data instance.
  /// Inputs: None.
  /// Returns: A new `_TrendData` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  const _TrendData({
    required this.historySpots,
    required this.futureSpots,
    required this.minY,
    required this.maxY,
  });
}

class _ChartSeries {
  final String label;
  final Color color;
  final List<FlSpot> spots;
  final bool dashed;

  /// Purpose: Create a chart series instance.
  /// Inputs: `dashed`.
  /// Returns: A new `_ChartSeries` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  const _ChartSeries({
    required this.label,
    required this.color,
    required this.spots,
    this.dashed = false,
  });
}

class _AssetBucket {
  final String label;
  final double amount;
  final int count;
  final Color color;

  /// Purpose: Create an asset bucket instance.
  /// Inputs: None.
  /// Returns: A new `_AssetBucket` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  const _AssetBucket({
    required this.label,
    required this.amount,
    required this.count,
    required this.color,
  });
}

/// Purpose: Count the calendar days from [from] to [to].
/// Inputs: `from`, `to` - dates whose time of day is ignored.
/// Returns: `int` - positive when [to] is later; DST-proof.
/// Side effects: None.
/// Notes: Both dates are re-based to UTC midnight first, so a 23- or 25-hour
/// local day still counts as exactly one day (`Duration.inDays` on local
/// times would floor it to zero or overcount).
@visibleForTesting
int calendarDaysBetween(DateTime from, DateTime to) => DateTime.utc(
  to.year,
  to.month,
  to.day,
).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

/// Purpose: Produce the x-axis dates of the finance trend chart.
/// Inputs: `historyStart`, `today`, `futureEnd` - date-only local dates.
/// Returns: `List<DateTime>` - sorted, de-duplicated; always includes
/// [today] and [futureEnd].
/// Side effects: None.
/// Notes: Steps by calendar days (`DateTime(y, m, d + n)`) with 1, 7 or 30
/// days depending on the range length, so every point is local midnight even
/// across daylight-saving changes (adding `Duration(days: n)` drifted to
/// 23:00 / 01:00 after a DST switch and produced duplicate-looking points).
@visibleForTesting
List<DateTime> trendScaleDates(
  DateTime historyStart,
  DateTime today,
  DateTime futureEnd,
) {
  final totalDays = math.max(1, calendarDaysBetween(historyStart, futureEnd));
  final stepDays = totalDays <= 240
      ? 1
      : totalDays <= 1800
      ? 7
      : 30;
  final dates = <DateTime>[];
  for (
    var date = historyStart;
    !date.isAfter(futureEnd);
    date = DateTime(date.year, date.month, date.day + stepDays)
  ) {
    dates.add(date);
  }
  dates.add(today);
  dates.add(futureEnd);
  dates.sort();

  final deduped = <DateTime>[];
  for (final date in dates) {
    if (deduped.isEmpty || deduped.last != date) deduped.add(date);
  }
  return deduped;
}

/// A computed finance trend together with the inputs it was computed for.
class _TrendCache {
  final _FinanceRange range;
  final DateTime today;
  final List<Device> devices;
  final _TrendScale scale;
  final _TrendData data;

  /// Purpose: Bundle a trend result with its cache key.
  /// Inputs: `range`, `today`, `devices`, `scale`, `data`.
  /// Returns: A new `_TrendCache`.
  /// Side effects: None.
  /// Notes: Internal to this file.
  const _TrendCache({
    required this.range,
    required this.today,
    required this.devices,
    required this.scale,
    required this.data,
  });
}
