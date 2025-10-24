import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class AlleWebViewScreenView extends GetView<AlleWebViewScreenController> {
  const AlleWebViewScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AlleWebViewScreenController>(
      builder: (alleWebViewScreenController) {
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
                  alleWebViewScreenController.backIconTApAction();
                },
                screenTitle: AppStrings.alleScreenTitleText,
              ),
              Expanded(
                child: Stack(
                  children: [
                    InAppWebView(
                      initialUrlRequest: URLRequest(
                        url: WebUri(
                          alleWebViewScreenController.alleProgramURL,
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
                      alleWebViewScreenController.setLoading(true);
                    },
                    onLoadStop: (controller, url) {
                      alleWebViewScreenController.setLoading(false);
                    },
                      onReceivedError: (controller, request, error) {
                        alleWebViewScreenController.setLoading(false);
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
