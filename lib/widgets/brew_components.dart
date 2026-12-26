import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/logic/freshness_calculator.dart';
import '../domain/logic/unit_converter.dart';
import '../domain/models/app_preferences.dart';
import '../domain/models/brew_records.dart';
import '../theme/brew_colors.dart';
import '../theme/brew_theme.dart';
import 'animated_primitives.dart';
import 'brew_badges.dart';
import 'brew_illustrations.dart';
import 'phosphor_shim.dart';

/// Untitled UI-inspired stat tile with eyebrow label + animated metric.
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.label,
    required this.valueWidget,
    this.subtitle,
    this.icon,
    this.accentColor,
    this.onTap,
  });

  final String label;
  final Widget valueWidget;
  final String? subtitle;
  final PhosphorIconData? icon;
  final Color? accentColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tint = accentColor ??
        (isDark ? BrewColors.darkCaramel : BrewColors.caramel);
    final content = Container(
      padding: const EdgeInsets.all(16),
      decoration: BrewTheme.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: EyebrowLabel(label)),
              if (icon != null)
                PhosphorIcon(icon!, size: 18, color: tint),
            ],
          ),
          const SizedBox(height: 10),
          valueWidget,
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: Theme.of(context).textTheme.bodySmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );

    if (onTap == null) return content;
    return BouncyPress(onTap: onTap, child: content);
  }
}

/// Section header with Lora/WorkSans title and optional trailing action button.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            child: Text(actionLabel!),
          ),
      ],
    );
  }
}

/// Honest empty state with hand-painted art and exactly one clear primary CTA.
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    required this.illustration,
    required this.title,
    required this.message,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
  });

  final BrewIllustrationKind illustration;
  final String title;
  final String message;
  final String? actionLabel;
  final PhosphorIconData? actionIcon;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GentleFloat(
              child: BrewIllustration(kind: illustration, size: 158),
            ),
            const SizedBox(height: 18),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 22),
              FilledButton.icon(
                onPressed: onAction,
                icon: PhosphorIcon(
                  actionIcon ?? PhosphorIconsBold.plus,
                  size: 18,
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
                label: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Renders a bean bag photo from disk with graceful Phosphor fallback glyph.
class BeanPhotoView extends StatelessWidget {
  const BeanPhotoView({
    super.key,
    this.photoPath,
    this.size = 56,
    this.borderRadius = 16,
  });

  final String? photoPath;
  final double size;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? BrewColors.darkCaramelSoft : BrewColors.caramelSoft;
    final fg = isDark ? BrewColors.darkCaramel : BrewColors.caramel;

    Widget fallback() => Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: Center(
            child: PhosphorIcon(
              PhosphorIconsDuotone.coffeeBean,
              size: size * 0.5,
              color: fg,
            ),
          ),
        );

    final path = photoPath;
    if (path == null || path.trim().isEmpty) return fallback();

    final file = File(path);
    if (!file.existsSync()) return fallback();

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.file(
        file,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback(),
      ),
    );
  }
}

/// Bean inventory card with remaining-grams progress bar and freshness badge.
class BeanCard extends StatelessWidget {
  const BeanCard({
    super.key,
    required this.bean,
    required this.weightUnit,
    required this.onTap,
    this.brewCount = 0,
    this.now,
  });

  final CoffeeBean bean;
  final WeightUnit weightUnit;
  final VoidCallback onTap;
  final int brewCount;
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final report = FreshnessCalculator.evaluate(bean.roastDate, now: now);
    final isLow = FreshnessCalculator.isRunningLow(bean);
    final barColor = bean.isFinished
        ? (isDark ? BrewColors.darkOutline : BrewColors.inkMuted)
        : isLow
            ? (isDark ? BrewColors.darkBerry : BrewColors.berry)
            : (isDark ? BrewColors.darkCaramel : BrewColors.caramel);
    final trackColor =
        isDark ? BrewColors.darkSurfaceHighest : BrewColors.latteDeep;
    final subtitleParts = <String>[
      if (bean.roaster != null && bean.roaster!.isNotEmpty) bean.roaster!,
      if (bean.origin != null && bean.origin!.isNotEmpty) bean.origin!,
    ];

