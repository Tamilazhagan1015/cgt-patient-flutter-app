import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class GiftCardScreenView extends GetView<GiftCardScreenController> {
  final String? url;
  final String? screenTitle;
  const GiftCardScreenView({super.key, this.screenTitle, this.url});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<GiftCardScreenController>(
      builder: (giftCardScreenController) {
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
                  giftCardScreenController.backIconTApAction();
                },
                screenTitle: screenTitle ?? AppStrings.giftCardTitleText,
              ),
              Expanded(
                child: Stack(
                  children: [
                    InAppWebView(
                      initialUrlRequest: URLRequest(
                        url: WebUri(
                         url ?? giftCardScreenController.giftCardURL,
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
                        giftCardScreenController.setLoading(true);
                      },
                      onLoadStop: (controller, url) {
                        giftCardScreenController.setLoading(false);
                      },
                      onReceivedError: (controller, request, error) {
                        giftCardScreenController.setLoading(false);
                      },
                    ),
                    if (controller.isLoading) appLoaderWidget(),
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
