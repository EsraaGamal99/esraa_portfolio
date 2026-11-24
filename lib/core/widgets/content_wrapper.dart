import 'package:flutter/material.dart';
import '../utils/responsive.dart';

/// Centers content and caps its width on large screens.
class ContentWrapper extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const ContentWrapper({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Responsive.contentMaxWidth),
        child: Padding(
          padding: padding ??
              EdgeInsets.symmetric(horizontal: Responsive.hPad(context)),
          child: child,
        ),
      ),
    );
  }
}
