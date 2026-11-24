import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:esraa_portfolio/core/extensions/locale_extensions.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';
import 'package:esraa_portfolio/core/theme/app_theme.dart';
import 'package:esraa_portfolio/core/translations/locale_keys.g.dart';
import 'package:esraa_portfolio/core/utils/responsive.dart';
import 'package:esraa_portfolio/core/widgets/content_wrapper.dart';
import 'package:esraa_portfolio/core/widgets/section_label.dart';
import '../../data/models/experience_model.dart';

class ExperienceSection extends StatelessWidget {
  final List<ExperienceModel> experiences;

  const ExperienceSection({super.key, required this.experiences});

  static IconData _icon(String key) {
    switch (key) {
      case 'health':
        return Icons.local_hospital_outlined;
      case 'building':
        return Icons.apartment_rounded;
      default:
        return Icons.shopping_bag_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final desktop = Responsive.isDesktop(context);

    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(LocaleKeys.experienceLabel.tr()),
        const SizedBox(height: 10),
        Text(
          LocaleKeys.journeyTitle.tr(),
          style: AppTheme.heading(size: desktop ? 30 : 28, height: 1.15),
        ),
        const SizedBox(height: 12),
        Container(width: 34, height: 3, color: AppColor.mauvePurple),
      ],
    );

    Widget item(ExperienceModel e) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: e.color.withOpacity(.45),
              ),
              child: Icon(_icon(e.icon), color: AppColor.deepPurple, size: 26),
            ),
            const SizedBox(height: 12),
            Text(e.company, style: AppTheme.body(size: 16, weight: FontWeight.w600)),
            Text(
              e.role(lang),
              style: AppTheme.body(size: 13, color: AppColor.mauvePurple, weight: FontWeight.w500),
            ),
            Text(
              '${e.location(lang)}  •  ${e.period(lang)}',
              style: AppTheme.body(size: 11.5, color: AppColor.slateGray),
            ),
            const SizedBox(height: 10),
            for (final p in e.points(lang))
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 7, right: 8, left: 8),
                      child: Container(
                        width: 5,
                        height: 5,
                        decoration: const BoxDecoration(
                          color: AppColor.sageMint,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        p,
                        style: AppTheme.body(size: 12, color: AppColor.slateGray, height: 1.5),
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
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            BoxShadow(
              color: AppColor.mauvePurple.withOpacity(.12),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: desktop
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 220, child: heading),
                  const SizedBox(width: 24),
                  for (var i = 0; i < experiences.length; i++) ...[
                    Expanded(child: item(experiences[i])),
                    if (i < experiences.length - 1)
                      Padding(
                        padding: const EdgeInsets.only(top: 28),
                        child: SizedBox(
                          width: 48,
                          child: Divider(
                            color: AppColor.softLavender.withOpacity(.7),
                            thickness: 1.4,
                          ),
                        ),
                      ),
                  ],
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  heading,
                  const SizedBox(height: 28),
                  for (var i = 0; i < experiences.length; i++) ...[
                    item(experiences[i]),
                    if (i < experiences.length - 1) const SizedBox(height: 28),
                  ],
                ],
              ),
      ),
    );
  }
}
