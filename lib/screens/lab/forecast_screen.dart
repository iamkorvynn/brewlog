import 'package:material_ui/material_ui.dart';

import '../../domain/logic/inventory_forecast.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// Inventory reorder forecasting from actual consumption: grams/day per
/// bean, days left, reorder-by date, and a suggested order size.
class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final forecasts = InventoryForecast.forecastAll(
      controller.beans,
      controller.brews,
    );
    final threshold = controller.preferences.lowStockThresholdGrams;
    final lowStock = InventoryForecast.lowStockBeans(
      controller.beans,
      threshold,
    );
    final overall = InventoryForecast.overallGramsPerDay(
      controller.beans,
      controller.brews,
    );
    final totalRemaining = controller.activeBeans.fold(
      0.0,
      (sum, b) => sum + b.remainingGrams,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Reorder forecast')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          LabSectionCard(
            title: 'Consumption pace',
            icon: PhosphorIconsRegular.trendUp,
            child: forecasts.isEmpty
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.package,
                    title: 'No active beans',
                    message:
                        'Add beans and log brews; BrewLog learns your '
                        'grams-per-day pace and forecasts reorder dates.',
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: LabMetric(
                              label: 'Overall pace',
                              value: overall,
                              suffix: ' g/day',
                            ),
                          ),
                          Expanded(
                            child: LabMetric(
                              label: 'Grams in stock',
                              value: totalRemaining,
                              decimals: 0,
                              suffix: 'g',
                            ),
                          ),
                          Expanded(
                            child: LabMetric(
                              label: 'Low stock',
                              value: lowStock.length.toDouble(),
                              decimals: 0,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 28),
                      Text(
                        'Low-stock threshold: ${threshold.toStringAsFixed(0)}g',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Slider(
                        value: threshold.clamp(0, 300),
                        min: 0,
                        max: 300,
                        divisions: 30,
                        label: '${threshold.toStringAsFixed(0)}g',
                        onChanged: (value) =>
                            controller.setLowStockThresholdGrams(value),
                      ),
                      Text(
                        'Forecasts blend your last 60 days of doses with a '
                        'recency-weighted pace. Reorder-by allows '
                        '${InventoryForecast.defaultLeadDays} days delivery; '
                        'suggested orders cover '
                        '${InventoryForecast.defaultCoverDays} days.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Per-bean forecast',
            icon: PhosphorIconsRegular.calendarCheck,
            child: forecasts.isEmpty
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.calendarBlank,
                    title: 'Nothing to forecast yet',
                    message:
                        'Active bags will appear here, soonest to '
                        'run out first.',
                  )
                : Column(
                    children: [
                      for (var i = 0; i < forecasts.length; i++)
                        _forecastTile(context, forecasts[i], i),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _forecastTile(BuildContext context, BeanForecast forecast, int index) {
    final bean = forecast.bean;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtitle = forecast.isUnknown
        ? '${bean.remainingGrams.toStringAsFixed(0)}g left · log brews with this bean to forecast'
        : '${bean.remainingGrams.toStringAsFixed(0)}g left · '
              '${forecast.gramsPerDay.toStringAsFixed(1)} g/day · '
              '~${forecast.daysLeft!.toStringAsFixed(0)} days left · '
              'reorder by ${labDateLabel(forecast.reorderBy!)} · '
              'order ~${forecast.suggestedOrderGrams.toStringAsFixed(0)}g';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LabRecordTile(
          index: index,
          icon: forecast.isLowStock
              ? PhosphorIconsRegular.warning
              : PhosphorIconsRegular.coffeeBean,
          title: bean.name,
          subtitle: subtitle,
          trailing: forecast.isLowStock
              ? Chip(
                  label: const Text('Reorder soon'),
                  visualDensity: VisualDensity.compact,
                  backgroundColor: isDark
                      ? BrewColors.darkBerrySoft
                      : BrewColors.berrySoft,
                )
              : null,
        ),
        if (!forecast.isUnknown)
          Padding(
            padding: const EdgeInsets.only(left: 54, right: 8, bottom: 8),
            child: LabBar(
              label: 'Stock runway',
              fraction: (forecast.daysLeft! / 30).clamp(0.0, 1.0),
              valueLabel: '${forecast.daysLeft!.toStringAsFixed(0)}d',
              color: forecast.isLowStock ? BrewColors.berry : BrewColors.sage,
            ),
          ),
      ],
    );
  }
}
