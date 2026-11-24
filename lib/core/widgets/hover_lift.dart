import 'package:flutter/material.dart';

/// Lifts its child slightly on hover (web/desktop) and handles taps.
class HoverLift extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;

  const HoverLift({super.key, required this.child, this.onTap});

  @override
  State<HoverLift> createState() => _HoverLiftState();
}

class _HoverLiftState extends State<HoverLift> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.onTap == null ? MouseCursor.defer : SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, _hover ? -6 : 0, 0),
          child: widget.child,
        ),
      ),
    );
  }
}
