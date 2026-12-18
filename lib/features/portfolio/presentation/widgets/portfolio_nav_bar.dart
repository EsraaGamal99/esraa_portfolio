import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:esraa_portfolio/core/cubit/locale/locale_cubit.dart';
import 'package:esraa_portfolio/core/extensions/locale_extensions.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';
import 'package:esraa_portfolio/core/theme/app_theme.dart';
import 'package:esraa_portfolio/core/translations/locale_keys.g.dart';
import 'package:esraa_portfolio/core/utils/responsive.dart';
import 'package:esraa_portfolio/core/widgets/app_buttons.dart';
import 'package:esraa_portfolio/core/widgets/gradient_text.dart';
import 'portfolio_section.dart';

class PortfolioNavBar extends StatelessWidget {
  final ValueChanged<PortfolioSection> onNavigate;

  const PortfolioNavBar({super.key, required this.onNavigate});

  List<(PortfolioSection, String)> get _links => [
        (PortfolioSection.home, LocaleKeys.navHome.tr()),
        (PortfolioSection.about, LocaleKeys.navAbout.tr()),
        (PortfolioSection.projects, LocaleKeys.navProjects.tr()),
        (PortfolioSection.skills, LocaleKeys.navSkills.tr()),
        (PortfolioSection.experience, LocaleKeys.navExperience.tr()),
        (PortfolioSection.contact, LocaleKeys.navContact.tr()),
      ];

  @override
  Widget build(BuildContext context) {
    context.lang; // rebuild on locale change
    final desktop = Responsive.isDesktop(context);
    final mobile = Responsive.isMobile(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          _Logo(onTap: () => onNavigate(PortfolioSection.home)),
          const Spacer(),
          if (desktop)
            for (final link in _links)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: InkWell(
                  onTap: () => onNavigate(link.$1),
                  child: Text(
                    link.$2,
                    style: AppTheme.body(
                        size: 14, color: Colors.white.withOpacity(.9)),
                  ),
                ),
              ),
          if (desktop) const SizedBox(width: 12),
          TextButton(
            onPressed: () => context.read<LocaleCubit>().toggleLocale(context),
            child: Text(
              LocaleKeys.langToggle.tr(),
              style: AppTheme.body(
                  size: 13, color: AppColor.sageMint, weight: FontWeight.w500),
            ),
          ),
          if (!mobile) ...[
            const SizedBox(width: 8),
            AppButton(
              label: LocaleKeys.letsConnect.tr(),
              icon: Icons.send_rounded,
              radius: 30,
              onTap: () => onNavigate(PortfolioSection.contact),
            ),
          ],
          if (!desktop)
            IconButton(
              icon: const Icon(Icons.menu_rounded, color: Colors.white),
              onPressed: () => _openMenu(context),
            ),
        ],
      ),
    );
  }

  void _openMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColor.heroDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            for (final link in _links)
              ListTile(
                title: Text(
                  link.$2,
                  style: AppTheme.body(size: 16, color: Colors.white),
                ),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  onNavigate(link.$1);
                },
              ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  final VoidCallback onTap;
  const _Logo({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GradientText(
            'EG',
            style: AppTheme.heading(size: 40, weight: FontWeight.w500),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                LocaleKeys.name.tr(),
                style: AppTheme.heading(size: 17, color: Colors.white),
              ),
              Text(
                LocaleKeys.flutterDeveloper.tr(),
                style: AppTheme.body(
                    size: 12, color: Colors.white.withOpacity(.7)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
