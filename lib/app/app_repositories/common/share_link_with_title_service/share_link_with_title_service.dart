import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ShareLinkWithTitleService {
  ShareLinkWithTitleService._();

  static final ShareLinkWithTitleService shared = ShareLinkWithTitleService._();

  void shareLinkWithTitle({
    required String title,
    required String subTitle,
  }) async {
    SharePlus.instance.share(
      ShareParams(
        title: title,
        text: subTitle,
      ),
    );
  }
}