import 'package:url_launcher/url_launcher.dart';
import '../constants/app_constants.dart';

class UrlHelper {
  static Future<void> open(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, webOnlyWindowName: '_blank');
  }

  static Future<void> mail() => launchUrl(
        Uri(scheme: 'mailto', path: AppConstants.email),
      );

  static Future<void> openCv() async {
    final uri = Uri.base.resolve(AppConstants.cvAssetUrl);
    await launchUrl(uri, webOnlyWindowName: '_blank');
  }
}
