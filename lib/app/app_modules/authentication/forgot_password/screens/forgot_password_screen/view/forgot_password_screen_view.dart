import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ForgotPasswordScreenView extends GetView<ForgotPasswordScreenController> {
  const ForgotPasswordScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ForgotPasswordScreenController>(
      builder: (forgotPasswordScreenController) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: AppColor.appBackgroundColor,
              body: Column(
                children: [
                  SizedBox(height: screenUtils.height(context: context) / 20),
                  appAppbarWidget(
                    context: context,
                    onBackIconTapAction: () {
                      forgotPasswordScreenController.backIconTapAction();
                    },
                    screenTitle: AppStrings.resetPasswordText,
                  ),
                  Column(
                    children: [
                      SizedBox(height: screenUtils.height(context: context) / 20),
                      appTextWidget(
                        context: context,
                        text: AppStrings.resetPasswordScreenTitleText,
                        textSize: 16,
                      ),
                      SizedBox(
                        height: screenUtils.height(context: context) / 20,
                      ),
                      appUnderlinedTextFieldWidget(
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                              RegularExpression.userNameRegExp),
                        ],
                        focusNode: forgotPasswordScreenController
                            .firstnameFieldFocusNode.value,
                        controller: forgotPasswordScreenController
                            .firstnameFieldTextEditingController.value,
                        keyboardType: TextInputType.name,
                        prefixIcon: Image.asset(
                          AppIcons.userNameIcon,
                          scale: 4.5,
                        ),
                        hintText: AppStrings.signUpScreenFirstnameHintText,
                        fontFamily: AppFonts.secondaryFont,
                        hintTextFontFamily: AppFonts.secondaryFont,
                        textSize: 16,
                        context: context,
                      ).paddingSymmetric(
                          horizontal: screenUtils.width(context: context) / 20),
                      SizedBox(
                          height: screenUtils.height(context: context) / 200),
                      forgotPasswordScreenController
                          .firstnameErrorMessage.value.isNotEmpty
                          ? Container(
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.only(
                            left:
                            screenUtils.width(context: context) / 16),
                        width: screenUtils.width(context: context),
                        child: appTextWidget(
                          textColor: AppColor.errorColor,
                          context: context,
                          text: forgotPasswordScreenController
                              .firstnameErrorMessage.value,
                          fontFamily: AppFonts.secondaryFont,
                          textSize: 10,
                        ),
                      )
                          : const SizedBox.shrink
                        (),

                      SizedBox(
                        height: screenUtils.height(context: context) / 28,
                      ),
                      appUnderlinedTextFieldWidget(
                        focusNode:
                        forgotPasswordScreenController.emailFieldFocusNode.value,
                        controller: forgotPasswordScreenController
                            .emailFieldTextEditingController.value,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Container(
                          padding: EdgeInsets.only(
                              top: screenUtils.height(context: context) / 220),
                          child: Image.asset(
                            AppIcons.emailIdIcon,
                            scale: 4.5,
                          ),
                        ),
                        hintText: AppStrings.signUpScreenEmailIdHintText,
                        fontFamily: AppFonts.secondaryFont,
                        hintTextFontFamily: AppFonts.secondaryFont,
                        textSize: 16,
                        context: context,
                      ).paddingSymmetric(
                          horizontal: screenUtils.width(context: context) / 20),
                      SizedBox(
                          height: screenUtils.height(context: context) / 200),
                      forgotPasswordScreenController.emailErrorMessage.value.isNotEmpty
                          ? Container(
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.only(
                            left:
                            screenUtils.width(context: context) / 16),
                        width: screenUtils.width(context: context),
                        child: appTextWidget(
                          textColor: AppColor.errorColor,
                          context: context,
                          text: forgotPasswordScreenController
                              .emailErrorMessage.value,
                          fontFamily: AppFonts.secondaryFont,
                          textSize: 10,
                        ),
                      )
                          : const SizedBox.shrink(),
                      SizedBox(
                        height: screenUtils.height(context: context) / 20,
                      ),
                      appLoadingController.isLoading2.value
                          ? appElevatedButtonWidget(
                        width: screenUtils.width(context: context) / 1.12,
                        borderRadius: 15,
                        context: context,
                        children: [
                          appTextWidget(
                            context: context,
                            text: AppStrings.forgotPasswordScreenSendingButtonText,
                            fontFamily: AppFonts.secondaryFont,
                            fontWeight: FontWeight.w600,
                            textSize: 14,
                          ),
                          SizedBox(
                            width:
                            screenUtils.width(context: context) / 200,
                          ),
                          Transform.scale(
                            scale: 0.5,
                            child: CircularProgressIndicator(
                              color: AppColor.loaderWidgetColor,
                            ),
                          ),
                        ],
                        onPressed: () {},
                        fontFamily: AppFonts.secondaryFont,
                        textColor: AppColor.primaryTextColor,
                      )
                          : appElevatedButtonWidget(
                        width: screenUtils.width(context: context) / 1.12,
                        borderRadius: 15,
                        context: context,
                        children: [
                          appTextWidget(
                            context: context,
                            text:
                            AppStrings.forgotPasswordScreenSendButtonText,
                            fontFamily: AppFonts.secondaryFont,
                            fontWeight: FontWeight.w600,
                          ),
                          SizedBox(
                            width: screenUtils.width(context: context) /
                                50,
                          ),
                          Image.asset(
                            AppIcons.rightArrowIcon,
                            scale: 3.5,
                          ),
                        ],
                        onPressed: () {
                          forgotPasswordScreenController.sendButtonTapAction();
                        },
                        fontFamily: AppFonts.secondaryFont,
                        textColor: AppColor.primaryTextColor,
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
