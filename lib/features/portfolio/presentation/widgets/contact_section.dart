import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:esraa_portfolio/core/constants/app_constants.dart';
import 'package:esraa_portfolio/core/extensions/locale_extensions.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';
import 'package:esraa_portfolio/core/theme/app_theme.dart';
import 'package:esraa_portfolio/core/translations/locale_keys.g.dart';
import 'package:esraa_portfolio/core/utils/responsive.dart';
import 'package:esraa_portfolio/core/utils/url_helper.dart';
import 'package:esraa_portfolio/core/widgets/app_buttons.dart';
import 'package:esraa_portfolio/core/widgets/content_wrapper.dart';
import 'package:esraa_portfolio/core/widgets/leaf_painter.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    context.lang;
    final desktop = Responsive.isDesktop(context);

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocaleKeys.contactLabel.tr(),
          style: AppTheme.body(size: 11.5, color: Colors.white.withValues(alpha: .8), letterSpacing: 1.2),
        ),
        const SizedBox(height: 8),
        Text(
          LocaleKeys.haveProject.tr(),
          style: AppTheme.heading(size: desktop ? 34 : 30, color: Colors.white, height: 1.15),
        ),
        const SizedBox(height: 10),
        Text(
          LocaleKeys.alwaysOpen.tr(),
          style: AppTheme.body(size: 13, color: Colors.white.withValues(alpha: .85), height: 1.6),
        ),
      ],
    );

    final links = Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        AppButton(
          label: LocaleKeys.linkedin.tr(),
          icon: FontAwesomeIcons.linkedinIn,
          iconAtStart: true,
          style: AppButtonStyle.glass,
          onTap: () => UrlHelper.open(AppConstants.linkedIn),
        ),
        AppButton(
          label: LocaleKeys.github.tr(),
          icon: FontAwesomeIcons.github,
          iconAtStart: true,
          style: AppButtonStyle.glass,
          onTap: () => UrlHelper.open(AppConstants.gitHub),
        ),
        AppButton(
          label: LocaleKeys.emailMe.tr(),
          icon: Icons.mail_outline_rounded,
          iconAtStart: true,
          style: AppButtonStyle.glass,
          onTap: UrlHelper.mail,
        ),
        AppButton(
          label: LocaleKeys.downloadCv.tr(),
          icon: Icons.download_rounded,
          iconAtStart: true,
          style: AppButtonStyle.glass,
          onTap: UrlHelper.openCv,
        ),
      ],
    );

    final connect = AppButton(
      label: LocaleKeys.letsConnect.tr(),
      icon: Icons.send_rounded,
      style: AppButtonStyle.white,
      radius: 30,
      onTap: UrlHelper.mail,
    );

    return ContentWrapper(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFB98BC1), AppColor.mauvePurple],
            ),
          ),
          child: Stack(
            children: [
              PositionedDirectional(
                start: -10,
                bottom: -20,
                width: 150,
                height: 170,
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: LeafPainter(color: Colors.white.withValues(alpha: .35)),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: desktop ? 48 : 24,
                  vertical: desktop ? 40 : 32,
                ),
                child: desktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(width: 90),
                          Expanded(flex: 4, child: text),
                          const SizedBox(width: 24),
                          Expanded(flex: 5, child: links),
                          const SizedBox(width: 24),
                          connect,
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          text,
                          const SizedBox(height: 24),
                          links,
                          const SizedBox(height: 24),
                          connect,
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
