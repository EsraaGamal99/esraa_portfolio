import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:esraa_portfolio/core/translations/locale_keys.g.dart';
import 'package:esraa_portfolio/core/utils/url_helper.dart';
import 'package:esraa_portfolio/core/widgets/app_buttons.dart';

class StoreButtons extends StatelessWidget {
  final Map<String, String> stores;
  final AppButtonStyle style;

  const StoreButtons({
    super.key,
    required this.stores,
    this.style = AppButtonStyle.filled,
  });

  static const _order = ['play', 'appStore', 'microsoft', 'web'];

  String _label(String key) {
    switch (key) {
      case 'play':
        return LocaleKeys.storePlay.tr();
      case 'appStore':
        return LocaleKeys.storeApple.tr();
      case 'web':
        return LocaleKeys.storeWeb.tr();
      default:
        return LocaleKeys.storeMicrosoft.tr();
    }
  }

  FaIconData _icon(String key) {
    switch (key) {
      case 'play':
        return FontAwesomeIcons.googlePlay;
      case 'appStore':
        return FontAwesomeIcons.appStoreIos;
      case 'web':
        return FontAwesomeIcons.webflow;
      default:
        return FontAwesomeIcons.microsoft;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final key in _order)
          if (stores.containsKey(key))
            AppButton(
              label: _label(key),
              icon: _icon(key),
              iconAtStart: true,
              style: style,
              onTap: () => UrlHelper.open(stores[key]!),
            ),
      ],
    );
  }
}
