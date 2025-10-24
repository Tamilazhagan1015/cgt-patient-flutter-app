import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class SignUpScreenView extends GetView<SignUpScreenController> {
  const SignUpScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignUpScreenController>(
      builder: (signUpScreenController) {
        return Scaffold(
          backgroundColor: AppColor.appBackgroundColor,
          body: Column(
            children: [
              SizedBox(height: screenUtils.height(context: context) / 12),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      signUpScreenController.backButtonTapAction();
                    },
                    child: Image.asset(
                      AppIcons.leftArrowIcon,
                      scale: 4.5,
                    ),
                  ),
                ],
              ).paddingSymmetric(
                  horizontal: screenUtils.width(context: context) / 20),
              Expanded(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      SizedBox(
                        height: screenUtils.height(context: context) / 25,
                      ),
                      Image.asset(
                        AppLogo.appLogo,
                        scale: 32,
                        fit: BoxFit.cover,
                      ),
                      SizedBox(
                        height: screenUtils.height(context: context) / 25,
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal:
                                screenUtils.width(context: context) / 18),
                        alignment: Alignment.centerLeft,
                        width: screenUtils.width(context: context),
                        child: appTextWidget(
                          context: context,
                          text: AppStrings.signUpScreenTitleText,
                          fontWeight: FontWeight.bold,
                          textSize: 25,
                          textColor: AppColor.primaryTextColor,
                        ),
                      ),
                      SizedBox(
                        height: screenUtils.height(context: context) / 30,
                      ),
                      appUnderlinedTextFieldWidget(
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                              RegularExpression.userNameRegExp),
                        ],
                        focusNode: signUpScreenController
                            .firstnameFieldFocusNode.value,
                        controller: signUpScreenController
                            .firstnameFieldTextEditingController.value,
                        keyboardType: TextInputType.name,
                        textCapitalization: TextCapitalization.words,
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
                      signUpScreenController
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
                                text: signUpScreenController
                                    .firstnameErrorMessage.value,
                                fontFamily: AppFonts.secondaryFont,
                                textSize: 10,
                              ),
                            )
                          : const SizedBox.shrink(),
                      SizedBox(
                        height: screenUtils.height(context: context) / 28,
                      ),
                      appUnderlinedTextFieldWidget(
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                              RegularExpression.userNameRegExp),
                        ],
                        focusNode:
                            signUpScreenController.lastnameFieldFocusNode.value,
                        controller: signUpScreenController
                            .lastnameFieldTextEditingController.value,
                          
                        keyboardType: TextInputType.name,
                        textCapitalization: TextCapitalization.words,
                        prefixIcon: Image.asset(
                          AppIcons.userNameIcon,
                          scale: 4.5,
                        ),
                        hintText: AppStrings.signUpScreenLastnameHintText,
                        fontFamily: AppFonts.secondaryFont,
                        hintTextFontFamily: AppFonts.secondaryFont,
                        textSize: 16,
                        context: context,
                      ).paddingSymmetric(
                          horizontal: screenUtils.width(context: context) / 20),
                      SizedBox(
                          height: screenUtils.height(context: context) / 200),
                      signUpScreenController
                              .lastnameErrorMessage.value.isNotEmpty
                          ? Container(
                              alignment: Alignment.centerLeft,
                              padding: EdgeInsets.only(
                                  left:
                                      screenUtils.width(context: context) / 16),
                              width: screenUtils.width(context: context),
                              child: appTextWidget(
                                textColor: AppColor.errorColor,
                                context: context,
                                text: signUpScreenController
                                    .lastnameErrorMessage.value,
                                fontFamily: AppFonts.secondaryFont,
                                textSize: 10,
                              ),
                            )
                          : const SizedBox.shrink(),
                      SizedBox(
                        height: screenUtils.height(context: context) / 28,
                      ),
                      appUnderlinedTextFieldWidget(
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        focusNode: signUpScreenController
                            .phoneNumberFieldFocusNode.value,
                        controller: signUpScreenController
                            .phoneNumberFieldTextEditingController.value,
                        keyboardType: TextInputType.number,
                        prefixIcon: Image.asset(
                          AppIcons.phoneNumberIcon,
                          scale: 3.8,
                        ),
                        hintText: AppStrings.signUpScreenPhoneNumberHintText,
                        fontFamily: AppFonts.secondaryFont,
                        hintTextFontFamily: AppFonts.secondaryFont,
                        textSize: 16,
                        context: context,
                      ).paddingSymmetric(
                          horizontal: screenUtils.width(context: context) / 20),
                      SizedBox(
                          height: screenUtils.height(context: context) / 200),
                      signUpScreenController
                              .phoneNumberErrorMessage.value.isNotEmpty
                          ? Container(
                              alignment: Alignment.centerLeft,
                              padding: EdgeInsets.only(
                                  left:
                                      screenUtils.width(context: context) / 16),
                              width: screenUtils.width(context: context),
                              child: appTextWidget(
                                textColor: AppColor.errorColor,
                                context: context,
                                text: signUpScreenController
                                    .phoneNumberErrorMessage.value,
                                fontFamily: AppFonts.secondaryFont,
                                textSize: 10,
                              ),
                            )
                          : const SizedBox.shrink(),
                      SizedBox(
                        height: screenUtils.height(context: context) / 28,
                      ),
                      appUnderlinedTextFieldWidget(
                        focusNode:
                            signUpScreenController.emailFieldFocusNode.value,
                        controller: signUpScreenController
                            .emailFieldTextEditingController.value,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Container(
                          padding: EdgeInsets.only(
                              top: screenUtils.height(context: context) / 220),
                          child: Icon(Icons.mail_outline,color: const Color(0xFF8D8D8D),)
                          // Image.asset(
                          //   AppIcons.emailIdIcon,
                          //   scale: 4.5,
                          // ),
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
                      signUpScreenController.emailErrorMessage.value.isNotEmpty
                          ? Container(
                              alignment: Alignment.centerLeft,
                              padding: EdgeInsets.only(
                                  left:
                                      screenUtils.width(context: context) / 16),
                              width: screenUtils.width(context: context),
                              child: appTextWidget(
                                textColor: AppColor.errorColor,
                                context: context,
                                text: signUpScreenController
                                    .emailErrorMessage.value,
                                fontFamily: AppFonts.secondaryFont,
                                textSize: 10,
                              ),
                            )
                          : const SizedBox.shrink(),
                      SizedBox(
                        height: screenUtils.height(context: context) / 28,
                      ),
                      appUnderlinedTextFieldWidget(
                        focusNode:
                            signUpScreenController.referralFieldFocusNode.value,
                        controller: signUpScreenController
                            .referralFieldTextEditingController.value,
                        prefixIcon: Container(
                          padding: EdgeInsets.only(
                              top: screenUtils.height(context: context) / 220),
                          child: Image.asset(
                            AppIcons.referralIcon,
                            scale: 4,
                          ),
                        ),
                        hintText: AppStrings.signUpScreenReferralCodeHintText,
                        fontFamily: AppFonts.secondaryFont,
                        hintTextFontFamily: AppFonts.secondaryFont,
                        textSize: 16,
                        context: context,
                      ).paddingSymmetric(
                          horizontal: screenUtils.width(context: context) / 20),
                      SizedBox(
                        height: screenUtils.height(context: context) / 28,
                      ),
                      appUnderlinedTextFieldWidget(
                        focusNode:
                            signUpScreenController.passwordFieldFocusNode.value,
                        controller: signUpScreenController
                            .passwordFieldTextEditingController.value,
                        prefixIcon: Container(
                          padding: EdgeInsets.only(
                              top: screenUtils.height(context: context) / 220),
                          child: Image.asset(
                            AppIcons.passwordIcon,
                            scale: 4.2,
                          ),
                        ),
                        obscureText:
                            signUpScreenController.isPasswordVisible.value
                                ? false
                                : true,
                        suffixIcon: GestureDetector(
                          onTap: () {
                            signUpScreenController.passwordEyeIconTapAction();
                          },
                          child: Container(
                            padding: EdgeInsets.only(
                                top:
                                    screenUtils.height(context: context) / 100),
                            // color: Colors.green,
                            child: Icon(
                              signUpScreenController.isPasswordVisible.value
                                  ? FontAwesomeIcons.eye
                                  : FontAwesomeIcons.eyeSlash,
                              size: 16,
                              color: AppColor.appSecondaryBackgroundColor
                                  .withValues(alpha: 0.6),
                            ),
                          ),
                        ),
                        hintText: AppStrings.signUpScreenPasswordHintText,
                        fontFamily: AppFonts.secondaryFont,
                        hintTextFontFamily: AppFonts.secondaryFont,
                        textSize: 16,
                        context: context,
                      ).paddingSymmetric(
                          horizontal: screenUtils.width(context: context) / 20),
                      SizedBox(
                          height: screenUtils.height(context: context) / 200),
                      signUpScreenController
                              .passwordErrorMessage.value.isNotEmpty
                          ? Container(
                              alignment: Alignment.centerLeft,
                              padding: EdgeInsets.only(
                                  left:
                                      screenUtils.width(context: context) / 16),
                              width: screenUtils.width(context: context),
                              child: appTextWidget(
                                textColor: AppColor.errorColor,
                                context: context,
                                text: signUpScreenController
                                    .passwordErrorMessage.value,
                                fontFamily: AppFonts.secondaryFont,
                                textSize: 10,
                              ),
                            )
                          : const SizedBox.shrink(),
                      SizedBox(
                        height: screenUtils.height(context: context) / 28,
                      ),
                      appUnderlinedTextFieldWidget(
                        focusNode: signUpScreenController
                            .confirmPasswordFieldFocusNode.value,
                        controller: signUpScreenController
                            .confirmPasswordFieldTextEditingController.value,
                        obscureText: signUpScreenController
                                .isConfirmPasswordVisible.value
                            ? false
                            : true,
                        suffixIcon: GestureDetector(
                          onTap: () {
                            signUpScreenController
                                .confirmPasswordEyeIconTapAction();
                          },
                          child: Container(
                            padding: EdgeInsets.only(
                                top:
                                    screenUtils.height(context: context) / 100),
                            // color: Colors.green,
                            child: Icon(
                              signUpScreenController
                                      .isConfirmPasswordVisible.value
                                  ? FontAwesomeIcons.eye
                                  : FontAwesomeIcons.eyeSlash,
                              size: 16,
                              color: AppColor.appSecondaryBackgroundColor
                                  .withValues(alpha: 0.6),
                            ),
                          ),
                        ),
                        prefixIcon: Container(
                          padding: EdgeInsets.only(
                              top: screenUtils.height(context: context) / 220),
                          child: Image.asset(
                            AppIcons.passwordIcon,
                            scale: 4.2,
                          ),
                        ),
                        hintText:
                            AppStrings.signUpScreenConfirmPasswordHintText,
                        fontFamily: AppFonts.secondaryFont,
                        hintTextFontFamily: AppFonts.secondaryFont,
                        textSize: 16,
                        context: context,
                      ).paddingSymmetric(
                          horizontal: screenUtils.width(context: context) / 20),
                      SizedBox(
                          height: screenUtils.height(context: context) / 200),
                      signUpScreenController
                              .confirmPasswordErrorMessage.value.isNotEmpty
                          ? Container(
                              alignment: Alignment.centerLeft,
                              padding: EdgeInsets.only(
                                  left:
                                      screenUtils.width(context: context) / 16),
                              width: screenUtils.width(context: context),
                              child: appTextWidget(
                                textColor: AppColor.errorColor,
                                context: context,
                                text: signUpScreenController
                                    .confirmPasswordErrorMessage.value,
                                fontFamily: AppFonts.secondaryFont,
                                textSize: 10,
                              ),
                            )
                          : const SizedBox.shrink(),
                      SizedBox(
                        height: screenUtils.height(context: context) / 23,
                      ),
                      SizedBox(
                        height: screenUtils.height(context: context) / 16,
                        child: appLoadingController.isLoading.value
                            ? appElevatedButtonWidget(
                                borderRadius: 15,
                                context: context,
                                children: [
                                  appTextWidget(
                                    context: context,
                                    text: AppStrings.signingUpText,
                                    fontFamily: AppFonts.secondaryFont,
                                    fontWeight: FontWeight.w600,
                                    textSize: 14,
                                  ),
                                  SizedBox(
                                    width: screenUtils.width(context: context) /
                                        200,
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
                                horizontal:
                                    screenUtils.width(context: context) / 8)
                            : appElevatedButtonWidget(
                                borderRadius: 15,
                                context: context,
                                children: [
                                  appTextWidget(
                                    context: context,
                                    text:
                                        AppStrings.signUpScreenSignUpButtonText,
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
                                  signUpScreenController.signUpButtonTapAction(
                                      context: context);
                                },
                                fontFamily: AppFonts.secondaryFont,
                                textColor: AppColor.primaryTextColor,
                              ).paddingSymmetric(
                                horizontal:
                                    screenUtils.width(context: context) / 8),
                      ),
                      SizedBox(
                        height: screenUtils.height(context: context) / 25,
                      ),
                      if (controller.isComingFromAlmostThereScreen.value ==
                          false)
                        appAuthenticationRichTextWidget(
                          context: context,
                          title: AppStrings
                              .signUpScreenAuthenticationRichTextTitleText,
                          buttonName: AppStrings
                              .signUpScreenAuthenticationRichTextButtonNameText,
                          onTap: () {
                            signUpScreenController.loginTextButtonTapAction();
                          },
                        ),
                      SizedBox(
                        height: isIOS
                            ? screenUtils.height(context: context) / 25
                            : screenUtils.height(context: context) / 20,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
