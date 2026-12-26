import 'package:material_ui/material_ui.dart';

import '../domain/logic/query_engine.dart';
import '../state/brewlog_controller.dart';
import '../theme/brew_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/brew_components.dart';
import '../widgets/brew_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import 'add_edit_brew_screen.dart';
import 'brew_detail_screen.dart';
import 'lab/tasting_screen.dart';

/// Brews log screen with search, method/bean/rating/favourite filters, sort
/// sheet, repeat-brew action, and honest empty states.
class BrewsScreen extends StatefulWidget {
  const BrewsScreen({super.key});

  @override
  State<BrewsScreen> createState() => _BrewsScreenState();
}

class _BrewsScreenState extends State<BrewsScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  BrewQuery _query = const BrewQuery();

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
                'Sort brews',
                style: Theme.of(ctx).textTheme.headlineSmall,
              ),
            ),
            ...BrewSortOrder.values.map(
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

  void _openBeanFilterSheet() {
    final controller = BrewLogScope.of(context);
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
              child: Text(
                'Filter by bean',
                style: Theme.of(ctx).textTheme.headlineSmall,
              ),
            ),
            ListTile(
              leading: PhosphorIcon(
                _query.beanId == null
                    ? PhosphorIconsFill.checkCircle
                    : PhosphorIconsRegular.coffeeBean,
              ),
              title: const Text('All beans'),
              onTap: () {
                setState(() => _query = _query.copyWith(beanId: null));
                Navigator.of(ctx).pop();
              },
            ),
            ...controller.beans.map(
              (bean) => ListTile(
                leading: PhosphorIcon(
                  _query.beanId == bean.id
                      ? PhosphorIconsFill.checkCircle
                      : PhosphorIconsRegular.coffeeBean,
                ),
                title: Text(bean.name),
                subtitle: bean.roaster == null ? null : Text(bean.roaster!),
                onTap: () {
                  setState(() => _query = _query.copyWith(beanId: bean.id));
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
    setState(() => _query = BrewQuery(sort: _query.sort));
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final prefs = controller.preferences;
    final beansById = controller.beansById;
    final methodsById = controller.methodsById;
    final filtered = QueryEngine.filterAndSortBrews(
      controller.brews,
      _query,
      beansById: beansById,
      methodsById: methodsById,
    );

    final selectedBeanName = _query.beanId == null
        ? null
        : beansById[_query.beanId]?.name;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Brews'),
        actions: [
          IconButton(
            tooltip: 'Tasting wheel',
            onPressed: () => Navigator.of(
              context,
            ).push(BrewPageRoute<void>(builder: (_) => const TastingScreen())),
            icon: const PhosphorIcon(PhosphorIconsRegular.sparkle),
          ),
          IconButton(
            tooltip: 'Sort brews',
            onPressed: _openSortSheet,
            icon: const PhosphorIcon(PhosphorIconsRegular.sortAscending),
          ),
          IconButton(
            tooltip: 'Log brew',
            onPressed: () => Navigator.of(context).push(
              BrewPageRoute<void>(
                builder: (_) => const AddEditBrewScreen(),
                slideFromBottom: true,
              ),
            ),
            icon: const PhosphorIcon(PhosphorIconsBold.plus),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: controller.brews.isEmpty
          ? EmptyStateView(
              illustration: BrewIllustrationKind.pourOver,
              title: 'No brews logged yet',
              message: 'Record dose, yield, grind, temperature, and tasting notes to dial in every cup.',
              actionLabel: 'Log your first brew',
              onAction: () => Navigator.of(context).push(
                BrewPageRoute<void>(
                  builder: (_) => const AddEditBrewScreen(),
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
                      hintText: 'Search notes, tags, bean, or grind…',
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
                        label: const Text('Favourites'),
                        selected: _query.favouritesOnly,
                        onSelected: (on) => setState(
                          () => _query = _query.copyWith(favouritesOnly: on),
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (controller.beans.isNotEmpty) ...[
                        ActionChip(
                          label: Text(
                            selectedBeanName == null
                                ? 'Bean'
                                : 'Bean: $selectedBeanName',
                          ),
                          onPressed: _openBeanFilterSheet,
                        ),
                        const SizedBox(width: 8),
                      ],
                      ...[3.0, 4.0, 4.5].map((minR) {
                        final selected = _query.minRating == minR;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(
                              '${minR.toStringAsFixed(minR % 1 == 0 ? 0 : 1)}+ ★',
                            ),
                            selected: selected,
                            onSelected: (on) => setState(
                              () => _query = _query.copyWith(
                                minRating: on ? minR : null,
                              ),
                            ),
                          ),
                        );
                      }),
                      ...controller.methods.map((method) {
                        final selected = _query.methodId == method.id;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(method.name),
                            selected: selected,
                            onSelected: (on) => setState(
                              () => _query = _query.copyWith(
                                methodId: on ? method.id : null,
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
                          illustration: BrewIllustrationKind.pourOver,
                          title: 'No matching brews',
                          message: 'Try loosening your search terms or clearing active filters.',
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
                            final brew = filtered[index];
                            return FadeSlideEntrance(
                              delay: Duration(
                                milliseconds: (index * 45).clamp(0, 270),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: BrewCard(
                                  brew: brew,
                                  beanName: beansById[brew.beanId]?.name,
                                  methodName: methodsById[brew.methodId]?.name,
                                  weightUnit: prefs.weightUnit,
                                  tempUnit: prefs.tempUnit,
                                  onTap: () => Navigator.of(context).push(
                                    BrewPageRoute<void>(
                                      builder: (_) =>
                                          BrewDetailScreen(brewId: brew.id),
                                    ),
                                  ),
                                  onRepeat: () => Navigator.of(context).push(
                                    BrewPageRoute<void>(
                                      builder: (_) =>
                                          AddEditBrewScreen(repeatFrom: brew),
                                      slideFromBottom: true,
                                    ),
                                  ),
                                  onToggleFavourite: () =>
                                      controller.toggleBrewFavourite(
                                        brew.id,
                                        !brew.isFavourite,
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
