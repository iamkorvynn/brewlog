import 'package:material_ui/material_ui.dart';

/// Flutter 3.50-compatible Phosphor icon descriptor that composes `IconData`
/// instead of extending the now-`final` `IconData` class.
class PhosphorIconData {
  const PhosphorIconData(this.primary, {this.secondary});

  final IconData primary;
  final IconData? secondary;

  bool get isDuotone => secondary != null;
}

/// Renders a Phosphor icon (including two-layer duotone icons) using the
/// bundled MIT-licensed Phosphor TTF fonts.
class PhosphorIcon extends StatelessWidget {
  const PhosphorIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.duotoneSecondaryColor,
    this.duotoneSecondaryOpacity = 0.24,
    this.semanticLabel,
  });

  final PhosphorIconData icon;
  final double? size;
  final Color? color;
  final Color? duotoneSecondaryColor;
  final double duotoneSecondaryOpacity;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final resolvedSize = size ?? iconTheme.size ?? 24.0;
    final resolvedColor = color ?? iconTheme.color;

    if (!icon.isDuotone) {
      return Icon(
        icon.primary,
        size: resolvedSize,
        color: resolvedColor,
        semanticLabel: semanticLabel,
      );
    }

    final secondaryBase = duotoneSecondaryColor ?? resolvedColor;
    final secondaryColor = secondaryBase?.withValues(
      alpha: duotoneSecondaryOpacity,
    );

    return Semantics(
      label: semanticLabel,
      child: ExcludeSemantics(
        child: SizedBox(
          width: resolvedSize,
          height: resolvedSize,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                icon.secondary!,
                size: resolvedSize,
                color: secondaryColor,
              ),
              Icon(
                icon.primary,
                size: resolvedSize,
                color: resolvedColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Regular-weight Phosphor icons (MIT License; codepoints verified against
/// bundled `assets/fonts/Phosphor.ttf`).
abstract final class PhosphorIconsRegular {
  static const _family = 'PhosphorRegular';

  static const archive = PhosphorIconData(IconData(0xe00c, fontFamily: _family));
  static const arrowCounterClockwise =
      PhosphorIconData(IconData(0xe038, fontFamily: _family));
  static const arrowLeft =
      PhosphorIconData(IconData(0xe058, fontFamily: _family));
  static const arrowRight =
      PhosphorIconData(IconData(0xe06c, fontFamily: _family));
  static const bell = PhosphorIconData(IconData(0xe0ce, fontFamily: _family));
  static const bellSlash =
      PhosphorIconData(IconData(0xe0d4, fontFamily: _family));
  static const bookmarkSimple =
      PhosphorIconData(IconData(0xe0ea, fontFamily: _family));
  static const bookOpen =
      PhosphorIconData(IconData(0xe0e6, fontFamily: _family));
  static const calendarBlank =
      PhosphorIconData(IconData(0xe10a, fontFamily: _family));
  static const calendarCheck =
      PhosphorIconData(IconData(0xe712, fontFamily: _family));
  static const camera =
      PhosphorIconData(IconData(0xe10e, fontFamily: _family));
  static const caretDown =
      PhosphorIconData(IconData(0xe136, fontFamily: _family));
  static const caretRight =
      PhosphorIconData(IconData(0xe13a, fontFamily: _family));
  static const caretUp =
      PhosphorIconData(IconData(0xe13c, fontFamily: _family));
  static const chartBar =
      PhosphorIconData(IconData(0xe150, fontFamily: _family));
  static const chartLineUp =
      PhosphorIconData(IconData(0xe156, fontFamily: _family));
  static const check = PhosphorIconData(IconData(0xe182, fontFamily: _family));
  static const checkCircle =
      PhosphorIconData(IconData(0xe184, fontFamily: _family));
  static const clipboardText =
      PhosphorIconData(IconData(0xe198, fontFamily: _family));
  static const clock = PhosphorIconData(IconData(0xe19a, fontFamily: _family));
  static const clockCounterClockwise =
      PhosphorIconData(IconData(0xe1a0, fontFamily: _family));
  static const coffee =
      PhosphorIconData(IconData(0xe1c2, fontFamily: _family));
  static const coffeeBean =
      PhosphorIconData(IconData(0xe1c0, fontFamily: _family));
  static const cookingPot =
      PhosphorIconData(IconData(0xe764, fontFamily: _family));
  static const copy = PhosphorIconData(IconData(0xe1ca, fontFamily: _family));
  static const currencyDollar =
      PhosphorIconData(IconData(0xe550, fontFamily: _family));
  static const dotsThreeVertical =
      PhosphorIconData(IconData(0xe208, fontFamily: _family));
  static const downloadSimple =
      PhosphorIconData(IconData(0xe20c, fontFamily: _family));
  static const drop = PhosphorIconData(IconData(0xe210, fontFamily: _family));
  static const export =
      PhosphorIconData(IconData(0xeaf0, fontFamily: _family));
  static const fileText =
      PhosphorIconData(IconData(0xe23a, fontFamily: _family));
  static const fire = PhosphorIconData(IconData(0xe242, fontFamily: _family));
  static const flame = PhosphorIconData(IconData(0xe624, fontFamily: _family));
  static const flask = PhosphorIconData(IconData(0xe79e, fontFamily: _family));
  static const funnel =
      PhosphorIconData(IconData(0xe266, fontFamily: _family));
  static const gauge = PhosphorIconData(IconData(0xe628, fontFamily: _family));
  static const gear = PhosphorIconData(IconData(0xe270, fontFamily: _family));
  static const grains =
      PhosphorIconData(IconData(0xec68, fontFamily: _family));
  static const heart = PhosphorIconData(IconData(0xe2a8, fontFamily: _family));
  static const hourglass =
      PhosphorIconData(IconData(0xe2b2, fontFamily: _family));
  static const hourglassMedium =
      PhosphorIconData(IconData(0xe2b8, fontFamily: _family));
  static const house = PhosphorIconData(IconData(0xe2c2, fontFamily: _family));
  static const image = PhosphorIconData(IconData(0xe2ca, fontFamily: _family));
  static const info = PhosphorIconData(IconData(0xe2ce, fontFamily: _family));
  static const jar = PhosphorIconData(IconData(0xe7e0, fontFamily: _family));
  static const leaf = PhosphorIconData(IconData(0xe2da, fontFamily: _family));
  static const list = PhosphorIconData(IconData(0xe2f0, fontFamily: _family));
  static const magnifyingGlass =
      PhosphorIconData(IconData(0xe30c, fontFamily: _family));
  static const mapPin =
      PhosphorIconData(IconData(0xe316, fontFamily: _family));
  static const minus = PhosphorIconData(IconData(0xe32a, fontFamily: _family));
  static const moon = PhosphorIconData(IconData(0xe330, fontFamily: _family));
  static const notePencil =
      PhosphorIconData(IconData(0xe34c, fontFamily: _family));
  static const package =
      PhosphorIconData(IconData(0xe390, fontFamily: _family));
  static const pencilSimple =
      PhosphorIconData(IconData(0xe3b4, fontFamily: _family));
  static const plus = PhosphorIconData(IconData(0xe3d4, fontFamily: _family));
  static const repeat =
      PhosphorIconData(IconData(0xe3f6, fontFamily: _family));
  static const scales =
      PhosphorIconData(IconData(0xe750, fontFamily: _family));
  static const shieldCheck =
      PhosphorIconData(IconData(0xe40c, fontFamily: _family));
  static const skipForward =
      PhosphorIconData(IconData(0xe5a6, fontFamily: _family));
  static const slidersHorizontal =
      PhosphorIconData(IconData(0xe434, fontFamily: _family));
  static const snowflake =
      PhosphorIconData(IconData(0xe5aa, fontFamily: _family));
  static const sortAscending =
      PhosphorIconData(IconData(0xe444, fontFamily: _family));
  static const sparkle =
      PhosphorIconData(IconData(0xe6a2, fontFamily: _family));
  static const squaresFour =
      PhosphorIconData(IconData(0xe464, fontFamily: _family));
  static const star = PhosphorIconData(IconData(0xe46a, fontFamily: _family));
  static const starHalf =
      PhosphorIconData(IconData(0xe70a, fontFamily: _family));
  static const storefront =
      PhosphorIconData(IconData(0xe470, fontFamily: _family));
  static const sun = PhosphorIconData(IconData(0xe472, fontFamily: _family));
  static const tag = PhosphorIconData(IconData(0xe478, fontFamily: _family));
  static const thermometer =
      PhosphorIconData(IconData(0xe5c6, fontFamily: _family));
  static const timer = PhosphorIconData(IconData(0xe492, fontFamily: _family));
  static const toolbox =
      PhosphorIconData(IconData(0xeca0, fontFamily: _family));
  static const trash = PhosphorIconData(IconData(0xe4a6, fontFamily: _family));
  static const trendDown =
      PhosphorIconData(IconData(0xe4ac, fontFamily: _family));
  static const trendUp =
      PhosphorIconData(IconData(0xe4ae, fontFamily: _family));
  static const trophy =
      PhosphorIconData(IconData(0xe67e, fontFamily: _family));
  static const uploadSimple =
      PhosphorIconData(IconData(0xe4c0, fontFamily: _family));
  static const warning =
      PhosphorIconData(IconData(0xe4e0, fontFamily: _family));
  static const warningCircle =
      PhosphorIconData(IconData(0xe4e2, fontFamily: _family));
  static const wrench =
      PhosphorIconData(IconData(0xe5d4, fontFamily: _family));
  static const x = PhosphorIconData(IconData(0xe4f6, fontFamily: _family));
}

/// Fill-weight Phosphor icons (MIT License).
abstract final class PhosphorIconsFill {
  static const _family = 'PhosphorFill';

  static const bookmarkSimple =
      PhosphorIconData(IconData(0xe0ea, fontFamily: _family));
  static const chartBar =
      PhosphorIconData(IconData(0xe150, fontFamily: _family));
  static const checkCircle =
      PhosphorIconData(IconData(0xe184, fontFamily: _family));
  static const coffee =
      PhosphorIconData(IconData(0xe1c2, fontFamily: _family));
  static const coffeeBean =
      PhosphorIconData(IconData(0xe1c0, fontFamily: _family));
  static const drop = PhosphorIconData(IconData(0xe210, fontFamily: _family));
  static const fire = PhosphorIconData(IconData(0xe242, fontFamily: _family));
  static const gear = PhosphorIconData(IconData(0xe270, fontFamily: _family));
  static const heart = PhosphorIconData(IconData(0xe2a8, fontFamily: _family));
  static const house = PhosphorIconData(IconData(0xe2c2, fontFamily: _family));
  static const jar = PhosphorIconData(IconData(0xe7e0, fontFamily: _family));
  static const scales =
      PhosphorIconData(IconData(0xe750, fontFamily: _family));
  static const squaresFour =
      PhosphorIconData(IconData(0xe464, fontFamily: _family));
  static const star = PhosphorIconData(IconData(0xe46a, fontFamily: _family));
  static const starHalf =
      PhosphorIconData(IconData(0xe70a, fontFamily: _family));
  static const thermometer =
      PhosphorIconData(IconData(0xe5c6, fontFamily: _family));
  static const warningCircle =
      PhosphorIconData(IconData(0xe4e2, fontFamily: _family));
}

/// Bold-weight Phosphor icons (MIT License).
abstract final class PhosphorIconsBold {
  static const _family = 'PhosphorBold';

  static const arrowRight =
      PhosphorIconData(IconData(0xe06c, fontFamily: _family));
  static const check = PhosphorIconData(IconData(0xe182, fontFamily: _family));
  static const coffee =
      PhosphorIconData(IconData(0xe1c2, fontFamily: _family));
  static const coffeeBean =
      PhosphorIconData(IconData(0xe1c0, fontFamily: _family));
  static const plus = PhosphorIconData(IconData(0xe3d4, fontFamily: _family));
  static const x = PhosphorIconData(IconData(0xe4f6, fontFamily: _family));
}

/// Duotone-weight Phosphor icons (MIT License; primary and secondary codepoints
/// verified against bundled `assets/fonts/Phosphor-Duotone.ttf`).
abstract final class PhosphorIconsDuotone {
  static const _family = 'PhosphorDuotone';

  static const bookmarkSimple = PhosphorIconData(
    IconData(0xe0ea, fontFamily: _family),
    secondary: IconData(0xe0eb, fontFamily: _family),
  );
  static const chartBar = PhosphorIconData(
    IconData(0xe150, fontFamily: _family),
    secondary: IconData(0xe151, fontFamily: _family),
  );
  static const coffee = PhosphorIconData(
    IconData(0xe1c2, fontFamily: _family),
    secondary: IconData(0xe1c3, fontFamily: _family),
  );
  static const coffeeBean = PhosphorIconData(
    IconData(0xe1c0, fontFamily: _family),
    secondary: IconData(0xe1c1, fontFamily: _family),
  );
  static const flame = PhosphorIconData(
    IconData(0xe624, fontFamily: _family),
    secondary: IconData(0xe625, fontFamily: _family),
  );
  static const flask = PhosphorIconData(
    IconData(0xe79e, fontFamily: _family),
    secondary: IconData(0xe79f, fontFamily: _family),
  );
  static const scales = PhosphorIconData(
    IconData(0xe750, fontFamily: _family),
    secondary: IconData(0xe751, fontFamily: _family),
  );
  static const sparkle = PhosphorIconData(
    IconData(0xe6a2, fontFamily: _family),
    secondary: IconData(0xe6a3, fontFamily: _family),
  );
  static const trophy = PhosphorIconData(
    IconData(0xe67e, fontFamily: _family),
    secondary: IconData(0xe67f, fontFamily: _family),
  );
}
