import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:esraa_portfolio/core/extensions/locale_extensions.dart';
import 'package:esraa_portfolio/core/extensions/navigation_extensions.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';
import 'package:esraa_portfolio/core/theme/app_theme.dart';
import 'package:esraa_portfolio/core/translations/locale_keys.g.dart';
import 'package:esraa_portfolio/core/utils/responsive.dart';
import 'package:esraa_portfolio/core/widgets/app_buttons.dart';
import 'package:esraa_portfolio/core/widgets/content_wrapper.dart';
import 'package:esraa_portfolio/core/widgets/phone_frame.dart';
import 'package:esraa_portfolio/core/widgets/section_label.dart';
import 'package:esraa_portfolio/core/widgets/tech_chip.dart';
import '../../data/models/project_model.dart';
import '../widgets/desktop_mock.dart';
import '../widgets/store_buttons.dart';

class ProjectDetailsScreen extends StatelessWidget {
  final ProjectModel project;

  const ProjectDetailsScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final desktop = Responsive.isDesktop(context);
    final fg = project.onDark ? Colors.white : AppColor.charcoal;

    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(project.type(lang).toUpperCase(), color: fg.withOpacity(.8)),
        const SizedBox(height: 12),
        Text(
          project.title(lang),
          style: AppTheme.heading(size: desktop ? 52 : 38, color: fg, height: 1.1),
        ),
        const SizedBox(height: 16),
        Text(
          project.description(lang),
          style: AppTheme.body(size: 15, color: fg.withOpacity(.9), height: 1.7),
        ),
        const SizedBox(height: 24),
        Text(
          LocaleKeys.highlights.tr(),
          style: AppTheme.body(size: 14, color: fg, weight: FontWeight.w600),
        ),
        const SizedBox(height: 10),
        for (final h in project.highlights(lang))
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.check_circle_rounded, size: 18, color: fg.withOpacity(.85)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    h,
                    style: AppTheme.body(size: 13.5, color: fg.withOpacity(.9), height: 1.55),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final t in project.tags)
              TechChip(
                label: t,
                background: project.onDark
                    ? Colors.white.withOpacity(.18)
                    : Colors.white.withOpacity(.6),
                foreground: fg,
              ),
          ],
        ),
        const SizedBox(height: 24),
        if (project.stores.isNotEmpty) ...[
          Text(
            LocaleKeys.availableOn.tr(),
            style: AppTheme.body(size: 13, color: fg.withOpacity(.8)),
          ),
          const SizedBox(height: 10),
          StoreButtons(
            stores: project.stores,
            style: project.onDark ? AppButtonStyle.white : AppButtonStyle.filled,
          ),
        ],
      ],
    );

    final media = LayoutBuilder(
      builder: (context, c) {
        if (project.isDesktop || project.isWeb) {
          return Center(
              child: DesktopMock(
           width: c.maxWidth.clamp(0.0, 520.0).toDouble(),
            desktopImage: project.images[0]
                ,
            mobileImage: project.isWeb?null:project.images[1]
                ,
          ));
        }

        final w = ((c.maxWidth - 32) / 3).clamp(90.0, 210.0).toDouble();
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (var i = 0; i < project.images.length; i++) ...[
              if (i > 0) const SizedBox(width: 16),
              Padding(
                padding: EdgeInsets.only(bottom: i == 1 ? 0 : 24),
                child: project.framedScreens
                    ? PhoneFrame(asset: project.images[i], width: w)
                    : StoreShot(asset: project.images[i], width: w),
              ),
            ],
          ],
        );
      },
    );

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: project.gradient,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: ContentWrapper(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextButton.icon(
                      onPressed: context.back,
                      icon: Icon(Icons.arrow_back_rounded, color: fg),
                      label: Text(
                        LocaleKeys.back.tr(),
                        style: AppTheme.body(size: 14, color: fg, weight: FontWeight.w500),
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (desktop)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(flex: 5, child: info),
                          const SizedBox(width: 48),
                          Expanded(flex: 6, child: SizedBox(height: 560, child: media)),
                        ],
                      )
                    else ...[
                      info,
                      const SizedBox(height: 32),
                      SizedBox(height: 460, child: media),
                    ],
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
