import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:esraa_portfolio/core/extensions/locale_extensions.dart';
import 'package:esraa_portfolio/core/theme/app_colors.dart';
import 'package:esraa_portfolio/core/theme/app_theme.dart';
import 'package:esraa_portfolio/core/translations/locale_keys.g.dart';
import 'package:esraa_portfolio/core/utils/responsive.dart';
import 'package:esraa_portfolio/core/widgets/content_wrapper.dart';

class FooterSection extends StatelessWidget {
  final VoidCallback onBackToTop;

  const FooterSection({super.key, required this.onBackToTop});

  @override
  Widget build(BuildContext context) {
    context.lang;
    final mobile = Responsive.isMobile(context);
    final style = AppTheme.body(size: 12, color: Colors.white.withOpacity(.7));

    final rights = Text(LocaleKeys.footerRights.tr(), style: style);
    final built = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('${LocaleKeys.builtWith.tr()} ', style: style),
        const Icon(Icons.favorite_rounded,
            size: 14, color: AppColor.softLavender),
        const SizedBox(width: 6),
        const Icon(Icons.flutter_dash, size: 18, color: AppColor.sageMint),
        const SizedBox(width: 4),
        Text('Flutter', style: style),
      ],
    );
    final top = InkWell(
      onTap: onBackToTop,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(.1),
        ),
        child: const Icon(Icons.arrow_upward_rounded,
            size: 18, color: Colors.white),
      ),
    );

    return Container(
      //margin: const EdgeInsets.only(top: 24),
      color: AppColor.heroDark,
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: ContentWrapper(
        child: mobile
            ? Column(
                children: [
                  rights,
                  const SizedBox(height: 10),
                  built,
                  const SizedBox(height: 12),
                  top,
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [rights, built, top],
              ),
      ),
    );
  }
}
