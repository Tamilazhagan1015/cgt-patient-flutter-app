import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class GiftCardScreenController extends GetxController {
  InAppWebViewController? webViewController;
  // late String skincareBundlesURL;

  var giftCardURL = "https://cgt-aesthetics.myshopify.com/collections/frontpage/products/cgt-aesthetics-gift-card";

  bool isLoading = true;

  void setLoading(bool value) {
    isLoading = value;
    update();
  }

  void backIconTApAction() {
    Get.back();
  }
}
