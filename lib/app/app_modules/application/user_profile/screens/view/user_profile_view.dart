import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class UserProfileView extends GetView<UserProfileController> {
  const UserProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserProfileController>(
      builder: (userProfileController) {
        return PopScope(
          canPop: false,
          child: Stack(
            children: [
              Scaffold(
                backgroundColor: AppColor.appBackgroundColor,
                body: Column(
                  children: [
                    SizedBox(height: screenUtils.height(context: context) / 20),
                    appAppbarWidget(
                      context: context,
                      onBackIconTapAction: () {
                        userProfileController.backIconTapAction();
                      },
                      screenTitle: AppStrings.userProfileText,
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        controller: userProfileController
                            .userProfileScrollController.value,
                        physics: BouncingScrollPhysics(),
                        child: Column(
                          children: [
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 25),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal:
                                      screenUtils.width(context: context) / 20),
                              width: screenUtils.width(context: context),
                              // color: Colors.green,
                              child: appTextWidget(
                                textAlign: TextAlign.left,
                                context: context,
                                text: AppStrings.generalInformationText,
                                fontWeight: FontWeight.bold,
                                textSize: 18,
                              ),
                            ),
                            SizedBox(
                              height: screenUtils.height(context: context) / 35,
                            ),
                            appUnderlinedTextFieldWidget(
                              readOnly: true,
                              key:
                                  userProfileController.firstnameFieldKey.value,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(50),
                                FilteringTextInputFormatter.allow(
                                    RegularExpression.userNameRegExp),
                              ],
                              focusNode: userProfileController
                                  .firstnameFieldFocusNode.value,
                              controller: userProfileController
                                  .firstnameFieldTextEditingController.value,
                              keyboardType: TextInputType.name,
                              textCapitalization: TextCapitalization.words,
                              prefixIcon: Image.asset(
                                AppIcons.userNameIcon,
                                scale: 4.5,
                              ),
                              hintText:
                                  AppStrings.signUpScreenFirstnameHintText,
                              fontFamily: AppFonts.secondaryFont,
                              hintTextFontFamily: AppFonts.secondaryFont,
                              textSize: 16,
                              context: context,
                            ).paddingSymmetric(
                                horizontal:
                                    screenUtils.width(context: context) / 20),
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 200),
                            userProfileController
                                    .firstnameErrorMessage.value.isNotEmpty
                                ? Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(
                                        left: screenUtils.width(
                                                context: context) /
                                            16),
                                    width: screenUtils.width(context: context),
                                    child: appTextWidget(
                                      textColor: AppColor.errorColor,
                                      context: context,
                                      text: userProfileController
                                          .firstnameErrorMessage.value,
                                      fontFamily: AppFonts.secondaryFont,
                                      textSize: 10,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            SizedBox(
                              height: screenUtils.height(context: context) / 23,
                            ),
                            appUnderlinedTextFieldWidget(
                              readOnly: true,
                              key: userProfileController.lastnameFieldKey.value,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(50),
                                FilteringTextInputFormatter.allow(
                                    RegularExpression.userNameRegExp),
                              ],
                              focusNode: userProfileController
                                  .lastnameFieldFocusNode.value,
                              controller: userProfileController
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
                                horizontal:
                                    screenUtils.width(context: context) / 20),
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 200),
                            userProfileController
                                    .lastnameErrorMessage.value.isNotEmpty
                                ? Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(
                                        left: screenUtils.width(
                                                context: context) /
                                            16),
                                    width: screenUtils.width(context: context),
                                    child: appTextWidget(
                                      textColor: AppColor.errorColor,
                                      context: context,
                                      text: userProfileController
                                          .lastnameErrorMessage.value,
                                      fontFamily: AppFonts.secondaryFont,
                                      textSize: 10,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            SizedBox(
                              height: screenUtils.height(context: context) / 23,
                            ),
                            appUnderlinedTextFieldWidget(
                              key: userProfileController.genderFieldKey.value,
                              onTap: () {
                                userProfileController
                                    .genderDropDownFieldTapAction(
                                        context: context);
                              },
                              readOnly: true,
                              focusNode: userProfileController
                                  .genderFieldFocusNode.value,
                              controller: userProfileController
                                  .genderFieldTextEditingController.value,
                              keyboardType: TextInputType.name,
                              prefixIcon: Image.asset(
                                AppIcons.genderIcon,
                                scale: 4,
                              ),
                              suffixIcon: Image.asset(
                                AppIcons.dropDownIcon,
                                scale: 4,
                              ),
                              hintText:
                                  AppStrings.userProfileScreenGenderHintText,
                              fontFamily: AppFonts.secondaryFont,
                              hintTextFontFamily: AppFonts.secondaryFont,
                              textSize: 16,
                              context: context,
                            ).paddingSymmetric(
                                horizontal:
                                    screenUtils.width(context: context) / 20),
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 200),
                            userProfileController
                                    .genderErrorMessage.value.isNotEmpty
                                ? Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(
                                        left: screenUtils.width(
                                                context: context) /
                                            16),
                                    width: screenUtils.width(context: context),
                                    child: appTextWidget(
                                      textColor: AppColor.errorColor,
                                      context: context,
                                      text: userProfileController
                                          .genderErrorMessage.value,
                                      fontFamily: AppFonts.secondaryFont,
                                      textSize: 10,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            SizedBox(
                              height: screenUtils.height(context: context) / 23,
                            ),
                            appUnderlinedTextFieldWidget(
                              key: userProfileController.dobFieldKey.value,
                              onTap: () {
                                userProfileController.dobIconFieldTapAction(
                                    context: context);
                              },
                              readOnly: true,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegularExpression.userNameRegExp),
                              ],
                              focusNode:
                                  userProfileController.dobFieldFocusNode.value,
                              controller: userProfileController
                                  .dobFieldTextEditingController.value,
                              keyboardType: TextInputType.datetime,
                              prefixIcon: Image.asset(
                                AppIcons.dobIcon,
                                scale: 4,
                              ),
                              suffixIcon: Image.asset(
                                AppIcons.calendarIcon,
                                scale: 4.5,
                              ),
                              hintText: AppStrings.userProfileScreenDOBHintText,
                              fontFamily: AppFonts.secondaryFont,
                              hintTextFontFamily: AppFonts.secondaryFont,
                              textSize: 16,
                              context: context,
                            ).paddingSymmetric(
                                horizontal:
                                    screenUtils.width(context: context) / 20),
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 200),
                            userProfileController
                                    .dobErrorMessage.value.isNotEmpty
                                ? Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(
                                        left: screenUtils.width(
                                                context: context) /
                                            16),
                                    width: screenUtils.width(context: context),
                                    child: appTextWidget(
                                      textColor: AppColor.errorColor,
                                      context: context,
                                      text: userProfileController
                                          .dobErrorMessage.value,
                                      fontFamily: AppFonts.secondaryFont,
                                      textSize: 10,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            SizedBox(
                              height: screenUtils.height(context: context) / 23,
                            ),
                            appUnderlinedTextFieldWidget(
                              key: userProfileController.emailFieldKey.value,
                              focusNode: userProfileController
                                  .emailFieldFocusNode.value,
                              controller: userProfileController
                                  .emailFieldTextEditingController.value,
                              keyboardType: TextInputType.emailAddress,
                              prefixIcon: Container(
                                  padding: EdgeInsets.only(
                                      top:
                                          screenUtils.height(context: context) /
                                              220),
                                  child: Icon(
                                    Icons.mail_outline,
                                    color: const Color(0xFF8D8D8D),
                                  )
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
                                horizontal:
                                    screenUtils.width(context: context) / 20),
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 200),
                            userProfileController
                                    .emailErrorMessage.value.isNotEmpty
                                ? Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(
                                        left: screenUtils.width(
                                                context: context) /
                                            16),
                                    width: screenUtils.width(context: context),
                                    child: appTextWidget(
                                      textColor: AppColor.errorColor,
                                      context: context,
                                      text: userProfileController
                                          .emailErrorMessage.value,
                                      fontFamily: AppFonts.secondaryFont,
                                      textSize: 10,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            SizedBox(
                              height: screenUtils.height(context: context) / 23,
                            ),
                            appUnderlinedTextFieldWidget(
                              key: userProfileController
                                  .phoneNumberFieldKey.value,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(10),
                              ],
                              focusNode: userProfileController
                                  .phoneNumberFieldFocusNode.value,
                              controller: userProfileController
                                  .phoneNumberFieldTextEditingController.value,
                              keyboardType: TextInputType.number,
                              prefixIcon: Image.asset(
                                AppIcons.phoneNumberIcon,
                                scale: 3.8,
                              ),
                              hintText:
                                  AppStrings.signUpScreenPhoneNumberHintText,
                              fontFamily: AppFonts.secondaryFont,
                              hintTextFontFamily: AppFonts.secondaryFont,
                              textSize: 16,
                              context: context,
                            ).paddingSymmetric(
                                horizontal:
                                    screenUtils.width(context: context) / 20),
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 200),
                            userProfileController
                                    .phoneNumberErrorMessage.value.isNotEmpty
                                ? Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(
                                        left: screenUtils.width(
                                                context: context) /
                                            16),
                                    width: screenUtils.width(context: context),
                                    child: appTextWidget(
                                      textColor: AppColor.errorColor,
                                      context: context,
                                      text: userProfileController
                                          .phoneNumberErrorMessage.value,
                                      fontFamily: AppFonts.secondaryFont,
                                      textSize: 10,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            SizedBox(
                              height: screenUtils.height(context: context) / 20,
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal:
                                      screenUtils.width(context: context) / 20),
                              width: screenUtils.width(context: context),
                              // color: Colors.green,
                              child: appTextWidget(
                                textAlign: TextAlign.left,
                                context: context,
                                text: AppStrings.addressDetailsText,
                                fontWeight: FontWeight.bold,
                                textSize: 18,
                              ),
                            ),
                            SizedBox(
                              height: screenUtils.height(context: context) / 35,
                            ),
                            appUnderlinedTextFieldWidget(
                              key: userProfileController
                                  .streetName1FieldKey.value,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(100),
                              ],
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 2),
                              focusNode: userProfileController
                                  .streetName1FieldFocusNode.value,
                              controller: userProfileController
                                  .streetName1FieldTextEditingController.value,
                              keyboardType: TextInputType.streetAddress,
                              hintText: AppStrings
                                  .userProfileScreenStreetName1HintText,
                              fontFamily: AppFonts.secondaryFont,
                              hintTextFontFamily: AppFonts.secondaryFont,
                              textSize: 16,
                              context: context,
                            ).paddingSymmetric(
                                horizontal:
                                    screenUtils.width(context: context) / 20),
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 200),
                            userProfileController
                                    .streetName1ErrorMessage.value.isNotEmpty
                                ? Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(
                                        left: screenUtils.width(
                                                context: context) /
                                            16),
                                    width: screenUtils.width(context: context),
                                    child: appTextWidget(
                                      textColor: AppColor.errorColor,
                                      context: context,
                                      text: userProfileController
                                          .streetName1ErrorMessage.value,
                                      fontFamily: AppFonts.secondaryFont,
                                      textSize: 10,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            SizedBox(
                              height: screenUtils.height(context: context) / 23,
                            ),
                            appUnderlinedTextFieldWidget(
                              key: userProfileController
                                  .streetName2FieldKey.value,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(100),
                              ],
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 2),
                              focusNode: userProfileController
                                  .streetName2FieldFocusNode.value,
                              controller: userProfileController
                                  .streetName2FieldTextEditingController.value,
                              keyboardType: TextInputType.streetAddress,
                              hintText: AppStrings
                                  .userProfileScreenStreetName2HintText,
                              fontFamily: AppFonts.secondaryFont,
                              hintTextFontFamily: AppFonts.secondaryFont,
                              textSize: 16,
                              context: context,
                            ).paddingSymmetric(
                                horizontal:
                                    screenUtils.width(context: context) / 20),
                            SizedBox(
                              height: screenUtils.height(context: context) / 23,
                            ),
                            appUnderlinedTextFieldWidget(
                              key: userProfileController.cityFieldKey.value,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(50),
                              ],
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 2),
                              focusNode: userProfileController
                                  .cityFieldFocusNode.value,
                              controller: userProfileController
                                  .cityFieldTextEditingController.value,
                              keyboardType: TextInputType.name,
                              hintText:
                                  AppStrings.userProfileScreenCityHintText,
                              fontFamily: AppFonts.secondaryFont,
                              hintTextFontFamily: AppFonts.secondaryFont,
                              textSize: 16,
                              context: context,
                            ).paddingSymmetric(
                                horizontal:
                                    screenUtils.width(context: context) / 20),
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 200),
                            userProfileController
                                    .cityErrorMessage.value.isNotEmpty
                                ? Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(
                                        left: screenUtils.width(
                                                context: context) /
                                            16),
                                    width: screenUtils.width(context: context),
                                    child: appTextWidget(
                                      textColor: AppColor.errorColor,
                                      context: context,
                                      text: userProfileController
                                          .cityErrorMessage.value,
                                      fontFamily: AppFonts.secondaryFont,
                                      textSize: 10,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            SizedBox(
                              height: screenUtils.height(context: context) / 23,
                            ),
                            appUnderlinedTextFieldWidget(
                              key: userProfileController.stateFieldKey.value,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(2),
                                UpperCaseTextFormatter(),
                              ],
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 2),
                              focusNode: userProfileController
                                  .stateFieldFocusNode.value,
                              controller: userProfileController
                                  .stateFieldTextEditingController.value,
                              keyboardType: TextInputType.name,
                              hintText:
                                  AppStrings.userProfileScreenStateHintText,
                              fontFamily: AppFonts.secondaryFont,
                              hintTextFontFamily: AppFonts.secondaryFont,
                              textSize: 16,
                              context: context,
                            ).paddingSymmetric(
                                horizontal:
                                    screenUtils.width(context: context) / 20),
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 200),
                            userProfileController
                                    .stateErrorMessage.value.isNotEmpty
                                ? Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(
                                        left: screenUtils.width(
                                                context: context) /
                                            16),
                                    width: screenUtils.width(context: context),
                                    child: appTextWidget(
                                      textColor: AppColor.errorColor,
                                      context: context,
                                      text: userProfileController
                                          .stateErrorMessage.value,
                                      fontFamily: AppFonts.secondaryFont,
                                      textSize: 10,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            SizedBox(
                              height: screenUtils.height(context: context) / 23,
                            ),
                            appUnderlinedTextFieldWidget(
                              readOnly: true,
                              key: userProfileController.countryFieldKey.value,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(50),
                              ],
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 2),
                              focusNode: userProfileController
                                  .countryFieldFocusNode.value,
                              controller: userProfileController
                                  .countryFieldTextEditingController.value,
                              keyboardType: TextInputType.name,
                              hintText:
                                  AppStrings.userProfileScreenCountryHintText,
                              fontFamily: AppFonts.secondaryFont,
                              hintTextFontFamily: AppFonts.secondaryFont,
                              textSize: 16,
                              context: context,
                            ).paddingSymmetric(
                                horizontal:
                                    screenUtils.width(context: context) / 20),
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 200),
                            userProfileController
                                    .countryErrorMessage.value.isNotEmpty
                                ? Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(
                                        left: screenUtils.width(
                                                context: context) /
                                            16),
                                    width: screenUtils.width(context: context),
                                    child: appTextWidget(
                                      textColor: AppColor.errorColor,
                                      context: context,
                                      text: userProfileController
                                          .countryErrorMessage.value,
                                      fontFamily: AppFonts.secondaryFont,
                                      textSize: 10,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            SizedBox(
                              height: screenUtils.height(context: context) / 23,
                            ),
                            appUnderlinedTextFieldWidget(
                              key: userProfileController.zipcodeFieldKey.value,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(5),
                              ],
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 2),
                              focusNode: userProfileController
                                  .zipcodeFieldFocusNode.value,
                              controller: userProfileController
                                  .zipcodeFieldTextEditingController.value,
                              keyboardType: TextInputType.number,
                              hintText:
                                  AppStrings.userProfileScreenZipcodeHintText,
                              fontFamily: AppFonts.secondaryFont,
                              hintTextFontFamily: AppFonts.secondaryFont,
                              textSize: 16,
                              context: context,
                            ).paddingSymmetric(
                                horizontal:
                                    screenUtils.width(context: context) / 20),
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 200),
                            userProfileController
                                    .zipcodeErrorMessage.value.isNotEmpty
                                ? Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(
                                        left: screenUtils.width(
                                                context: context) /
                                            16),
                                    width: screenUtils.width(context: context),
                                    child: appTextWidget(
                                      textColor: AppColor.errorColor,
                                      context: context,
                                      text: userProfileController
                                          .zipcodeErrorMessage.value,
                                      fontFamily: AppFonts.secondaryFont,
                                      textSize: 10,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            SizedBox(
                              height: screenUtils.height(context: context) / 20,
                            ),
                            appElevatedButtonWidget2(
                              buttonWidth:
                                  screenUtils.width(context: context) / 1.1,
                              context: context,
                              buttonName: "Update",
                              onPressed: () {
                                userProfileController
                                    .updateProfileButtonTapAction();
                              },
                            ),
                            SizedBox(
                              height: screenUtils.height(context: context) / 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (appLoadingController.isLoading.value) appLoaderWidget(),
            ],
          ),
        );
      },
    );
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return newValue.copyWith(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