    return BouncyPress(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BrewTheme.cardDecoration(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(
                  tag: 'bean-icon-${bean.id}',
                  child: BeanPhotoView(
                    photoPath: bean.photoPath,
                    size: 54,
                    borderRadius: 15,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bean.name,
                        style: Theme.of(context).textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitleParts.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitleParts.join(' · '),
                          style: Theme.of(context).textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          if (bean.isFinished)
                            _StatusChip(
                              label: 'Finished',
                              bg: isDark
                                  ? BrewColors.darkSurfaceHigh
                                  : BrewColors.latteDeep,
                              fg: Theme.of(context).colorScheme.onSurfaceVariant,
                            )
                          else if (bean.isArchived)
                            _StatusChip(
                              label: 'Archived',
                              bg: isDark
                                  ? BrewColors.darkSurfaceHigh
                                  : BrewColors.latteDeep,
                              fg: Theme.of(context).colorScheme.onSurfaceVariant,
                            )
                          else
                            FreshnessBadge(status: report.status, compact: true),
                          RoastBadge(level: bean.roastLevel),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: bean.remainingRatio,
                      minHeight: 7,
                      backgroundColor: trackColor,
                      color: barColor,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '${UnitConverter.formatWeight(bean.remainingGrams, weightUnit, compact: true)} left',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isLow && bean.isActive
                            ? (isDark ? BrewColors.darkBerry : BrewColors.berry)
                            : Theme.of(context).colorScheme.onSurface,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Text(
                  bean.roastDate == null
                      ? 'No roast date'
                      : 'Roasted ${BrewDateUtils.formatShortDate(bean.roastDate!)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const Spacer(),
                Text(
                  brewCount == 1 ? '1 brew' : '$brewCount brews',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Brew log card with ratio badge, dose→yield, rating, flavour tags, and repeat action.
class BrewCard extends StatelessWidget {
  const BrewCard({
    super.key,
    required this.brew,
    this.beanName,
    this.methodName,
    required this.weightUnit,
    required this.tempUnit,
    required this.onTap,
    this.onRepeat,
    this.onToggleFavourite,
  });

  final BrewSession brew;
  final String? beanName;
  final String? methodName;
  final WeightUnit weightUnit;
  final TempUnit tempUnit;
  final VoidCallback onTap;
  final VoidCallback? onRepeat;
  final VoidCallback? onToggleFavourite;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final title = beanName ?? 'Unlinked bean';
    final method = methodName ?? 'No method';
    final doseStr = UnitConverter.formatWeight(brew.doseGrams, weightUnit);
    final yieldStr = UnitConverter.formatWeight(brew.yieldGrams, weightUnit);

    return BouncyPress(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BrewTheme.cardDecoration(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isDark
                        ? BrewColors.darkCaramelSoft
                        : BrewColors.caramelSoft,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Center(
                    child: PhosphorIcon(
                      PhosphorIconsDuotone.coffee,
                      size: 22,
                      color:
                          isDark ? BrewColors.darkCaramel : BrewColors.caramel,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$method · ${BrewDateUtils.formatDateTime(brew.brewedAt)}',
                        style: Theme.of(context).textTheme.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (onToggleFavourite != null)
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: onToggleFavourite,
                    tooltip: brew.isFavourite
                        ? 'Remove favourite'
                        : 'Mark favourite',
                    icon: PhosphorIcon(
                      brew.isFavourite
                          ? PhosphorIconsFill.heart
                          : PhosphorIconsRegular.heart,
                      size: 20,
                      color: brew.isFavourite
                          ? (isDark ? BrewColors.darkBerry : BrewColors.berry)
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                RatioBadge(ratio: brew.ratio),
                Text(
                  '$doseStr → $yieldStr',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                ),
                if (brew.brewTimeSeconds != null)
                  Text(
                    '· ${BrewDateUtils.formatDurationSeconds(brew.brewTimeSeconds!)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                if (brew.waterTempC != null)
                  Text(
                    '· ${UnitConverter.formatTemp(brew.waterTempC!, tempUnit)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                if (brew.rating != null) RatingPill(rating: brew.rating!),
              ],
            ),
            if (brew.flavourTags.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: brew.flavourTags.take(4).map((tag) {
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: isDark
                          ? BrewColors.darkSurfaceHigh
                          : BrewColors.creamSubtle,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: Theme.of(context).colorScheme.outlineVariant,
                      ),
                    ),
                    child: Text(
                      tag,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 11,
                          ),
                    ),
                  );
                }).toList(),
              ),
            ],
            if (brew.tastingNotes != null && brew.tastingNotes!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                brew.tastingNotes!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            if (onRepeat != null) ...[
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: onRepeat,
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  ),
                  icon: PhosphorIcon(
                    PhosphorIconsRegular.repeat,
                    size: 16,
                    color: isDark
                        ? BrewColors.darkCaramel
                        : BrewColors.caramelDeep,
                  ),
                  label: const Text('Repeat'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.bg,
    required this.fg,
  });

  final String label;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: fg,
              fontSize: 10.5,
              letterSpacing: 0.3,
            ),
      ),
    );
  }
}

/// Reusable confirmation dialog with destructive Berry accent option.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'Delete',
  bool destructive = true,
}) async {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: destructive
              ? FilledButton.styleFrom(
                  backgroundColor:
                      isDark ? BrewColors.darkBerry : BrewColors.berry,
                  foregroundColor:
                      isDark ? const Color(0xFF281014) : Colors.white,
                )
              : null,
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}
