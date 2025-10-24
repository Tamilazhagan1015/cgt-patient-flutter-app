import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class AlleWebViewScreenController extends GetxController {
  InAppWebViewController? webViewController;
  var alleProgramURL = "https://alle.com/login/";

  bool isLoading = true;

  void setLoading(bool value) {
    isLoading = value;
    update();
  }

  void backIconTApAction() {
    Get.back();
  }
}
