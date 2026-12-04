import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:esraa_portfolio/core/extensions/locale_extensions.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';
import 'package:esraa_portfolio/core/theme/app_theme.dart';
import 'package:esraa_portfolio/core/translations/locale_keys.g.dart';
import 'package:esraa_portfolio/core/utils/responsive.dart';
import 'package:esraa_portfolio/core/widgets/content_wrapper.dart';

/// "About Me" card that straddles the dark hero and the light page.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    context.lang;
    final desktop = Responsive.isDesktop(context);

    final avatar = Container(
      width: 84,
      height: 84,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColor.softLavender, AppColor.mauvePurple],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.mauvePurple.withOpacity(.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Icon(Icons.person_rounded,
          color: Colors.white.withOpacity(.9), size: 42),
    );

    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(LocaleKeys.aboutTitle.tr(), style: AppTheme.heading(size: 28)),
        const SizedBox(height: 8),
        Container(width: 34, height: 2, color: AppColor.mauvePurple),
      ],
    );

    final body = Text(
      LocaleKeys.aboutText.tr(),
      style: AppTheme.body(size: 13, color: AppColor.slateGray, height: 1.8),
    );

    final quote = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.format_quote_rounded,
            size: 38, color: AppColor.mauvePurple),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LocaleKeys.aboutQuote.tr(),
                style: AppTheme.body(
                    size: 14.5, weight: FontWeight.w500, height: 1.6),
              ),
              const SizedBox(height: 8),
              const Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Icon(Icons.favorite_border_rounded,
                    size: 18, color: AppColor.mauvePurple),
              ),
            ],
          ),
        ),
      ],
    );

    final card = Container(
      padding:
          EdgeInsets.symmetric(horizontal: desktop ? 32 : 22, vertical: 26),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFAFB),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: AppColor.mauvePurple.withOpacity(.16),
            blurRadius: 30,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: desktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                avatar,
                const SizedBox(width: 22),
                SizedBox(width: 150, child: title),
                const SizedBox(width: 24),
                Expanded(flex: 5, child: body),
                const SizedBox(width: 28),
                Container(width: 1, height: 90, color: AppColor.lightGray),
                const SizedBox(width: 28),
                Expanded(flex: 3, child: quote),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [avatar, const SizedBox(width: 16), title]),
                const SizedBox(height: 18),
                body,
                const SizedBox(height: 18),
                const Divider(color: AppColor.lightGray),
                const SizedBox(height: 10),
                quote,
              ],
            ),
    );

    return Stack(
      children: [
        // dark strip behind the upper part of the card (card straddles hero / page)
        const Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 56,
          child: ColoredBox(color: AppColor.heroDark),
        ),
        ContentWrapper(child: card),
      ],
    );
  }
}
