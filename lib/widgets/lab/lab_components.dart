import 'package:material_ui/material_ui.dart';

import '../../theme/brew_colors.dart';
import '../../theme/brew_theme.dart';
import '../animated_primitives.dart';
import '../phosphor_shim.dart';

/// Shared building blocks for BrewLog Lab module screens, in the locked
/// palette with Phosphor icons and staggered entrances throughout.

/// Card section with eyebrow title and optional Phosphor icon.
class LabSectionCard extends StatelessWidget {
  const LabSectionCard({
    super.key,
    required this.title,
    required this.child,
    this.icon,
    this.trailing,
  });

  final String title;
  final Widget child;
  final PhosphorIconData? icon;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BrewTheme.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                PhosphorIcon(
                  icon!,
                  size: 18,
                  color: isDark
                      ? BrewColors.darkCaramel
                      : BrewColors.caramelDeep,
                ),
                const SizedBox(width: 8),
              ],
              Expanded(child: EyebrowLabel(title)),
              ?trailing,
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

/// Animated metric: eyebrow label over a tweened numeric value.
class LabMetric extends StatelessWidget {
  const LabMetric({
    super.key,
    required this.label,
    required this.value,
    this.decimals = 1,
    this.suffix = '',
    this.icon,
  });

  final String label;
  final double value;
  final int decimals;
  final String suffix;
  final PhosphorIconData? icon;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$label ${value.toStringAsFixed(decimals)}$suffix',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                PhosphorIcon(icon!, size: 15),
                const SizedBox(width: 5),
              ],
              Flexible(child: EyebrowLabel(label)),
            ],
          ),
          const SizedBox(height: 4),
          AnimatedDoubleCounter(
            value: value,
            formatter: (v) => '${v.toStringAsFixed(decimals)}$suffix',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ],
      ),
    );
  }
}

/// Consistent input decoration for lab forms.
InputDecoration labInputDecoration(
  String label, {
  String? hint,
  String? suffix,
  PhosphorIconData? icon,
}) {
  return InputDecoration(
    labelText: label,
    hintText: hint,
    suffixText: suffix,
    prefixIcon: icon == null ? null : PhosphorIcon(icon, size: 19),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    isDense: true,
  );
}

/// Honest empty state for a lab module with one clear next step.
class LabEmptyState extends StatelessWidget {
  const LabEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  final PhosphorIconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return FadeSlideEntrance(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
        child: Column(
          children: [
            GentleFloat(
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark
                      ? BrewColors.darkCaramelSoft
                      : BrewColors.caramelSoft,
                ),
                child: PhosphorIcon(
                  icon,
                  size: 30,
                  color: isDark
                      ? BrewColors.darkCaramel
                      : BrewColors.caramelDeep,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// One saved lab record row with delete affordance and semantics.
class LabRecordTile extends StatelessWidget {
  const LabRecordTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onDelete,
    this.onTap,
    this.index = 0,
  });

  final PhosphorIconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;
  final int index;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return FadeSlideEntrance(
      delay: Duration(milliseconds: 40 * (index.clamp(0, 8))),
      child: Semantics(
        label: '$title. $subtitle',
        button: onTap != null,
        child: Material(
          type: MaterialType.transparency,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 4),
            leading: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark ? BrewColors.darkSurfaceHigh : BrewColors.latte,
              ),
              child: PhosphorIcon(
                icon,
                size: 20,
                color: isDark ? BrewColors.darkCaramel : BrewColors.caramelDeep,
              ),
            ),
            title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
            subtitle: Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ?trailing,
                if (onDelete != null)
                  IconButton(
                    tooltip: 'Delete $title',
                    icon: const PhosphorIcon(
                      PhosphorIconsRegular.trash,
                      size: 19,
                    ),
                    onPressed: onDelete,
                  ),
              ],
            ),
            onTap: onTap,
          ),
        ),
      ),
    );
  }
}

/// Animated horizontal bar with label and value, for lab breakdowns.
class LabBar extends StatelessWidget {
  const LabBar({
    super.key,
    required this.label,
    required this.fraction,
    required this.valueLabel,
    this.color,
  });

  final String label;
  final double fraction;
  final String valueLabel;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final barColor = color ?? BrewColors.caramel;
    return Semantics(
      label: '$label $valueLabel',
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.bodyMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(valueLabel, style: Theme.of(context).textTheme.labelLarge),
              ],
            ),
            const SizedBox(height: 5),
            TweenAnimationBuilder<double>(
              tween: Tween(end: fraction.clamp(0.0, 1.0)),
              duration: const Duration(milliseconds: 650),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: value,
                  minHeight: 9,
                  backgroundColor: Theme.of(context)
                      .colorScheme
                      .surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(barColor),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Primary save button with press-scale feedback used by lab forms.
class LabSaveButton extends StatelessWidget {
  const LabSaveButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon = PhosphorIconsBold.plus,
  });

  final String label;
  final VoidCallback? onPressed;
  final PhosphorIconData icon;

  @override
  Widget build(BuildContext context) {
    return BouncyPress(
      onTap: onPressed,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: PhosphorIcon(icon, size: 18),
        label: Text(label),
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}

/// Parses a positive double from form text, or null when invalid/empty.
double? parsePositiveDouble(String raw) {
  final value = double.tryParse(raw.trim().replaceAll(',', '.'));
  if (value == null || value <= 0 || !value.isFinite) return null;
  return value;
}

/// Parses any finite double from form text, or null when invalid/empty.
double? parseDoubleOrNull(String raw) {
  final value = double.tryParse(raw.trim().replaceAll(',', '.'));
  if (value == null || !value.isFinite) return null;
  return value;
}

/// Short date label like `26 Dec 2026` without intl.
String labDateLabel(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}

/// Loading state for lab surfaces while slices load from SQLite.
class LabLoadingState extends StatelessWidget {
  const LabLoadingState({super.key, this.message = 'Loading your lab…'});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: message,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Column(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(message, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

/// Error state with a retry action — text first, never colour alone.
class LabErrorState extends StatelessWidget {
  const LabErrorState({
    super.key,
    required this.title,
    required this.message,
    this.onRetry,
  });

  final String title;
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return FadeSlideEntrance(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
        child: Column(
          children: [
            PhosphorIcon(
              PhosphorIconsRegular.warningCircle,
              size: 36,
              color: isDark ? BrewColors.darkBerry : BrewColors.berry,
            ),
            const SizedBox(height: 12),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const PhosphorIcon(
                  PhosphorIconsRegular.arrowCounterClockwise,
                  size: 18,
                ),
                label: const Text('Try again'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
