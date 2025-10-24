import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class CustomPromotionsController extends GetxController {
  InAppWebViewController? webViewController;
  String? url;

  bool isLoading = true;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      url = Get.arguments[0];
      debugPrint("Custom Promotions URL: $url");
    } else {
      debugPrint("Invalid or missing arguments");
    }
  }

  void setLoading(bool value) {
    isLoading = value;
    update();
  }


  void backIconTApAction() {
    Get.back();
  }
}