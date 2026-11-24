import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

extension LocaleExtensions on BuildContext {

  String get lang => locale.languageCode;

  bool get isArabic => lang == 'ar';
}
