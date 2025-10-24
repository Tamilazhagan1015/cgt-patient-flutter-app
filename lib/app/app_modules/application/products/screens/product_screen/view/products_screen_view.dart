import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import '../controller/products_screen_controller.dart';

class ProductsScreenView extends GetView<ProductsScreenController> {
  const ProductsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductsScreenController>(
      init: ProductsScreenController(),
      builder: (productsScreenController) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) return;

            if (productsScreenController.webViewController != null &&
                await productsScreenController.webViewController!.canGoBack()) {
              await productsScreenController.webViewController!.goBack();
            } else {
              Get.back(result: result);
            }
          },
          child: Scaffold(
            backgroundColor: AppColor.appBackgroundColor,
            body: Column(
              children: [
                SizedBox(
                  height: screenUtils.height(context: context) / 20,
                ),
                appAppbarWidget(
                  isLeadingIconVisible: false,
                  context: context,
                  onBackIconTapAction: () {
                    productsScreenController.backIconTapAction();
                  },
                  screenTitle: AppStrings.productsText,
                ),
                Expanded(
                  child: Stack(
                    children: [
                      InAppWebView(
                        initialUrlRequest: URLRequest(
                          url: WebUri(
                            productsScreenController.aspireProgramURL,
                          ),
                        ),
                        initialSettings: InAppWebViewSettings(
                          javaScriptEnabled: true,
                          mediaPlaybackRequiresUserGesture: false,
                        ),
                        onWebViewCreated: (controller) {
                          this.controller.webViewController = controller;
                        },
                        onLoadStart: (controller, url) {
                          productsScreenController.setLoading(true);
                        },
                        onLoadStop: (controller, url) {
                          productsScreenController.setLoading(false);
                        },
                        onLoadError: (controller, url, code, message) {
                          productsScreenController.setLoading(false);
                        },
                      ),
                      if (controller.isLoading)
                        appLoaderWidget(
                            backgroundColor: AppColor.appBackgroundColor),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
