import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

import '../../domain/logic/photo_timeline.dart';
import '../../domain/logic/saved_filter_engine.dart';
import '../../domain/models/lab_records.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// Saved filters + photo timeline: reusable beans/brews presets with live
/// match counts, and every bean/brew photo in one chronological stream.
class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final _filterName = TextEditingController();
  final _filterQuery = TextEditingController();
  final _caption = TextEditingController();
  String _scope = 'brews';
  double _minRating = 4;
  bool _useMinRating = false;
  bool _favouritesOnly = false;
  int? _photoBeanId;
  String? _pickedPhotoPath;
  String? _error;

  @override
  void dispose() {
    _filterName.dispose();
    _filterQuery.dispose();
    _caption.dispose();
    super.dispose();
  }

  Future<void> _saveFilter(BrewLogController controller) async {
    final error = SavedFilterEngine.validate(
      name: _filterName.text,
      scope: _scope,
    );
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    final now = DateTime.now();
    await controller.addSavedFilter(
      SavedFilter(
        id: 0,
        name: _filterName.text.trim(),
        scope: _scope,
        queryText: _filterQuery.text.trim().isEmpty
            ? null
            : _filterQuery.text.trim(),
        minRating: _scope == 'brews' && _useMinRating ? _minRating : null,
        favouritesOnly: _scope == 'brews' && _favouritesOnly,
        createdAt: now,
        updatedAt: now,
      ),
    );
    if (!mounted) return;
    setState(() {
      _error = null;
      _filterName.clear();
      _filterQuery.clear();
    });
  }

  Future<void> _pickPhoto() async {
    try {
      final image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1200,
      );
      if (image != null && mounted) {
        setState(() => _pickedPhotoPath = image.path);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not pick photo: $e')));
    }
  }

  Future<void> _savePhoto(BrewLogController controller) async {
    if (_pickedPhotoPath == null) {
      setState(() => _error = 'Pick a photo first.');
      return;
    }
    final now = DateTime.now();
    await controller.addBrewPhoto(
      BrewPhoto(
        id: 0,
        beanId: _photoBeanId,
        photoPath: _pickedPhotoPath!,
        caption: _caption.text.trim().isEmpty ? null : _caption.text.trim(),
        takenAt: now,
        createdAt: now,
      ),
    );
    if (!mounted) return;
    setState(() {
      _error = null;
      _pickedPhotoPath = null;
      _caption.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final timeline = PhotoTimeline.build(
      beans: controller.beans,
      brewPhotos: controller.brewPhotos,
      beansById: controller.beansById,
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Filters & photos')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          LabSectionCard(
            title: 'Saved filters',
            icon: PhosphorIconsRegular.funnel,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (controller.savedFilters.isEmpty)
                  const LabEmptyState(
                    icon: PhosphorIconsRegular.funnel,
                    title: 'No saved filters',
                    message:
                        'Save presets like “rated 4.5+ favourites” or '
                        '“peak beans” and see live match counts.',
                  )
                else
                  for (var i = 0; i < controller.savedFilters.length; i++)
                    _filterTile(context, controller, i),
                const Divider(height: 28),
                Row(
                  children: [
                    ChoiceChip(
                      label: const Text('Brews'),
                      selected: _scope == 'brews',
                      onSelected: (_) => setState(() => _scope = 'brews'),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: const Text('Beans'),
                      selected: _scope == 'beans',
                      onSelected: (_) => setState(() => _scope = 'beans'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _filterName,
                  decoration: labInputDecoration(
                    'Filter name',
                    hint: 'Weekend favourites',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _filterQuery,
                  decoration: labInputDecoration(
                    'Search text (optional)',
                    icon: PhosphorIconsRegular.magnifyingGlass,
                  ),
                ),
                if (_scope == 'brews') ...[
                  Row(
                    children: [
                      Switch(
                        value: _useMinRating,
                        onChanged: (value) =>
                            setState(() => _useMinRating = value),
                      ),
                      Text('Min rating ${_minRating.toStringAsFixed(1)}'),
                      Expanded(
                        child: Slider(
                          value: _minRating,
                          min: 1,
                          max: 5,
                          divisions: 8,
                          onChanged: _useMinRating
                              ? (value) => setState(() => _minRating = value)
                              : null,
                        ),
                      ),
                    ],
                  ),
                  Material(
                    type: MaterialType.transparency,
                    child: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Favourites only'),
                      value: _favouritesOnly,
                      onChanged: (value) =>
                          setState(() => _favouritesOnly = value),
                    ),
                  ),
                ],
                if (_error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? BrewColors.darkBerry
                          : BrewColors.berry,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                LabSaveButton(
                  label: 'Save filter',
                  icon: PhosphorIconsRegular.funnel,
                  onPressed: () => _saveFilter(controller),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Photo timeline',
            icon: PhosphorIconsRegular.image,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (timeline.isEmpty)
                  const LabEmptyState(
                    icon: PhosphorIconsRegular.camera,
                    title: 'No photos yet',
                    message:
                        'Bean bag photos and brew photos you add will '
                        'stream here, newest first.',
                  )
                else
                  for (final month in PhotoTimeline.byMonth(
                    timeline,
                  ).entries) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        month.key,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                    for (var i = 0; i < month.value.length; i++)
                      _photoTile(context, controller, month.value[i], i),
                  ],
                const Divider(height: 28),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<int?>(
                        initialValue: _photoBeanId,
                        decoration: labInputDecoration(
                          'Bean (optional)',
                          icon: PhosphorIconsRegular.coffeeBean,
                        ),
                        items: [
                          const DropdownMenuItem<int?>(
                            value: null,
                            child: Text('No bean linked'),
                          ),
                          for (final bean in controller.beans)
                            DropdownMenuItem<int?>(
                              value: bean.id,
                              child: Text(bean.name),
                            ),
                        ],
                        onChanged: (value) =>
                            setState(() => _photoBeanId = value),
                      ),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: _pickPhoto,
                      icon: const PhosphorIcon(
                        PhosphorIconsRegular.camera,
                        size: 18,
                      ),
                      label: Text(
                        _pickedPhotoPath == null ? 'Pick photo' : 'Picked ✓',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _caption,
                  decoration: labInputDecoration(
                    'Caption (optional)',
                    hint: 'First pour, new dripper',
                  ),
                ),
                const SizedBox(height: 12),
                LabSaveButton(
                  label: 'Add to timeline',
                  icon: PhosphorIconsRegular.image,
                  onPressed: () => _savePhoto(controller),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterTile(
    BuildContext context,
    BrewLogController controller,
    int index,
  ) {
    final filter = controller.savedFilters[index];
    final count = SavedFilterEngine.matchCount(
      filter,
      beans: controller.beans,
      brews: controller.brews,
      beansById: controller.beansById,
      methodsById: controller.methodsById,
    );
    return LabRecordTile(
      index: index,
      icon: PhosphorIconsRegular.funnel,
      title: filter.name,
      subtitle: '${SavedFilterEngine.describe(filter)} · $count matches',
      onDelete: () => controller.deleteSavedFilter(filter.id),
    );
  }

  Widget _photoTile(
    BuildContext context,
    BrewLogController controller,
    PhotoTimelineItem item,
    int index,
  ) {
    final file = File(item.photoPath);
    return LabRecordTile(
      index: index,
      icon: PhosphorIconsRegular.image,
      title: item.title,
      subtitle: [
        labDateLabel(item.takenAt),
        if (item.caption != null) item.caption!,
      ].join(' · '),
      trailing: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          width: 52,
          height: 52,
          child: file.existsSync()
              ? Image.file(file, fit: BoxFit.cover)
              : Container(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: const PhosphorIcon(PhosphorIconsRegular.image),
                ),
        ),
      ),
      onDelete: item.brewPhotoId == null
          ? null
          : () => controller.deleteBrewPhoto(item.brewPhotoId!),
    );
  }
}
