
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../../../../../app_exports/app_exports.dart';

class CustomPromotionsView extends GetView<CustomPromotionsController> {
  const CustomPromotionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CustomPromotionsController>(
      builder: (customPromotionsController) {
        return Scaffold(
          backgroundColor: AppColor.appBackgroundColor,
          body: Column(
            children: [
              SizedBox(
                height: screenUtils.height(context: context) / 20,
              ),
              appAppbarWidget(
                context: context,
                onBackIconTapAction: () {
                  customPromotionsController.backIconTApAction();
                },
                screenTitle: AppStrings.promotionScreenTitleText,
              ),
              Expanded(
                child: Stack(
                  children: [
                    InAppWebView(
                      initialUrlRequest: URLRequest(
                        url: WebUri(
                          customPromotionsController.url ?? "",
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
                        customPromotionsController.setLoading(true);
                      },
                      onLoadStop: (controller, url) {
                        customPromotionsController.setLoading(false);
                      },
                      onReceivedError: (controller, request, error) {
                        customPromotionsController.setLoading(false);
                      },
                    ),
                    if (controller.isLoading) appLoaderWidget(backgroundColor: AppColor.appBackgroundColor),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}