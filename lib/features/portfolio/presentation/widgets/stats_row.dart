import 'package:flutter/material.dart';
import 'package:esraa_portfolio/core/extensions/locale_extensions.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';
import 'package:esraa_portfolio/core/theme/app_theme.dart';
import '../../data/models/stat_model.dart';

class StatsRow extends StatelessWidget {
  final List<StatModel> stats;

  const StatsRow({super.key, required this.stats});

  static IconData _icon(String key) {
    switch (key) {
      case 'experience':
        return Icons.workspace_premium_outlined;
      case 'apps':
        return Icons.apps_rounded;
      case 'devices':
        return Icons.devices_rounded;
      default:
        return Icons.rocket_launch_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    return Wrap(
      spacing: 36,
      runSpacing: 18,
      children: [
        for (final s in stats)
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(_icon(s.icon), color: AppColor.softLavender, size: 26),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    s.value(lang),
                    style: AppTheme.body(size: 16, color: Colors.white, weight: FontWeight.w600),
                  ),
                  Text(
                    s.label(lang),
                    style: AppTheme.body(size: 12, color: Colors.white.withOpacity(.65)),
                  ),
                ],
              ),
            ],
          ),
      ],
    );
  }
}
