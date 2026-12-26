import 'package:material_ui/material_ui.dart';

import '../../domain/logic/cost_analytics.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// Cost-per-cup analytics: what each cup actually costs from bean prices
/// and doses, split by bean, method, and month, plus stock value and a
/// spend projection.
class CostScreen extends StatelessWidget {
  const CostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final beansById = controller.beansById;
    final summary = CostAnalytics.summary(controller.brews, beansById);
    final byBean = CostAnalytics.byBean(controller.brews, beansById);
    final byMethod = CostAnalytics.byMethod(
      controller.brews,
      beansById,
      controller.methodsById,
    );
    final byMonth = CostAnalytics.byMonth(controller.brews, beansById);
    final extremes = CostAnalytics.priceExtremes(controller.beans);
    final hasPriced = summary.priced > 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Cost per cup')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          LabSectionCard(
            title: 'Overview',
            icon: PhosphorIconsRegular.currencyDollar,
            child: !hasPriced
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.currencyDollar,
                    title: 'No priced cups yet',
                    message:
                        'Add a price to a bean bag and log brews with it. '
                        'Cost per cup is dose × price-per-gram.',
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: LabMetric(
                              label: 'Cost per cup',
                              value: summary.costPerCup,
                              decimals: 2,
                              suffix: '',
                            ),
                          ),
                          Expanded(
                            child: LabMetric(
                              label: 'Total brew cost',
                              value: summary.totalCost,
                              decimals: 0,
                            ),
                          ),
                          Expanded(
                            child: LabMetric(
                              label: 'Priced cups',
                              value: summary.priced.toDouble(),
                              decimals: 0,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 28),
                      Text(
                        'Stock value ${CostAnalytics.formatMoney(CostAnalytics.stockValue(controller.beans))} · '
                        'projected next 30 days ${CostAnalytics.formatMoney(CostAnalytics.projectedSpend(controller.brews, beansById))}'
                        '${summary.unpriced > 0 ? ' · ${summary.unpriced} unpriced brews excluded' : ''}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      if (extremes != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Cheapest beans: ${extremes.cheapest.name} '
                          '(${CostAnalytics.formatMoney(extremes.cheapest.pricePerGram! * 100)}/100g) · '
                          'priciest: ${extremes.priciest.name} '
                          '(${CostAnalytics.formatMoney(extremes.priciest.pricePerGram! * 100)}/100g)',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ],
                  ),
          ),
          if (hasPriced) ...[
            const SizedBox(height: 16),
            LabSectionCard(
              title: 'By bean',
              icon: PhosphorIconsRegular.coffeeBean,
              child: Column(
                children: [
                  for (final slice in byBean)
                    LabBar(
                      label: slice.label,
                      fraction: byBean.first.costPerCup == 0
                          ? 0
                          : slice.costPerCup / byBean.first.costPerCup,
                      valueLabel:
                          '${CostAnalytics.formatMoney(slice.costPerCup)}/cup · ${slice.brewCount} cups',
                    ),
                ],
              ),
            ),
            if (byMethod.isNotEmpty) ...[
              const SizedBox(height: 16),
              LabSectionCard(
                title: 'By method',
                icon: PhosphorIconsRegular.coffee,
                child: Column(
                  children: [
                    for (final slice in byMethod)
                      LabBar(
                        label: slice.label,
                        fraction: byMethod.first.costPerCup == 0
                            ? 0
                            : slice.costPerCup / byMethod.first.costPerCup,
                        valueLabel:
                            '${CostAnalytics.formatMoney(slice.costPerCup)}/cup',
                        color: BrewColors.sage,
                      ),
                  ],
                ),
              ),
            ],
            if (byMonth.isNotEmpty) ...[
              const SizedBox(height: 16),
              LabSectionCard(
                title: 'Monthly spend',
                icon: PhosphorIconsRegular.calendarBlank,
                child: Column(
                  children: [
                    for (final slice in byMonth.reversed)
                      LabBar(
                        label: slice.label,
                        fraction:
                            slice.totalCost /
                            byMonth
                                .map((s) => s.totalCost)
                                .reduce((a, b) => a > b ? a : b),
                        valueLabel:
                            '${CostAnalytics.formatMoney(slice.totalCost)} · ${slice.brewCount} cups',
                        color: BrewColors.berry,
                      ),
                  ],
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
