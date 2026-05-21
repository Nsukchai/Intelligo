import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/theme/app_colors.dart';

class SvgPolygonPainter extends StatelessWidget {
  const SvgPolygonPainter({
    super.key,
    required this.svgAsset,
    required this.regionColors,
    this.onRegionTap,
  });

  final String svgAsset;
  final Map<String, Color> regionColors;
  final void Function(String regionName)? onRegionTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: (details) {
        // TODO Sprint 4: hit testing per polygon path
      },
      child: SvgPicture.asset(
        svgAsset,
        colorFilter: const ColorFilter.mode(
          AppColors.svgRegionDefault,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
