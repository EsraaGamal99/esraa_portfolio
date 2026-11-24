import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:esraa_portfolio/core/extensions/locale_extensions.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';
import 'package:esraa_portfolio/core/theme/app_theme.dart';
import 'package:esraa_portfolio/core/translations/locale_keys.g.dart';
import 'package:esraa_portfolio/core/utils/responsive.dart';
import 'package:esraa_portfolio/core/widgets/content_wrapper.dart';
import 'package:esraa_portfolio/core/widgets/section_label.dart';
import '../../data/models/skill_group_model.dart';

class TechSection extends StatelessWidget {
  final List<SkillGroupModel> groups;

  const TechSection({super.key, required this.groups});

  static IconData _icon(String key) {
    switch (key) {
      case 'code':
        return Icons.code_rounded;
      case 'cloud':
        return Icons.cloud_outlined;
      case 'layers':
        return Icons.layers_outlined;
      case 'plug':
        return Icons.extension_outlined;
      default:
        return Icons.settings_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final desktop = Responsive.isDesktop(context);

    Widget group(SkillGroupModel g) => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(.07),
              ),
              child: Icon(_icon(g.icon), color: AppColor.softLavender, size: 22),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    g.title(lang),
                    style: AppTheme.body(size: 13.5, color: Colors.white, weight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  for (final item in g.items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text(
                        item,
                        style: AppTheme.body(size: 12, color: Colors.white.withOpacity(.7)),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );

    return ContentWrapper(
      child: Container(
        padding: EdgeInsets.all(desktop ? 32 : 24),
        decoration: BoxDecoration(
          color: AppColor.heroDark,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionLabel(LocaleKeys.techTitle.tr(), color: AppColor.softLavender),
            const SizedBox(height: 24),
            if (desktop)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final g in groups) Expanded(child: group(g)),
                ],
              )
            else
              Wrap(
                spacing: 32,
                runSpacing: 28,
                children: [
                  for (final g in groups)
                    SizedBox(
                      width: Responsive.isMobile(context) ? double.infinity : 300,
                      child: group(g),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
