import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class ProductsScreenController extends GetxController {
  InAppWebViewController? webViewController;
  var aspireProgramURL =
      "https://cgtaesthetics.brilliantconnections.com/home?lang=en_US/";

  bool isLoading = true;

  void setLoading(bool value) {
    isLoading = value;
    update();
  }

  void backIconTapAction() {
    Get.back();
  }
}
