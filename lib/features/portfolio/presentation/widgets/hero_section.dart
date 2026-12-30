import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:esraa_portfolio/core/extensions/locale_extensions.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';
import 'package:esraa_portfolio/core/theme/app_theme.dart';
import 'package:esraa_portfolio/core/translations/locale_keys.g.dart';
import 'package:esraa_portfolio/core/utils/responsive.dart';
import 'package:esraa_portfolio/core/utils/url_helper.dart';
import 'package:esraa_portfolio/core/widgets/app_buttons.dart';
import 'package:esraa_portfolio/core/widgets/content_wrapper.dart';
import 'package:esraa_portfolio/core/widgets/gradient_text.dart';
import 'package:esraa_portfolio/core/widgets/leaf_painter.dart';
import 'package:esraa_portfolio/core/widgets/phone_frame.dart';
import 'package:esraa_portfolio/gen/assets.gen.dart';
import '../../data/models/stat_model.dart';
import 'portfolio_nav_bar.dart';
import 'portfolio_section.dart';
import 'stats_row.dart';

class HeroSection extends StatelessWidget {
  final List<StatModel> stats;
  final ValueChanged<PortfolioSection> onNavigate;

  const HeroSection({super.key, required this.stats, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    context.lang;
    final wide = MediaQuery.sizeOf(context).width >= 900;

    return Container(
      color: AppColor.heroDark,
      child: Stack(
        children: [
          // soft purple glow behind the app screens
          PositionedDirectional(
            end: wide ? -80 : -160,
            top: wide ? 40 : 360,
            child: IgnorePointer(
              child: Container(
                width: 620,
                height: 620,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColor.mauvePurple.withOpacity(.38),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          // decorative branch
          PositionedDirectional(
            end: 0,
            bottom: 50,
            width: wide ? 230 : 150,
            height: wide ? 380 : 260,
            child: IgnorePointer(
              child: CustomPaint(
                painter: LeafPainter(
                  color: AppColor.softLavender.withOpacity(.45),
                  mirror: !context.isArabic,
                ),
              ),
            ),
          ),
          Column(
            children: [
              ContentWrapper(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: PortfolioNavBar(onNavigate: onNavigate)),
              ContentWrapper(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: wide ? _wideLayout(context) : _narrowLayout(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _wideLayout(BuildContext context) {
    return SizedBox(
      height: 600,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 44),
              child: _textBlock(context),
            ),
          ),
          Expanded(flex: 5, child: _AppsArch(height: 590)),
        ],
      ),
    );
  }

  Widget _narrowLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        _textBlock(context),
        const SizedBox(height: 28),
        Center(
            child:
                _AppsArch(height: Responsive.isMobile(context) ? 400 : 480)),
      ],
    );
  }

  Widget _textBlock(BuildContext context) {
    final nameSize =
        Responsive.value(context, mobile: 52.0, tablet: 68.0, desktop: 78.0);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.softLavender.withOpacity(.6)),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            LocaleKeys.flutterDeveloperTag.tr(),
            style: AppTheme.body(
              size: 11.5,
              color: AppColor.softLavender,
              weight: FontWeight.w500,
              letterSpacing: 1,
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          LocaleKeys.hiIm.tr(),
          style: AppTheme.heading(
              size: 44, color: AppColor.lightGray, weight: FontWeight.w500),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: GradientText(
            LocaleKeys.name.tr(),
            style: AppTheme.heading(
                size: nameSize, weight: FontWeight.w700, height: 1.1),
          ),
        ),
        const SizedBox(height: 18),
        Text.rich(
          TextSpan(
            style: AppTheme.body(
                size: 17, color: Colors.white.withOpacity(.88), height: 1.6),
            children: [
              TextSpan(text: LocaleKeys.heroIntroPre.tr()),
              _accent(LocaleKeys.heroMobile.tr(), AppColor.softLavender),
              TextSpan(text: LocaleKeys.heroSep1.tr()),
              _accent(LocaleKeys.heroWeb.tr(), AppColor.sageMint),
              TextSpan(text: LocaleKeys.heroSep2.tr()),
              _accent(LocaleKeys.heroDesktop.tr(), AppColor.sageMint),
              TextSpan(text: LocaleKeys.heroIntroPost.tr()),
            ],
          ),
        ),
        const SizedBox(height: 26),
        Wrap(
          spacing: 14,
          runSpacing: 12,
          children: [
            AppButton(
              label: LocaleKeys.exploreWork.tr(),
              icon: Icons.south_rounded,
              onTap: () => onNavigate(PortfolioSection.projects),
            ),
            AppButton(
              label: LocaleKeys.downloadCv.tr(),
              icon: Icons.download_rounded,
              style: AppButtonStyle.outlined,
              onTap: UrlHelper.openCv,
            ),
          ],
        ),
        const SizedBox(height: 34),
        StatsRow(stats: stats),
      ],
    );
  }

  TextSpan _accent(String text, Color color) => TextSpan(
        text: text,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      );
}

/// Three shipped apps standing in an arch, the front one overlapping the others.
class _AppsArch extends StatelessWidget {
  final double height;
  const _AppsArch({required this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: LayoutBuilder(
        builder: (context, c) {
          final archWidth = (height * 0.74).clamp(220.0, c.maxWidth).toDouble();
          // the side phones step slightly outside the arch when there is room
          final groupWidth =
              (archWidth * 1.16).clamp(0.0, c.maxWidth).toDouble();
          final sideWidth = groupWidth * 0.36;
          final frontWidth = groupWidth * 0.45;
          final base = height * 0.07;

          return Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                width: archWidth,
                height: height * 0.93,
                decoration: BoxDecoration(
                  color: AppColor.mauvePurple.withOpacity(.10),
                  border:
                      Border.all(color: AppColor.softLavender.withOpacity(.35)),
                  borderRadius: BorderRadius.vertical(
                      top: Radius.circular(archWidth / 2)),
                ),
              ),
              ExcludeSemantics(
                child: SizedBox(
                  width: groupWidth,
                  height: height,
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      PositionedDirectional(
                        start: 0,
                        bottom: base,
                        child: PhoneFrame(
                            asset: Assets.images.souq1.path, width: sideWidth),
                      ),
                      PositionedDirectional(
                        end: 0,
                        bottom: base,
                        child: PhoneFrame(
                            asset: Assets.images.hope1.path, width: sideWidth),
                      ),
                      Positioned(
                        bottom: base,
                        child: PhoneFrame(
                            asset: Assets.images.alfacare1.path,
                            width: frontWidth),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
