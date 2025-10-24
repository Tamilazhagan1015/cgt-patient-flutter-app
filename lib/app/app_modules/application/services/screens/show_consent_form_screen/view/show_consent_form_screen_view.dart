import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_modules/application/services/screens/show_consent_form_screen/controller/show_consent_form_screen_controller.dart';

class ShowConsentFormScreenView
    extends GetView<ShowConsentFormScreenController> {
  const ShowConsentFormScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ShowConsentFormScreenController>(
        builder: (showConsentFormScreenController) {
      return Stack(
        children: [
          Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: Column(
                children: [
                  // AppBar
                  appAppbarWidget(
                    context: context,
                    onBackIconTapAction: () {
                      showConsentFormScreenController.backIconTapAction();
                    },
                    screenTitle: AppStrings.showConsentForm,
                  ),
                  SizedBox(
                    height: 12.0,
                  ),
                  Obx(() {
                    return Center(
                      child: appTextWidget(
                        context: context,
                        text: showConsentFormScreenController.serviceName.value,
                        fontWeight: FontWeight.bold,
                        textSize: 16,
                      ),
                    );
                  }),
                  SizedBox(
                    height: 10,
                  ),
                  // Dynamic Form
                  Expanded(
                    child: Obx(() => ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount:
                              showConsentFormScreenController.paraList.length,
                          itemBuilder: (context, index) {
                            final section =
                                showConsentFormScreenController.paraList[index];
                            final title = section['title'] ?? '';
                            final text = section['text'] ?? '';
                            final type = section['type'] ?? '';
                            return Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(text),
                                  const SizedBox(height: 8),
                                  if (type == "Initial")
                                    Obx(() {
                                      final initialsData =
                                          controller.initialsPerIndex[index];
                                      // final isTapped =
                                      //     controller.tappedInitialIndex.value ==
                                      //             index &&
                                      //         controller.initials.value.isNotEmpty;
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          appTextWidget(
                                              context: context,
                                              text: "Initial: "),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: AppColor.primaryColor,
                                                  width: 1),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              color: AppColor.secondaryColor,
                                            ),
                                            width: screenUtils.width(
                                                    context: context) /
                                                2,
                                            child:
                                                // initialsData != null
                                                // isTapped
                                                //controller.isSignatureAdded.value
                                                controller.signatureFlag.value
                                                    ? appTextWidget(
                                                        context: context,
                                                        text: controller
                                                            .initials.value,
                                                        fontWeight: (controller
                                                                    .initialFontType
                                                                    .value ==
                                                                "Malvinas Signature")
                                                            ? FontWeight.w700
                                                            : FontWeight.w100,
                                                        fontFamily: controller
                                                            .initialFontType
                                                            .value,
                                                        textSize: 24,
                                                        textAlign:
                                                            TextAlign.center)
                                                    : const SizedBox.shrink(),
                                          ),
                                        ],
                                      );
                                    }),
                                ],
                              ),
                            );
                          },
                        )),
                  ),
                  Container(
                    color: AppColor.secondaryColor,
                    width: screenUtils.width(context: context),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              appTextWidget(
                                  context: context, text: "Signature: "),
                              Obx(() {
                                final signatureData = controller
                                    .signaturePerIndex[0]; // index if multiple
                                return SizedBox(
                                  width:
                                      screenUtils.width(context: context) / 2,
                                  child:
                                      // signatureData != null
                                      controller.signatureFlag.value
                                          ? appTextWidget(
                                              context: context,
                                              text: controller.fullName.value,
                                              fontWeight: (controller
                                                          .initialFontType
                                                          .value ==
                                                      "Malvinas Signature")
                                                  ? FontWeight.w700
                                                  : FontWeight.w100,
                                              fontFamily:
                                                  controller.fontType.value,
                                              textSize: 20,
                                            )
                                          : const SizedBox.shrink(),
                                );
                              }),
                            ],
                          ),
                        ),
                        SizedBox(
                            height: screenUtils.height(context: context) / 200),
                        controller.signatureErrorMessage.value.isNotEmpty
                            ? Container(
                                alignment: Alignment.centerLeft,
                                padding: EdgeInsets.only(
                                    left: screenUtils.width(context: context) /
                                        16),
                                width: screenUtils.width(context: context),
                                child: appTextWidget(
                                  textColor: AppColor.errorColor,
                                  context: context,
                                  text: controller.signatureErrorMessage.value,
                                  fontFamily: AppFonts.secondaryFont,
                                  textSize: 10,
                                ),
                              )
                            : const SizedBox.shrink(),
                        SizedBox(
                          height: 14,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (showConsentFormScreenController.isLoading.value) appLoaderWidget()
        ],
      );
    });
  }
}
