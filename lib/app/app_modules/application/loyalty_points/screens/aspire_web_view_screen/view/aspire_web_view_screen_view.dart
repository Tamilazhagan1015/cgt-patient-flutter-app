import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class AspireWebViewScreenView extends GetView<AspireWebViewScreenController> {
  const AspireWebViewScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AspireWebViewScreenController>(
      builder: (aspireWebViewScreenController) {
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
                  aspireWebViewScreenController.backIconTApAction();
                },
                screenTitle: AppStrings.aspireScreenTitleText,
              ),
              Expanded(
                child: Stack(
                  children: [
                    InAppWebView(
                      initialUrlRequest: URLRequest(
                        url: WebUri(
                          aspireWebViewScreenController.aspireProgramURL,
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
                      aspireWebViewScreenController.setLoading(true);
                    },
                    onLoadStop: (controller, url) {
                      aspireWebViewScreenController.setLoading(false);
                    },
                      onReceivedError: (controller, request, error) {
                        aspireWebViewScreenController.setLoading(false);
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
