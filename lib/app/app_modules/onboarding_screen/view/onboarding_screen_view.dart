import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:flutter/cupertino.dart';

class OnboardingScreenView extends GetView<OnboardingScreenController> {
  const OnboardingScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardingScreenController>(
      builder: (onboardingScreenController) {
        return Scaffold(
          backgroundColor: AppColor.appBackgroundColor,
          body: Column(
            children: [
              // SizedBox(height: screenUtils.height(context: context) / 25),
              Image.asset(
                AppImages.onboardingScreenBackgroundImage,
                fit: BoxFit.cover,
                height: screenUtils.height(context: context) / 1.58,
                width: screenUtils.width(context: context),
              ),
            ],
          ),
          bottomSheet: Container(
            height: screenUtils.height(context: context) / 2.55,
            width: screenUtils.width(context: context),
            decoration: BoxDecoration(
              color: AppColor.appBackgroundColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                SizedBox(height: 8),
                // CupertinoSegmentedControl<int>(
                //   selectedColor: AppColor.primaryColor,
                //   unselectedColor: AppColor.appBackgroundColor,
                //   borderColor: AppColor.primaryColor,
                //   children: const <int, Widget>{
                //     0: Padding(
                //       padding: EdgeInsets.symmetric(horizontal: 16.0),
                //       child: Text('Dev'),
                //     ),
                //     1: Padding(
                //       padding: EdgeInsets.symmetric(horizontal: 16.0),
                //       child: Text('CGT'),
                //     ),
                //   },
                //   groupValue: controller.selectedIndex,
                //   onValueChanged: (int index) {
                //     controller.toggleBaseUrl(index);
                //   },
                // ),
                SizedBox(height: 8),
                appTextWidget(
                  context: context,
                  text: AppStrings.onboardingScreenTitleText,
                  fontWeight: FontWeight.bold,
                  textSize: 18,
                ),
                SizedBox(
                  height: screenUtils.height(context: context) / 50,
                ),
                appTextWidget(
                  context: context,
                  text: AppStrings.onboardingScreenBodyText,
                  fontWeight: FontWeight.w300,
                  textSize: 14.5,
                  fontFamily: AppFonts.secondaryFont,
                  textColor: AppColor.primaryTextColor.withValues(alpha: 0.3),
                ).paddingSymmetric(
                    horizontal: screenUtils.width(context: context) / 13),
                SizedBox(
                  height: screenUtils.height(context: context) / 30,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: screenUtils.height(context: context) / 13.5,
                      width: screenUtils.width(context: context) / 2.4,
                      child: appOutlinedButtonWidget(
                        context: context,
                        buttonName:
                            AppStrings.onboardingScreenOutlinedButtonText,
                        onPressed: () {
                          onboardingScreenController.loginButtonTapAction();
                        },
                        textSize: 15,
                        fontFamily: AppFonts.secondaryFont,
                      ),
                    ),
                    SizedBox(
                      width: screenUtils.width(context: context) / 25,
                    ),
                    SizedBox(
                      height: screenUtils.height(context: context) / 13.5,
                      width: screenUtils.width(context: context) / 2.4,
                      child: appElevatedButtonWidget(
                        textColor: AppColor.primaryTextColor,
                        context: context,
                        children: [
                          appTextWidget(
                            context: context,
                            text: AppStrings.onboardingScreenElevatedButtonText,
                            fontFamily: AppFonts.secondaryFont,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                        onPressed: () {
                          onboardingScreenController.signUpButtonTapAction();
                        },
                        fontFamily: AppFonts.secondaryFont,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: screenUtils.height(context: context) / 25,
                ),
                appLoadingController.isLoading.value
                    ? Transform.scale(
                        scale: 0.5,
                        child: CircularProgressIndicator(
                          color: AppColor.appSecondaryBackgroundColor,
                        ),
                      )
                    : appTextButtonWidget(
                        borderRadius: 8,
                        context: context,
                        buttonName:
                            AppStrings.onboardingScreenContinueAsGuestText,
                        onPressed: () {
                          onboardingScreenController
                              .continueAsGuestButtonTapAction(context: context);
                        },
                        textSize: 14.5,
                        fontFamily: AppFonts.secondaryFont,
                        textColor:
                            AppColor.primaryTextColor.withValues(alpha: 0.3),
                      ).paddingSymmetric(
                        horizontal: screenUtils.width(context: context) / 5),
              ],
            ),
          ),
        );
      },
    );
  }
}
