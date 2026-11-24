import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TechChip extends StatelessWidget {
  final String label;
  final Color background;
  final Color foreground;

  const TechChip({
    super.key,
    required this.label,
    required this.background,
    required this.foreground,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: AppTheme.body(size: 11.5, color: foreground, weight: FontWeight.w500),
      ),
    );
  }
}
