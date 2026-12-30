import 'package:flutter/material.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';

/// A phone-shaped frame around an app screenshot.
class PhoneFrame extends StatelessWidget {
  final String asset;
  final double width;

  const PhoneFrame({super.key, required this.asset, required this.width});

  @override
  Widget build(BuildContext context) {
    final bezel = width * 0.04;
    return Container(
      width: width,
      padding: EdgeInsets.all(bezel),
      decoration: BoxDecoration(
        color: const Color(0xFF17171C),
        borderRadius: BorderRadius.circular(width * 0.17),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.25),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(width * 0.13),
        child: AspectRatio(
          aspectRatio: 0.5,
          child: Image.asset(
            asset,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            filterQuality: FilterQuality.medium,
            // lit screen while the screenshot downloads, instead of a black phone
            frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
              if (wasSynchronouslyLoaded) return child;
              return DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColor.softBlush, AppColor.softLavender],
                  ),
                ),
                child: AnimatedOpacity(
                  opacity: frame == null ? 0 : 1,
                  duration: const Duration(milliseconds: 250),
                  child: child,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Plain rounded screenshot, used for store images that already contain a device.
class StoreShot extends StatelessWidget {
  final String asset;
  final double width;

  const StoreShot({super.key, required this.asset, required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.2),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(width * 0.1),
        child: AspectRatio(
          aspectRatio: 9 / 16,
          child: Image.asset(asset, fit: BoxFit.cover, alignment: Alignment.topCenter),
        ),
      ),
    );
  }
}
