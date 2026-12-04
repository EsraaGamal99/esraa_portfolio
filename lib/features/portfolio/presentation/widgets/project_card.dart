import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:esraa_portfolio/core/extensions/locale_extensions.dart';
import 'package:esraa_portfolio/core/extensions/navigation_extensions.dart';
import 'package:esraa_portfolio/core/routing/routes.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';
import 'package:esraa_portfolio/core/theme/app_theme.dart';
import 'package:esraa_portfolio/core/utils/url_helper.dart';
import 'package:esraa_portfolio/core/widgets/hover_lift.dart';
import 'package:esraa_portfolio/core/widgets/tech_chip.dart';
import '../../data/models/project_model.dart';
import 'project_media.dart';

class ProjectCard extends StatelessWidget {
  final ProjectModel project;
  final double height;

  const ProjectCard({super.key, required this.project, required this.height});

  static IconData _icon(String id) {
    switch (id) {
      case 'alfacare':
        return Icons.local_hospital_rounded;
      case 'souq':
        return Icons.shopping_cart_outlined;
      case 'ecmpp':
        return Icons.apartment_rounded;
      case 'hope':
        return Icons.directions_run_rounded;
      case 'smartfarmer':
        return Icons.eco_outlined;
      case 'inscenco':
        return Icons.business_center_outlined;
      default:
        return Icons.apps_rounded;
    }
  }

  void _open(BuildContext context) {
    if (project.isMore) return;
    context.pushNamed(Routes.projectDetailsScreen,
        arguments: {'project': project});
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final fg = project.onDark ? Colors.white : AppColor.charcoal;
    final sub = fg.withValues(alpha: .75);
    final chipBg = project.onDark
        ? Colors.white.withValues(alpha: .18)
        : Colors.white.withValues(alpha: .55);

    return HoverLift(
      onTap: project.isMore ? null : () => _open(context),
      child: Container(
        height: height,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: project.gradient,
          ),
          boxShadow: [
            BoxShadow(
              color: project.gradient.last.withValues(alpha: .35),
              blurRadius: 22,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(_icon(project.id),
                      color: AppColor.mauvePurple, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        project.title(lang),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.body(
                            size: 17, color: fg, weight: FontWeight.w600),
                      ),
                      Text(
                        project.type(lang),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.body(size: 12, color: sub),
                      ),
                    ],
                  ),
                ),
                if (project.platform(lang).isNotEmpty)
                  Text(
                    project.platform(lang),
                    style: AppTheme.body(
                        size: 11, color: sub, weight: FontWeight.w500),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            Expanded(
              child:
                  project.isMore ? SizedBox() : ProjectMedia(project: project),
            ),
            const SizedBox(height: 14),
            Text(
              project.description(lang),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.body(size: 12.5, color: fg, height: 1.55),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final t in project.tags.take(4))
                        TechChip(label: t, background: chipBg, foreground: fg),
                    ],
                  ),
                ),
                if (!project.isMore)
                  Container(
                    width: 40,
                    height: 40,
                    margin: const EdgeInsetsDirectional.only(start: 8),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      context.isArabic
                          ? Icons.arrow_back_rounded
                          : Icons.arrow_forward_rounded,
                      size: 20,
                      color: AppColor.deepPurple,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MoreLinks extends StatelessWidget {
  final ProjectModel project;
  const _MoreLinks({required this.project});

  FaIconData _icon(String label) {
    if (label.contains('iOS')) return FontAwesomeIcons.appStoreIos;
    if (label.contains('Desktop')) return FontAwesomeIcons.microsoft;
    return FontAwesomeIcons.googlePlay;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        alignment: WrapAlignment.center,
        children: [
          for (final link in project.links)
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => UrlHelper.open(link.url),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColor.softBlush,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColor.lightGray),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FaIcon(_icon(link.label),
                        size: 16, color: AppColor.mauvePurple),
                    const SizedBox(width: 8),
                    Text(
                      link.label,
                      style: AppTheme.body(size: 12.5, weight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
