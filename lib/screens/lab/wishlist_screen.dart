import 'package:material_ui/material_ui.dart';

import '../../domain/logic/cost_analytics.dart';
import '../../domain/logic/wishlist_organizer.dart';
import '../../domain/models/lab_records.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// Café & beans wishlist plus a roaster directory: what to try next,
/// prioritized, with estimated spend and visited/rated roasters.
class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  final _name = TextEditingController();
  final _roaster = TextEditingController();
  final _location = TextEditingController();
  final _price = TextEditingController();
  final _notes = TextEditingController();
  final _roasterName = TextEditingController();
  final _roasterLocation = TextEditingController();
  final _roasterSearch = TextEditingController();
  String _kind = 'beans';
  int _priority = 3;
  String? _kindFilter;
  double _roasterRating = 4;
  bool _rateRoaster = false;
  String? _error;

  @override
  void dispose() {
    for (final c in [
      _name,
      _roaster,
      _location,
      _price,
      _notes,
      _roasterName,
      _roasterLocation,
      _roasterSearch,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  PhosphorIconData _kindIcon(String kind) => switch (kind) {
    'cafe' => PhosphorIconsRegular.storefront,
    'gear' => PhosphorIconsRegular.toolbox,
    'roaster' => PhosphorIconsRegular.fire,
    _ => PhosphorIconsRegular.coffeeBean,
  };

  Future<void> _saveItem(BrewLogController controller) async {
    final price = parseDoubleOrNull(_price.text);
    final error = WishlistOrganizer.validateItem(
      name: _name.text,
      priority: _priority,
      estimatedPrice: price,
    );
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    final now = DateTime.now();
    await controller.addWishlistItem(
      WishlistItem(
        id: 0,
        name: _name.text.trim(),
        kind: _kind,
        roaster: _roaster.text.trim().isEmpty ? null : _roaster.text.trim(),
        location: _location.text.trim().isEmpty ? null : _location.text.trim(),
        priority: _priority,
        estimatedPrice: price,
        notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
        createdAt: now,
        updatedAt: now,
      ),
    );
    if (!mounted) return;
    setState(() {
      _error = null;
      _name.clear();
      _roaster.clear();
      _location.clear();
      _price.clear();
      _notes.clear();
    });
  }

  Future<void> _saveRoaster(BrewLogController controller) async {
    final error = WishlistOrganizer.validateRoaster(
      name: _roasterName.text,
      rating: _rateRoaster ? _roasterRating : null,
    );
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    final now = DateTime.now();
    await controller.addRoasterEntry(
      RoasterEntry(
        id: 0,
        name: _roasterName.text.trim(),
        location: _roasterLocation.text.trim().isEmpty
            ? null
            : _roasterLocation.text.trim(),
        rating: _rateRoaster ? _roasterRating : null,
        createdAt: now,
        updatedAt: now,
      ),
    );
    if (!mounted) return;
    setState(() {
      _error = null;
      _roasterName.clear();
      _roasterLocation.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final items = WishlistOrganizer.filterByKind(
      controller.wishlistItems,
      _kindFilter,
    );
    final roasters = WishlistOrganizer.searchRoasters(
      controller.roasterEntries,
      _roasterSearch.text,
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist & roasters')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          LabSectionCard(
            title: 'Wishlist',
            icon: PhosphorIconsRegular.heart,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: LabMetric(
                        label: 'Open wishes',
                        value: WishlistOrganizer.openCount(
                          controller.wishlistItems,
                        ).toDouble(),
                        decimals: 0,
                      ),
                    ),
                    Expanded(
                      child: LabMetric(
                        label: 'Estimated spend',
                        value: WishlistOrganizer.openEstimatedTotal(
                          controller.wishlistItems,
                        ),
                        decimals: 0,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: _kindFilter == null,
                      onSelected: (_) => setState(() => _kindFilter = null),
                    ),
                    for (final kind in WishlistOrganizer.kinds)
                      ChoiceChip(
                        label: Text(WishlistOrganizer.kindLabel(kind)),
                        selected: _kindFilter == kind,
                        onSelected: (_) => setState(() => _kindFilter = kind),
                      ),
                  ],
                ),
                const Divider(height: 28),
                if (items.isEmpty)
                  const LabEmptyState(
                    icon: PhosphorIconsRegular.heart,
                    title: 'Nothing wished for yet',
                    message:
                        'Beans to try, cafés to visit, gear to save for — '
                        'keep the list here, prioritized.',
                  )
                else
                  for (var i = 0; i < items.length; i++)
                    _itemTile(context, controller, items[i], i),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Add a wish',
            icon: PhosphorIconsRegular.plus,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final kind in WishlistOrganizer.kinds)
                      ChoiceChip(
                        label: Text(WishlistOrganizer.kindLabel(kind)),
                        selected: _kind == kind,
                        onSelected: (_) => setState(() => _kind = kind),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _name,
                  decoration: labInputDecoration(
                    'What do you want to try?',
                    hint: 'Ethiopia Guji, washed',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _roaster,
                        decoration: labInputDecoration('Roaster (optional)'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _location,
                        decoration: labInputDecoration(
                          'Location (optional)',
                          icon: PhosphorIconsRegular.mapPin,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _price,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: labInputDecoration(
                          'Estimated price (optional)',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Priority $_priority/5'),
                          Slider(
                            value: _priority.toDouble(),
                            min: 1,
                            max: 5,
                            divisions: 4,
                            onChanged: (value) =>
                                setState(() => _priority = value.round()),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                TextField(
                  controller: _notes,
                  decoration: labInputDecoration('Notes (optional)'),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? BrewColors.darkBerry
                          : BrewColors.berry,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                LabSaveButton(
                  label: 'Add to wishlist',
                  icon: PhosphorIconsRegular.heart,
                  onPressed: () => _saveItem(controller),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Roaster directory',
            icon: PhosphorIconsRegular.storefront,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _roasterSearch,
                  decoration: labInputDecoration(
                    'Search roasters',
                    icon: PhosphorIconsRegular.magnifyingGlass,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 12),
                if (roasters.isEmpty)
                  const LabEmptyState(
                    icon: PhosphorIconsRegular.storefront,
                    title: 'No roasters yet',
                    message:
                        'Add roasters you buy from or want to visit, '
                        'rate them, and mark visits.',
                  )
                else
                  for (var i = 0; i < roasters.length; i++)
                    _roasterTile(context, controller, roasters[i], i),
                const Divider(height: 28),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _roasterName,
                        decoration: labInputDecoration('Roaster name'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _roasterLocation,
                        decoration: labInputDecoration('Location (optional)'),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Switch(
                      value: _rateRoaster,
                      onChanged: (value) =>
                          setState(() => _rateRoaster = value),
                    ),
                    Text('Rate ${_roasterRating.toStringAsFixed(1)}'),
                    Expanded(
                      child: Slider(
                        value: _roasterRating,
                        min: 1,
                        max: 5,
                        divisions: 8,
                        onChanged: _rateRoaster
                            ? (value) => setState(() => _roasterRating = value)
                            : null,
                      ),
                    ),
                  ],
                ),
                LabSaveButton(
                  label: 'Add roaster',
                  onPressed: () => _saveRoaster(controller),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _itemTile(
    BuildContext context,
    BrewLogController controller,
    WishlistItem item,
    int index,
  ) {
    return LabRecordTile(
      index: index,
      icon: _kindIcon(item.kind),
      title: item.name,
      subtitle: [
        WishlistOrganizer.kindLabel(item.kind),
        'priority ${item.priority}/5',
        if (item.roaster != null) item.roaster!,
        if (item.location != null) item.location!,
        if (item.estimatedPrice != null)
          CostAnalytics.formatMoney(item.estimatedPrice!),
        if (item.isDone) 'done',
        if (item.notes != null) item.notes!,
      ].join(' · '),
      trailing: IconButton(
        tooltip: item.isDone ? 'Reopen wish' : 'Mark done',
        icon: PhosphorIcon(
          item.isDone
              ? PhosphorIconsRegular.arrowCounterClockwise
              : PhosphorIconsRegular.checkCircle,
        ),
        onPressed: () => controller.updateWishlistItem(
          item.copyWith(isDone: !item.isDone, updatedAt: DateTime.now()),
        ),
      ),
      onDelete: () => controller.deleteWishlistItem(item.id),
    );
  }

  Widget _roasterTile(
    BuildContext context,
    BrewLogController controller,
    RoasterEntry roaster,
    int index,
  ) {
    return LabRecordTile(
      index: index,
      icon: PhosphorIconsRegular.storefront,
      title: roaster.name,
      subtitle: [
        if (roaster.location != null) roaster.location!,
        if (roaster.rating != null)
          'rated ${roaster.rating!.toStringAsFixed(1)}/5',
        roaster.visited ? 'visited' : 'not visited yet',
        if (roaster.notes != null) roaster.notes!,
      ].join(' · '),
      trailing: IconButton(
        tooltip: roaster.visited ? 'Mark not visited' : 'Mark visited',
        icon: PhosphorIcon(
          roaster.visited
              ? PhosphorIconsRegular.checkCircle
              : PhosphorIconsRegular.mapPin,
        ),
        onPressed: () => controller.updateRoasterEntry(
          roaster.copyWith(
            visited: !roaster.visited,
            updatedAt: DateTime.now(),
          ),
        ),
      ),
      onDelete: () => controller.deleteRoasterEntry(roaster.id),
    );
  }
}
