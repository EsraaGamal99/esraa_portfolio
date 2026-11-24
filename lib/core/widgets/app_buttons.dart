import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

enum AppButtonStyle { filled, outlined, white, glass }

class AppButton extends StatelessWidget {
  final String label;
  final dynamic icon;
  final VoidCallback onTap;
  final AppButtonStyle style;
  final bool iconAtStart;
  final double radius;

  const AppButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.style = AppButtonStyle.filled,
    this.iconAtStart = false,
    this.radius = 14,
  });

  Widget? _buildIcon(Color fg) {
    if (icon == null) return null;
    if (icon is Widget) return icon as Widget;
    if (icon is FaIconData) return FaIcon(icon as FaIconData, size: 18, color: fg);
    if (icon is IconData) return Icon(icon as IconData, size: 18, color: fg);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    late final Color bg;
    late final Color fg;
    BorderSide? border;
    switch (style) {
      case AppButtonStyle.filled:
        bg = AppColor.softLavender;
        fg = AppColor.charcoal;
        break;
      case AppButtonStyle.outlined:
        bg = Colors.transparent;
        fg = Colors.white;
        border = BorderSide(color: Colors.white.withValues(alpha: .55));
        break;
      case AppButtonStyle.white:
        bg = Colors.white;
        fg = AppColor.deepPurple;
        break;
      case AppButtonStyle.glass:
        bg = Colors.white.withValues(alpha: .18);
        fg = Colors.white;
        break;
    }

    final iconWidget = _buildIcon(fg);

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: border ?? BorderSide.none,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(radius),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (iconWidget != null && iconAtStart) ...[iconWidget, const SizedBox(width: 10)],
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.body(size: 14, color: fg, weight: FontWeight.w500),
                ),
              ),
              if (iconWidget != null && !iconAtStart) ...[const SizedBox(width: 10), iconWidget],
            ],
          ),
        ),
      ),
    );
  }
}
