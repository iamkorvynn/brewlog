import 'package:material_ui/material_ui.dart';

import '../domain/logic/query_engine.dart';
import '../domain/models/freshness_status.dart';
import '../domain/models/roast_level.dart';
import '../state/brewlog_controller.dart';
import '../theme/brew_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/brew_components.dart';
import '../widgets/brew_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import 'add_edit_bean_screen.dart';
import 'bean_detail_screen.dart';
import 'lab/forecast_screen.dart';

/// Coffee beans inventory screen with search, roast/freshness filters,
/// finished/archived toggle, and sort sheet.
class BeansScreen extends StatefulWidget {
  const BeansScreen({super.key});

  @override
  State<BeansScreen> createState() => _BeansScreenState();
}

class _BeansScreenState extends State<BeansScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  BeanQuery _query = const BeanQuery();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _openSortSheet() {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
              child: Text(
                'Sort beans',
                style: Theme.of(ctx).textTheme.headlineSmall,
              ),
            ),
            ...BeanSortOrder.values.map(
              (order) => ListTile(
                leading: PhosphorIcon(
                  order == _query.sort
                      ? PhosphorIconsFill.checkCircle
                      : PhosphorIconsRegular.sortAscending,
                ),
                title: Text(order.label),
                selected: order == _query.sort,
                onTap: () {
                  setState(() => _query = _query.copyWith(sort: order));
                  Navigator.of(ctx).pop();
                },
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  void _clearFilters() {
    _searchCtrl.clear();
    setState(() => _query = BeanQuery(sort: _query.sort));
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final prefs = controller.preferences;
    final filtered = QueryEngine.filterAndSortBeans(controller.beans, _query);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Beans'),
        actions: [
          IconButton(
            tooltip: 'Reorder forecast',
            onPressed: () => Navigator.of(
              context,
            ).push(BrewPageRoute<void>(builder: (_) => const ForecastScreen())),
            icon: const PhosphorIcon(PhosphorIconsRegular.trendUp),
          ),
          IconButton(
            tooltip: 'Sort beans',
            onPressed: _openSortSheet,
            icon: const PhosphorIcon(PhosphorIconsRegular.sortAscending),
          ),
          IconButton(
            tooltip: 'Add beans',
            onPressed: () => Navigator.of(context).push(
              BrewPageRoute<void>(
                builder: (_) => const AddEditBeanScreen(),
                slideFromBottom: true,
              ),
            ),
            icon: const PhosphorIcon(PhosphorIconsBold.plus),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: controller.beans.isEmpty
          ? EmptyStateView(
              illustration: BrewIllustrationKind.beans,
              title: 'No beans in inventory',
              message: 'Track roast dates, origins, and remaining grams across every bag you brew.',
              actionLabel: 'Add your first beans',
              onAction: () => Navigator.of(context).push(
                BrewPageRoute<void>(
                  builder: (_) => const AddEditBeanScreen(),
                  slideFromBottom: true,
                ),
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    BrewTheme.screenPadding,
                    4,
                    BrewTheme.screenPadding,
                    8,
                  ),
                  child: TextField(
                    controller: _searchCtrl,
                    decoration: InputDecoration(
                      hintText: 'Search beans, roaster, or origin…',
                      prefixIcon: const Padding(
                        padding: EdgeInsets.only(left: 14, right: 8),
                        child: PhosphorIcon(
                          PhosphorIconsRegular.magnifyingGlass,
                          size: 20,
                        ),
                      ),
                      prefixIconConstraints: const BoxConstraints(
                        minWidth: 40,
                        minHeight: 20,
                      ),
                      suffixIcon: _query.text.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchCtrl.clear();
                                setState(
                                  () => _query = _query.copyWith(text: ''),
                                );
                              },
                              icon: const PhosphorIcon(
                                PhosphorIconsRegular.x,
                                size: 18,
                              ),
                            )
                          : null,
                    ),
                    onChanged: (v) =>
                        setState(() => _query = _query.copyWith(text: v)),
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: BrewTheme.screenPadding,
                    vertical: 4,
                  ),
                  child: Row(
                    children: [
                      FilterChip(
                        label: const Text('Finished / Archived'),
                        selected: _query.includeFinishedOrArchived,
                        onSelected: (on) => setState(
                          () => _query = _query.copyWith(
                            includeFinishedOrArchived: on,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ...FreshnessStatus.values
                          .where((s) => s != FreshnessStatus.unknown)
                          .map((status) {
                            final selected = _query.freshness == status;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                label: Text(status.label),
                                selected: selected,
                                onSelected: (on) => setState(
                                  () => _query = _query.copyWith(
                                    freshness: on ? status : null,
                                  ),
                                ),
                              ),
                            );
                          }),
                      ...RoastLevel.values
                          .where((r) => r != RoastLevel.other)
                          .map((level) {
                            final selected = _query.roastLevel == level;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                label: Text(level.shortLabel),
                                selected: selected,
                                onSelected: (on) => setState(
                                  () => _query = _query.copyWith(
                                    roastLevel: on ? level : null,
                                  ),
                                ),
                              ),
                            );
                          }),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: filtered.isEmpty
                      ? EmptyStateView(
                          illustration: BrewIllustrationKind.beans,
                          title: 'No matching beans',
                          message:
                              'No bags match your current search or filters.',
                          actionLabel: 'Clear filters',
                          actionIcon: PhosphorIconsRegular.x,
                          onAction: _clearFilters,
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(
                            BrewTheme.screenPadding,
                            6,
                            BrewTheme.screenPadding,
                            104,
                          ),
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            final bean = filtered[index];
                            return FadeSlideEntrance(
                              delay: Duration(
                                milliseconds: (index * 45).clamp(0, 270),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: BeanCard(
                                  bean: bean,
                                  weightUnit: prefs.weightUnit,
                                  brewCount: controller.brewCountForBean(
                                    bean.id,
                                  ),
                                  onTap: () => Navigator.of(context).push(
                                    BrewPageRoute<void>(
                                      builder: (_) =>
                                          BeanDetailScreen(beanId: bean.id),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
