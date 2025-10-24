import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ForgotPasswordSuccessScreenView
    extends GetView<ForgotPasswordSuccessScreenController> {
  const ForgotPasswordSuccessScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ForgotPasswordSuccessScreenController>(
      builder: (forgotPasswordSuccessScreenController) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: AppColor.appBackgroundColor,
              body: Column(
                children: [
                  SizedBox(height: screenUtils.height(context: context) / 20),
                  appAppbarWidget(
                    context: context,
                    onBackIconTapAction: () {},
                    isLeadingIconVisible: false,
                    screenTitle: AppStrings.resetPasswordText,
                  ),
                  Column(
                    children: [
                      SizedBox(
                          height: screenUtils.height(context: context) / 20),
                      Image.asset(
                        AppImages.forgotPasswordSuccessScreenImage,
                        scale: 4,
                      ),
                      SizedBox(
                          height: screenUtils.height(context: context) / 20),
                      appTextWidget(
                        context: context,
                        text: "",
                        textSpans: [
                          TextSpan(
                            text: "We've just sent an email to ",
                            style: TextStyle(
                              fontFamily: AppFonts.primaryFont,
                              color: AppColor.primaryTextColor,
                              fontSize:
                                  MediaQuery.textScalerOf(context).scale(15),
                            ),
                          ),
                          TextSpan(
                            text: "${forgotPasswordSuccessScreenController.emailText} ",
                            style: TextStyle(
                              fontFamily: AppFonts.primaryFont,
                              color: AppColor.primaryTextColor,
                              fontSize:
                                  MediaQuery.textScalerOf(context).scale(15),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text:
                                "with instructions to reset your password. Please check your inbox!",
                            style: TextStyle(
                              fontFamily: AppFonts.primaryFont,
                              color: AppColor.primaryTextColor,
                              fontSize:
                                  MediaQuery.textScalerOf(context).scale(15),
                            ),
                          ),
                        ],
                      ).marginSymmetric(
                          horizontal: screenUtils.width(context: context) / 20),
                      SizedBox(height: screenUtils.height(context: context) / 20),
                      appElevatedButtonWidget2(
                        textSize: 13.5,
                        buttonWidth: screenUtils.width(context: context) / 2.3,
                        context: context,
                        buttonName: AppStrings.forgotPasswordSuccessScreenBackToLoginButtonText,
                        onPressed: () {
                          forgotPasswordSuccessScreenController.backToLoginButtonTapAction();
                        },
                      ),
                    ],
                  ),

                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
