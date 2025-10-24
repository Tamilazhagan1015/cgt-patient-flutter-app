import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class NoInternetScreenView extends GetView<NoInternetScreenController> {
  const NoInternetScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
     canPop: false,
      child: GetBuilder<NoInternetScreenController>(
        builder: (noInternetScreenController) {
          return Scaffold(
            resizeToAvoidBottomInset: true,
            backgroundColor: AppColor.appBackgroundColor,
            body: Center(
              child: Column(
                children: [
                  SizedBox(height: screenUtils.height(context: context) / 2.8,),
                  Icon(
                    Icons.wifi_off_rounded,
                    color: AppColor.appSecondaryBackgroundColor
                        .withValues(alpha: 0.2),
                    size: 130,
                  ),
                  SizedBox(
                    height: screenUtils.height(context: context) / 50,
                  ),
                  appTextWidget(
                    letterSpacing: 0.5,
                    context: context,
                    text: "Make sure you're connected to the internet.",
                    fontWeight: FontWeight.bold,
                    textSize: 16,
                    textColor: AppColor.appSecondaryBackgroundColor
                        .withValues(alpha: 0.2),
                  ).marginSymmetric(
                      horizontal: screenUtils.width(context: context) / 20),
                  SizedBox(height: screenUtils.height(context: context) / 6),
                  appElevatedButtonWidget(
                    context: context,
                    onPressed: () {
                      noInternetScreenController.tryAgainButtonAction();
                    },
                    children: [
                      appTextWidget(
                        letterSpacing: 0.5,
                        context: context,
                        text: "Try Again",
                        fontWeight: FontWeight.bold,
                        textSize: 14,
                        textColor: AppColor.appSecondaryBackgroundColor,
                      )
                    ],
                  ).marginSymmetric(
                      horizontal: screenUtils.width(context: context) / 3.5),
                  Spacer(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
