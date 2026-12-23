import 'package:flutter/material.dart';
import 'package:wmimo/app/utils/holiday_logo_utils.dart';
import 'package:wmimo/screens/theme_define.dart';

/// Renders the Wmimo brand logo, automatically tinting the default cyan-blue
/// cat logo to match the user's selected theme accent color while preserving
/// the pure-white cat silhouette, gradient depth, and soft drop shadow.
///
/// During seasonal holidays (when [allowHoliday] and [HolidayLogoUtils.enabled]
/// are true), the full-color holiday artwork is rendered untinted.
class WmimoLogo extends StatelessWidget {
  final double? width;
  final double? height;
  final BoxFit fit;
  final FilterQuality filterQuality;
  final String fallbackAsset;
  final bool allowHoliday;
  final Color? overrideAccentColor;
  final ImageErrorWidgetBuilder? errorBuilder;

  const WmimoLogo({
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.filterQuality = FilterQuality.high,
    this.fallbackAsset = HolidayLogoUtils.defaultIconAsset,
    this.allowHoliday = true,
    this.overrideAccentColor,
    this.errorBuilder,
  });

  /// Builds a 4x5 color matrix that remaps the default Wmimo cyan-blue logo
  /// (`#00BCDF`, blue channel `0xDF/255 ≈ 0.8745`) to [target] while keeping
  /// pure white (`R=G=B=1`) fixed at pure white and preserving gradients/shadows.
  static List<double> buildTintMatrix(Color target) {
    const double baseBlue = 0xDF / 255.0; // ~0.8745
    final double kr = target.r / baseBlue;
    final double kg = target.g / baseBlue;
    final double kb = target.b / baseBlue;
    return <double>[
      1.0 - kr, 0.0, kr, 0.0, 0.0,
      1.0 - kg, 0.0, kg, 0.0, 0.0,
      1.0 - kb, 0.0, kb, 0.0, 0.0,
      0.0, 0.0, 0.0, 1.0, 0.0,
    ];
  }

  @override
  Widget build(BuildContext context) {
    // Subscribe to Theme changes so accent color updates rebuild the logo live.
    Theme.of(context);

    final asset = allowHoliday
        ? HolidayLogoUtils.currentAppIconAsset(fallback: fallbackAsset)
        : fallbackAsset;
    final isHolidayAsset = asset != fallbackAsset;

    final image = Image.asset(
      asset,
      width: width,
      height: height,
      fit: fit,
      filterQuality: filterQuality,
      errorBuilder: errorBuilder,
    );

    if (isHolidayAsset) {
      return image;
    }

    final target = overrideAccentColor ?? ThemeDefine.kColorBlue;
    if ((target.toARGB32() & 0x00FFFFFF) ==
        (ThemeDefine.kDefaultAccentColorValue & 0x00FFFFFF)) {
      return image;
    }

    return ColorFiltered(
      colorFilter: ColorFilter.matrix(buildTintMatrix(target)),
      child: image,
    );
  }
}
