import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import '../../../../../app_widgets/app_text_fields/app_outlined_text_field_widget/app_outlined_text_field_widget.dart';

class SignatureSelectionScreenView
    extends GetView<SignatureSelectionScreenController> {
  const SignatureSelectionScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignatureSelectionScreenController>(
      builder: (signatureSelectionScreenController) {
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
                      controller.backIconTapAction();
                    },
                    screenTitle: AppStrings.signatureSelectionScreenTitleText,
                  ),
                  SizedBox(height: screenUtils.height(context: context) / 80),
                  Column(
                    children: [
                      SizedBox(
                          height: screenUtils.height(context: context) / 23),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          appTextWidget(
                            context: context,
                            text: AppStrings.selectInitialTitleText,
                            fontWeight: FontWeight.bold,
                          ),
                          // SizedBox(width: screenUtils.width(context: context) / 20),
                          Obx(
                            () {
                              return SizedBox(
                                width:
                                    screenUtils.width(context: context) / 1.7,
                                // color: Colors.green,
                                child: appOutlinedTextFieldWidget(
                                  enabledBorderSide: BorderSide(
                                    color: AppColor.appSecondaryBackgroundColor
                                        .withValues(alpha: 0.2),
                                  ),
                                  focusedBorderSide: BorderSide(
                                    color: AppColor.appSecondaryBackgroundColor
                                        .withValues(alpha: 0.2),
                                  ),
                                  key: controller.initialFontFieldKey.value,
                                  onTap: () {
                                    controller.initialFontDropDownTapAction(
                                        context: context);
                                  },
                                  readOnly: true,
                                  focusNode: controller
                                      .initialFontFieldFocusNode.value,
                                  controller: controller
                                      .initialFontTextEditingController.value,
                                  keyboardType: TextInputType.name,
                                  suffixIcon: Image.asset(
                                    AppIcons.filledDropDownIcon,
                                    scale: 3.5,
                                  ),
                                  hintText: AppStrings.selectInitialHintText,
                                  fontFamily:
                                      controller.selectedInitialFont.value,
                                  hintTextFontFamily: AppFonts.secondaryFont,
                                  textSize: 16,
                                  context: context,
                                ),
                              );
                            },
                          ),
                        ],
                      ).paddingSymmetric(
                          horizontal: screenUtils.width(context: context) / 20),
                      SizedBox(
                          height: screenUtils.height(context: context) / 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          appTextWidget(
                            textAlign: TextAlign.start,
                            context: context,
                            text: AppStrings.selectSignatureTitleText,
                            fontWeight: FontWeight.bold,
                          ),
                          // SizedBox(width: screenUtils.width(context: context) / 20),
                          Obx(
                            () {
                              return SizedBox(
                                  width:
                                      screenUtils.width(context: context) / 1.7,
                                  // color: Colors.green,
                                  child: appOutlinedTextFieldWidget(
                                    enabledBorderSide: BorderSide(
                                      color: AppColor
                                          .appSecondaryBackgroundColor
                                          .withValues(alpha: 0.2),
                                    ),
                                    focusedBorderSide: BorderSide(
                                      color: AppColor
                                          .appSecondaryBackgroundColor
                                          .withValues(alpha: 0.2),
                                    ),
                                    key: controller.signatureFontFieldKey.value,
                                    onTap: () {
                                      controller.signatureFontDropDownTapAction(
                                          context: context);
                                    },
                                    readOnly: true,
                                    focusNode: controller
                                        .signatureFontFieldFocusNode.value,
                                    controller: controller
                                        .signatureFontTextEditingController
                                        .value,
                                    keyboardType: TextInputType.name,
                                    suffixIcon: Image.asset(
                                      AppIcons.filledDropDownIcon,
                                      scale: 3.5,
                                    ),
                                    hintText:
                                        AppStrings.selectSignatureHintText,
                                    // Or use AppStrings
                                    fontFamily: controller.selectedFont.value,
                                    hintTextFontFamily: AppFonts.secondaryFont,
                                    textSize: 16,
                                    context: context,
                                  ));
                            },
                          ),
                        ],
                      ).paddingSymmetric(
                          horizontal: screenUtils.width(context: context) / 20),
                    ],
                  ),
                  Spacer(),
                  Container(
                    margin: EdgeInsets.symmetric(
                        horizontal: screenUtils.width(context: context) / 20),
                    padding: EdgeInsets.symmetric(
                        vertical: screenUtils.height(context: context) / 45),
                    decoration: BoxDecoration(
                      color: AppColor.errorColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColor.errorColor,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              AppIcons.redAlertIcon,
                              scale: 3.8,
                            ),
                            SizedBox(
                                width:
                                    screenUtils.width(context: context) / 40),
                            Container(
                              margin: EdgeInsets.only(
                                  bottom: screenUtils.height(context: context) /
                                      250),
                              // color: Colors.green,
                              child: appTextWidget(
                                context: context,
                                text: AppStrings.alertTitleText,
                                textColor: AppColor.errorColor,
                                textSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ).marginSymmetric(
                            horizontal:
                                screenUtils.width(context: context) / 20),
                        SizedBox(
                            height: screenUtils.height(context: context) / 70),
                        appTextWidget(
                          textSize: 13.8,
                          textAlign: TextAlign.start,
                          context: context,
                          text: AppStrings.alertBodyText,
                        ).marginOnly(
                          left: screenUtils.width(context: context) / 7.5,
                          right: screenUtils.width(context: context) / 20,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenUtils.height(context: context) / 25),
                ],
              ),
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Container(
                  width: screenUtils.width(context: context),
                  height: isIOS
                      ? screenUtils.height(context: context) / 11.5
                      : screenUtils.height(context: context) / 13,
                  padding: EdgeInsets.only(
                    left: screenUtils.width(context: context) / 20,
                    right: screenUtils.width(context: context) / 20,
                    top: screenUtils.width(context: context) / 90,
                    bottom: isIOS
                        ? screenUtils.width(context: context) / 18
                        : screenUtils.width(context: context) / 30,
                  ),
                  child: appElevatedButtonWidget(
                    borderRadius: 5,
                    onPressed: () {
                      debugPrint(
                          "Selected Font: ${controller.selectedFont.value}");
                      debugPrint(
                          "Selected Initial Font: ${controller.selectedInitialFont.value}");
                      debugPrint("Initials: ${controller.initials.value}");
                      controller.signatureSelection(
                        context: context,
                        fonttype: controller.selectedFont.value,
                        initials: controller.initials.value,
                        initialFontType: controller.selectedInitialFont.value,
                      );
                    },
                    context: context,
                    children: [
                      appTextWidget(
                        context: context,
                        text: AppStrings.saveText,
                      ),
                    ],
                    textColor: AppColor.primaryTextColor,
                  ),
                ),
              ),
            ),
            if(signatureSelectionScreenController.isLoading.value)
              appLoaderWidget()
          ],
        );
      },
    );
  }
}
