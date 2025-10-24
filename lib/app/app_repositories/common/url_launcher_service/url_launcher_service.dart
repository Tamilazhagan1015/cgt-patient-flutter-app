import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class UrlLauncherService {
  UrlLauncherService._();

  static final UrlLauncherService urlLauncherService = UrlLauncherService._();

  void launchTargetURL({required String targetURL}) async {
    var url = Uri.parse(targetURL);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }
}