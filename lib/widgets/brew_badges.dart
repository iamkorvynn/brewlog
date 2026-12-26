import 'package:material_ui/material_ui.dart';

import '../domain/logic/unit_converter.dart';
import '../domain/models/equipment_type.dart';
import '../domain/models/freshness_status.dart';
import '../domain/models/roast_level.dart';
import '../theme/brew_colors.dart';
import 'phosphor_shim.dart';

/// Semantic freshness pill adhering to DESIGN.md §2 text contrast rules.
class FreshnessBadge extends StatelessWidget {
  const FreshnessBadge({
    super.key,
    required this.status,
    this.compact = false,
  });

  final FreshnessStatus status;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final (Color bg, Color fg, PhosphorIconData icon) = switch (status) {
      FreshnessStatus.peak => (
          isDark ? BrewColors.darkSageSoft : BrewColors.sageSoft,
          isDark ? BrewColors.darkSage : BrewColors.sageDeep,
          PhosphorIconsRegular.checkCircle,
        ),
      FreshnessStatus.resting => (
          isDark ? BrewColors.darkCaramelSoft : BrewColors.caramelSoft,
          isDark ? BrewColors.darkCaramel : BrewColors.caramelDeep,
          PhosphorIconsRegular.hourglassMedium,
        ),
      FreshnessStatus.fading => (
          isDark ? BrewColors.darkCaramelSoft : BrewColors.caramelSoft,
          isDark ? BrewColors.darkCaramel : BrewColors.caramelDeep,
          PhosphorIconsRegular.clock,
        ),
      FreshnessStatus.stale => (
          isDark ? BrewColors.darkBerrySoft : BrewColors.berrySoft,
          isDark ? BrewColors.darkBerry : BrewColors.berry,
          PhosphorIconsRegular.warningCircle,
        ),
      FreshnessStatus.unknown => (
          isDark ? BrewColors.darkSurfaceHigh : BrewColors.latteDeep,
          Theme.of(context).colorScheme.onSurfaceVariant,
          PhosphorIconsRegular.info,
        ),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PhosphorIcon(icon, size: compact ? 12 : 14, color: fg),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: fg,
                  fontSize: compact ? 10.5 : 11,
                  letterSpacing: 0.3,
                ),
          ),
        ],
      ),
    );
  }
}

/// Roast level badge chip.
class RoastBadge extends StatelessWidget {
  const RoastBadge({super.key, required this.level});

  final RoastLevel level;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? BrewColors.darkSurfaceHigh : BrewColors.creamSubtle;
    final fg = isDark ? BrewColors.cream : BrewColors.espresso;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
      ),
      child: Text(
        level.shortLabel,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: fg,
              letterSpacing: 0.3,
            ),
      ),
    );
  }
}

/// Ratio badge rendered like `1:16` in Caramel Deep / Espresso.
class RatioBadge extends StatelessWidget {
  const RatioBadge({super.key, required this.ratio});

  final double ratio;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? BrewColors.darkCaramelSoft : BrewColors.caramelSoft;
    final fg = isDark ? BrewColors.darkCaramel : BrewColors.caramelDeep;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        UnitConverter.formatRatio(ratio),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: fg,
              letterSpacing: 0.2,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

/// Compact rating badge using Berry accent on soft surface.
class RatingPill extends StatelessWidget {
  const RatingPill({super.key, required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? BrewColors.darkBerrySoft : BrewColors.berrySoft;
    final fg = isDark ? BrewColors.darkBerry : BrewColors.berry;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PhosphorIcon(PhosphorIconsFill.star, size: 12, color: fg),
          const SizedBox(width: 4),
          Text(
            UnitConverter.formatRating(rating),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0,
                ),
          ),
        ],
      ),
    );
  }
}

/// Maps equipment type to its matching Phosphor glyph.
PhosphorIconData equipmentIconFor(EquipmentType type) {
  return switch (type) {
    EquipmentType.grinder => PhosphorIconsRegular.gear,
    EquipmentType.kettle => PhosphorIconsRegular.drop,
    EquipmentType.brewer => PhosphorIconsRegular.coffee,
    EquipmentType.scale => PhosphorIconsRegular.scales,
    EquipmentType.other => PhosphorIconsRegular.toolbox,
  };
}
