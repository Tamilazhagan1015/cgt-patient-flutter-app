import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class LoginScreenView extends GetView<LoginScreenController> {
  const LoginScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginScreenController>(
      builder: (loginScreenController) {
        return Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: AppColor.appBackgroundColor,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    Image.asset(
                      AppImages.loginScreenBackgroundImage,
                      fit: BoxFit.cover,
                      height: screenUtils.height(context: context) / 1.9,
                      width: screenUtils.width(context: context),
                    ),
                    Positioned(
                      left: screenUtils.width(context: context) / 20,
                      top: screenUtils.height(context: context) / 15,
                      child: GestureDetector(
                        onTap: () {
                          loginScreenController.backIconTapAction();
                        },
                        child: Image.asset(
                          AppIcons.leftArrowIcon,
                          scale: 4.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          bottomSheet: Container(
            height: screenUtils.height(context: context) / 1.71,
            width: screenUtils.width(context: context),
            decoration: BoxDecoration(
              color: AppColor.appBackgroundColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                children: [
                  SizedBox(
                    height: screenUtils.height(context: context) / 30,
                  ),
                  Image.asset(
                    AppLogo.appLogo,
                    scale: 35,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(
                    height: screenUtils.height(context: context) / 35,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: screenUtils.width(context: context) / 18),
                    alignment: Alignment.centerLeft,
                    width: screenUtils.width(context: context),
                    child: appTextWidget(
                      context: context,
                      text: AppStrings.loginScreenTitleText,
                      fontWeight: FontWeight.bold,
                      textSize: 22,
                      textColor: AppColor.primaryTextColor,
                    ),
                  ),
                  SizedBox(
                    height: screenUtils.height(context: context) / 50,
                  ),
                  appUnderlinedTextFieldWidget(
                    keyboardType: TextInputType.emailAddress,
                    focusNode: loginScreenController.emailFieldFocusNode.value,
                    controller: loginScreenController
                        .emailFieldTextEditingController.value,
                    prefixIcon: Container(
                      padding: EdgeInsets.only(
                          top: screenUtils.height(context: context) / 120),
                      child: Icon(Icons.mail_outline,color: const Color(0xFF8D8D8D),)
                      // Image.asset(
                      //   AppIcons.emailIdIcon,
                      //   scale: 5.5,
                      // ),
                    ),
                    hintText: AppStrings.loginScreenEmailIdHintText,
                    // contentPadding: EdgeInsets.only(top: 12),
                    fontFamily: AppFonts.secondaryFont,
                    hintTextFontFamily: AppFonts.secondaryFont,
                    textSize: 15,
                    context: context,
                  ).paddingSymmetric(
                      horizontal: screenUtils.width(context: context) / 20),
                  SizedBox(height: screenUtils.height(context: context) / 200),
                  loginScreenController.emailErrorMessage.value.isNotEmpty
                      ? Container(
                          alignment: Alignment.centerLeft,
                          padding: EdgeInsets.only(
                              left: screenUtils.width(context: context) / 16),
                          width: screenUtils.width(context: context),
                          child: appTextWidget(
                            textColor: AppColor.errorColor,
                            context: context,
                            text: loginScreenController.emailErrorMessage.value,
                            fontFamily: AppFonts.secondaryFont,
                            textSize: 10,
                          ),
                        )
                      : const SizedBox.shrink(),
                  SizedBox(
                    height: screenUtils.height(context: context) / 25,
                  ),
                  appUnderlinedTextFieldWidget(
                    focusNode:
                        loginScreenController.passwordFieldFocusNode.value,
                    controller: loginScreenController
                        .passwordFieldTextEditingController.value,
                    obscureText: loginScreenController.isPasswordVisible.value
                        ? false
                        : true,
                    suffixIcon: GestureDetector(
                      onTap: () {
                        loginScreenController.passwordEyeIconTapAction();
                      },
                      child: Container(
                        padding: EdgeInsets.only(
                            top: screenUtils.height(context: context) / 100),
                        // color: Colors.green,
                        child: Icon(
                          loginScreenController.isPasswordVisible.value
                              ? FontAwesomeIcons.eye
                              : FontAwesomeIcons.eyeSlash,
                          size: 14,
                          color: AppColor.appSecondaryBackgroundColor
                              .withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                    prefixIcon: Container(
                      padding: EdgeInsets.only(
                          top: screenUtils.height(context: context) / 120),
                      child: Image.asset(
                        AppIcons.passwordIcon,
                        scale: 5,
                      ),
                    ),
                    hintText: AppStrings.loginScreenPasswordHintText,
                    // contentPadding: EdgeInsets.only(top: 12),
                    fontFamily: AppFonts.secondaryFont,
                    hintTextFontFamily: AppFonts.secondaryFont,
                    textSize: 15,
                    context: context,
                  ).paddingSymmetric(
                      horizontal: screenUtils.width(context: context) / 20),
                  SizedBox(height: screenUtils.height(context: context) / 200),
                  loginScreenController.passwordErrorMessage.value.isNotEmpty
                      ? Container(
                          alignment: Alignment.centerLeft,
                          padding: EdgeInsets.only(
                              left: screenUtils.width(context: context) / 16),
                          width: screenUtils.width(context: context),
                          child: appTextWidget(
                            textColor: AppColor.errorColor,
                            context: context,
                            text: loginScreenController
                                .passwordErrorMessage.value,
                            fontFamily: AppFonts.secondaryFont,
                            textSize: 10,
                          ),
                        )
                      : const SizedBox.shrink(),
                  SizedBox(
                    height: screenUtils.height(context: context) / 100,
                  ),
                  GestureDetector(
                    onTap: () {
                      loginScreenController.forgotPasswordTextButtonTapAction();
                    },
                    child: Container(
                      padding: EdgeInsets.only(
                          right: screenUtils.width(context: context) / 20),
                      alignment: AlignmentDirectional.centerEnd,
                      child: appTextWidget(
                        underlineColor: AppColor.appSecondaryBackgroundColor,
                        isUnderlined: true,
                        context: context,
                        text: AppStrings.loginScreenForgotPasswordText,
                        fontWeight: FontWeight.bold,
                        textSize: 12,
                        textColor: AppColor.primaryTextColor,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: screenUtils.height(context: context) / 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      loginScreenController.rememberMeTextButtonTapAction(value: !loginScreenController.isRememberMeToggled.value);
                    },
                    child: Row(
                      children: [
                        SizedBox(
                            width: screenUtils.width(context: context) / 20),
                        Obx(
                          () {
                            return Icon(
                              loginScreenController.isRememberMeToggled.value
                                  ? Icons.check_box_rounded
                                  : Icons.check_box_outline_blank_rounded,
                              size: 19,
                              color: AppColor.appSecondaryBackgroundColor,
                            );
                          },
                        ),
                        SizedBox(
                            width: screenUtils.width(context: context) / 50),
                        appTextWidget(
                          context: context,
                          text: AppStrings.loginScreenRememberMeText,
                          fontWeight: FontWeight.bold,
                          textSize: 13,
                          textColor: AppColor.primaryTextColor,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: screenUtils.height(context: context) / 20,
                  ),
                  /*appTextWidget(
                    context: context,
                    text: "We couldn’t find an account with those credentials. Please try again.",
                    textAlign: TextAlign.center,
                    textSize: 9.5,
                    textColor: AppColor.errorColor,
                  ),*/
                  /*SizedBox(
                    height: screenUtils.height(context: context) / 30,
                  ),*/
                  SizedBox(
                    height: screenUtils.height(context: context) / 16,
                    child: appLoadingController.isLoading2.value
                        ? appElevatedButtonWidget(
                            borderRadius: 15,
                            context: context,
                            children: [
                              appTextWidget(
                                context: context,
                                text: AppStrings.loggingInText,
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
                          ).paddingSymmetric(
                            horizontal: screenUtils.width(context: context) / 8)
                        : appElevatedButtonWidget(
                            borderRadius: 15,
                            context: context,
                            children: [
                              appTextWidget(
                                context: context,
                                text: AppStrings.loginScreenLoginButtonText,
                                fontFamily: AppFonts.secondaryFont,
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(
                                width: screenUtils.width(context: context) / 50,
                              ),
                              Image.asset(
                                AppIcons.rightArrowIcon,
                                scale: 3.5,
                              ),
                            ],
                            onPressed: () {
                              loginScreenController.loginButtonTapAction(
                                  context: context);
                            },
                            fontFamily: AppFonts.secondaryFont,
                            textColor: AppColor.primaryTextColor,
                          ).paddingSymmetric(
                            horizontal:
                                screenUtils.width(context: context) / 8),
                  ),
                  SizedBox(
                    height: isIOS
                        ? screenUtils.height(context: context) / 32
                        : screenUtils.height(context: context) / 27,
                  ),
                  if(controller.isComingFromAlmostThereScreen.value == false)
                  appAuthenticationRichTextWidget(
                    context: context,
                    title:
                        AppStrings.loginScreenAuthenticationRichTextTitleText,
                    buttonName: AppStrings
                        .loginScreenAuthenticationRichTextButtonNameText,
                    onTap: () {
                      loginScreenController.signUpTextButtonTapAction();
                    },
                  ),
                  SizedBox(
                    height: isIOS
                        ? screenUtils.height(context: context) / 25
                        : screenUtils.height(context: context) / 25,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
