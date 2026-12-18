import 'package:esraa_portfolio/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';

/// Drawn placeholder for the ECMPP desktop app (used until real screenshots exist).
/// Replace by adding images to `assets/images/` and listing them in portfolio.json.
class DesktopMock extends StatelessWidget {
  final double width;
  final String? desktopImage;
  final String? mobileImage;

  const DesktopMock({super.key, required this.width, required this.desktopImage, required this.mobileImage});

  @override
  Widget build(BuildContext context) {
    final h = width * 0.62;
    return SizedBox(
      width: width,
      height: h,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: width * 0.9,
            height: h * 0.86,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: const Color(0xFF1B1A24),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.25),
                  blurRadius: 18,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                color: const Color(0xFF262432),
                child: Image.asset(desktopImage??''),
              ),
            ),
          ),

          // laptop base
          Positioned(
            left: width * 0.02,
            bottom: h * 0.1,
            child: Container(
              width: width * 0.86,
              height: 6,
              decoration: BoxDecoration(
                color: const Color(0xFF3A3846),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
          // mobile counterpart
          (mobileImage !=null)? PositionedDirectional(
            end: 0,
            bottom: 0,
            child: Container(
              width: width * 0.2,
              height: h * 0.62,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: const Color(0xFF17171C),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(9),
                child: Image.asset(mobileImage??''),
              ),
            ),
          ):SizedBox.shrink(),
        ],
      ),
    );
  }
}
