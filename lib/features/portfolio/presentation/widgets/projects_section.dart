import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:esraa_portfolio/core/constants/app_constants.dart';
import 'package:esraa_portfolio/core/extensions/locale_extensions.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';
import 'package:esraa_portfolio/core/theme/app_theme.dart';
import 'package:esraa_portfolio/core/translations/locale_keys.g.dart';
import 'package:esraa_portfolio/core/utils/responsive.dart';
import 'package:esraa_portfolio/core/utils/url_helper.dart';
import 'package:esraa_portfolio/core/widgets/content_wrapper.dart';
import 'package:esraa_portfolio/core/widgets/section_label.dart';
import '../../data/models/project_model.dart';
import 'project_card.dart';

class ProjectsSection extends StatelessWidget {
  final List<ProjectModel> projects;

  const ProjectsSection({super.key, required this.projects});

  @override
  Widget build(BuildContext context) {
    context.lang;
    return ContentWrapper(
      child: Padding(
        padding: const EdgeInsets.only(top: 56, bottom: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(context),
            const SizedBox(height: 28),
            LayoutBuilder(builder: (context, c) => _grid(context, c.maxWidth)),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    final titleSize =
        Responsive.value(context, mobile: 30.0, tablet: 36.0, desktop: 40.0);
    final githubButton = OutlinedButton.icon(
      onPressed: () => UrlHelper.open(AppConstants.gitHub),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColor.deepPurple,
        side: const BorderSide(color: AppColor.softLavender),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
      icon: const Icon(Icons.arrow_outward_rounded, size: 18),
      iconAlignment: IconAlignment.end,
      label: Text(LocaleKeys.moreOnGithub.tr(),
          style: AppTheme.body(size: 13, color: AppColor.deepPurple)),
    );

    final title = Text.rich(
      TextSpan(
        style: AppTheme.heading(size: titleSize),
        children: [
          TextSpan(text: LocaleKeys.thingsPre.tr()),
          TextSpan(
            text: LocaleKeys.thingsPost.tr(),
            style: AppTheme.heading(
              size: titleSize,
              color: AppColor.mauvePurple,
              style: FontStyle.italic,
            ),
          ),
        ],
      ),
    );

    if (Responsive.isMobile(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionLabel(LocaleKeys.featuredProjects.tr()),
          const SizedBox(height: 8),
          title,
          const SizedBox(height: 16),
          githubButton,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionLabel(LocaleKeys.featuredProjects.tr()),
              const SizedBox(height: 8),
              title,
            ],
          ),
        ),
        githubButton,
      ],
    );
  }

  Widget _grid(BuildContext context, double maxWidth) {
    const gap = 20.0;

    if (Responsive.isDesktop(context) && projects.length > 3) {
      final first = projects.take(3).toList();
      final rest = projects.skip(3).toList();
      final last = projects.skip(6).toList();

      return Column(
        children: [
          SizedBox(
            height: 560,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < first.length; i++) ...[
                  if (i > 0) const SizedBox(width: gap),
                  Expanded(
                      flex: i == 2 ? 11 : 10,
                      child: ProjectCard(project: first[i], height: 560)),
                ],
              ],
            ),
          ),
          const SizedBox(height: gap),
          SizedBox(
            height: 520,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < rest.length - 1; i++) ...[
                  if (i > 0) const SizedBox(width: gap),
                  Expanded(child: ProjectCard(project: rest[i], height: 520)),
                ],
              ],
            ),
          ),
          const SizedBox(height: gap),
          // SizedBox(
          //   height: 520,
          //   width: 500,
          //   child: Row(
          //     crossAxisAlignment: CrossAxisAlignment.stretch,
          //     children: [
          //       for (var i = 0; i < last.length; i++) ...[
          //         if (i > 0) const SizedBox(width: gap),
          //         Expanded(child: ProjectCard(project: last[i], height: 520)),
          //       ],
          //     ],
          //   ),
          // ),
        ],
      );
    }

    final columns = Responsive.isMobile(context) ? 1 : 2;
    final cardWidth = (maxWidth - gap * (columns - 1)) / columns;
    return Wrap(
      spacing: gap,
      runSpacing: gap,
      children: [
        for (final p in projects)
          SizedBox(
            width: cardWidth,
            child: ProjectCard(project: p, height: columns == 1 ? 540 : 530),
          ),
      ],
    );
  }
}
