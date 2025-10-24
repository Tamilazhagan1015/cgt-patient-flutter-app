import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ConsentFormScreenView extends GetView<ConsentFormScreenController> {
  const ConsentFormScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ConsentFormScreenController>(
      builder: (consentFormScreenController) {
        return PopScope(
          canPop: true,
          child: Stack(
            children: [
              Scaffold(
                backgroundColor: Colors.white,
                body: SafeArea(
                  child: Column(
                    children: [
                      // AppBar
                      appAppbarWidget(
                        backgroundColor: Colors.white,
                        context: context,
                        onBackIconTapAction: () {
                          consentFormScreenController.backIconTapAction();
                        },
                        isLeadingIconVisible: true,
                        screenTitle: AppStrings.consentForm,
                      ),
                      const SizedBox(height: 12.0),
                      // Service name (reactive)
                      Obx(() {
                        return Center(
                          child: appTextWidget(
                            context: context,
                            text: consentFormScreenController.serviceName.value,
                            fontWeight: FontWeight.bold,
                            textSize: 16,
                          ),
                        );
                      }),
                      const SizedBox(height: 10),
                      // Dynamic Form
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: consentFormScreenController.paraList.length,
                          itemBuilder: (context, index) {
                            final section = consentFormScreenController.paraList[index];
                            final title = section['title'] ?? '';
                            final text = section['text'] ?? '';
                            final type = section['type'] ?? '';

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(text),
                                const SizedBox(height: 14),
                                if (type == "Initial")
                                  Obx(() {
                                    final initialsData = consentFormScreenController.initialsPerIndex[index];
                                    return Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        appTextWidget(
                                          context: context,
                                          text: "Initial: ",
                                        ),
                                        Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: AppColor.primaryColor,
                                                width: 1),
                                            borderRadius: BorderRadius.circular(14),
                                            color: AppColor.secondaryColor,
                                          ),
                                          width: screenUtils.width(context: context) / 2,
                                          // height: 50,
                                          child: initialsData != null
                                              ? appTextWidget(
                                            context: context,
                                            text: consentFormScreenController.initials.value,
                                            fontWeight: (consentFormScreenController.initialFontType.value == "Malvinas Signature") ? FontWeight.w700 : FontWeight.w100,
                                            fontFamily: consentFormScreenController.initialFontType.value,
                                            textSize: 24,
                                          )
                                              : appElevatedButtonWidget(
                                            onPressed: () {
                                              consentFormScreenController.onInitialTapped(index);
                                            },
                                            children: [
                                              appTextWidget(
                                                context: context,
                                                text: "Add Initial",
                                                fontWeight: FontWeight.bold,
                                                textSize: 16,
                                              ),
                                            ],
                                            context: context,
                                          ),
                                        ),
                                      ],
                                    );
                                  }),
                                const SizedBox(height: 20),
                              ],
                            );
                          },
                        ),
                      ),
                      // Signature and Submit Button
                      Container(
                        color: AppColor.secondaryColor,
                        width: screenUtils.width(context: context),
                        child: Column(
                          children: [
                            const SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  appTextWidget(
                                    context: context,
                                    text: "Signature: ",
                                  ),
                                  Obx(() {
                                    final signatureData = consentFormScreenController.signaturePerIndex[0];
                                    return SizedBox(
                                      width: screenUtils.width(context: context) / 2,
                                      child: signatureData != null
                                          ? appTextWidget(
                                        context: context,
                                        text: consentFormScreenController.fullName.value,
                                        fontWeight: (consentFormScreenController.initialFontType.value == "Malvinas Signature") ? FontWeight.w700 : FontWeight.w100,
                                        fontFamily: consentFormScreenController.fontType.value,
                                        textSize: 20,
                                      )
                                          : appOutlinedButtonWidget(
                                        context: context,
                                        buttonName: AppStrings.signatureHintText,
                                        onPressed: () {
                                          consentFormScreenController.onSignatureTapped(0);
                                        },
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            Obx(() {
                              return appElevatedButtonWidget(
                                context: context,
                                children: [
                                  appTextWidget(
                                    context: context,
                                    text: AppStrings.submit,
                                    fontWeight: FontWeight.bold,
                                    textSize: 16,
                                    textColor: consentFormScreenController.isFormFilled.value
                                        ? AppColor.primaryTextColor
                                        : AppColor.secondaryTextColor.withAlpha(100),
                                  ),
                                ],
                                onPressed: consentFormScreenController.isFormFilled.value
                                    ? () {
                                  if (consentFormScreenController.isFormValid()) {
                                    consentFormScreenController.submitConsentForm();
                                  }
                                }
                                    : null,
                              );
                            }),
                            const SizedBox(height: 14),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Loader overlay
              Obx(() {
                return consentFormScreenController.isLoading.value
                    ? appLoaderWidget()
                    : const SizedBox.shrink();
              }),
            ],
          ),
        );
      },
    );
  }


/*  @override
  Widget build(BuildContext context) {
    return GetBuilder<ConsentFormScreenController>(
        builder: (consentFormScreenController) {
      return PopScope(
        canPop: true,
        // canPop: controller.isFormPending.value,
        child: Stack(
        children: [
          Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: Column(
                children: [
                  // AppBar
                  Obx(() {
                    return appAppbarWidget(
                      backgroundColor: Colors.white,
                      context: context,
                      onBackIconTapAction: () {
                        consentFormScreenController.backIconTapAction();
                      },
                      isLeadingIconVisible: true,
                      // isLeadingIconVisible: controller.isFormPending.value,
                      screenTitle: AppStrings.consentForm,
                    );
                  }),
                  SizedBox(
                    height: 12.0,
                  ),
                  Obx(() {
                    return Center(
                      child: appTextWidget(
                        context: context,
                        text: consentFormScreenController.serviceName.value,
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
                      consentFormScreenController.paraList.length,
                      itemBuilder: (context, index) {
                        final section =
                        consentFormScreenController.paraList[index];
                        final title = section['title'] ?? '';
                        final text = section['text'] ?? '';
                        final type = section['type'] ?? '';
                        return Column(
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
                            const SizedBox(height: 14),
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
                                        BorderRadius.circular(14),
                                        color: AppColor.secondaryColor,
                                      ),
                                      width: screenUtils.width(
                                          context: context) /
                                          2,
                                      child: initialsData != null
                                      // isTapped
                                      //controller.isSignatureAdded.value
                                          ? appTextWidget(
                                        context: context,
                                        text: controller
                                            .initials.value,
                                        fontFamily: controller
                                            .initialFontType.value,
                                        textSize: 24,
                                      )
                                          : appElevatedButtonWidget(
                                        onPressed: () {
                                          consentFormScreenController
                                              .onInitialTapped(
                                              index);
                                        },
                                        children: [
                                          appTextWidget(
                                            context: context,
                                            text: "Add Initial",
                                            fontWeight:
                                            FontWeight.bold,
                                            textSize: 16,
                                          ),
                                        ],
                                        context: context,
                                      ),
                                    ),
                                  ],
                                );
                              }),
                            SizedBox(height: 20),
                          ],
                        );
                      },
                    ),),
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
                                  child: signatureData != null
                                      ? appTextWidget(
                                    context: context,
                                    text: controller.fullName.value,
                                    fontFamily: controller.fontType.value,
                                    textSize: 20,
                                  )
                                      : appOutlinedButtonWidget(
                                    context: context,
                                    buttonName:
                                    AppStrings.signatureHintText,
                                    onPressed: () {
                                      controller.onSignatureTapped(0);
                                    },
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                        Obx(() {
                          return appElevatedButtonWidget(
                            context: context,
                            children: [
                              appTextWidget(
                                context: context,
                                text: AppStrings.submit,
                                fontWeight: FontWeight.bold,
                                textSize: 16,
                                textColor: consentFormScreenController.isFormFilled.value ? AppColor.primaryTextColor : AppColor.secondaryTextColor.withValues(alpha: 0.4),
                              ),
                            ],
                            onPressed:
                            consentFormScreenController.isFormFilled.value
                                ? () {
                              if (consentFormScreenController
                                  .isFormValid()) {
                                consentFormScreenController
                                    .submitConsentForm();
                              }
                            }
                                : null,
                          );
                        }),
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
          if (consentFormScreenController.isLoading.value) appLoaderWidget()
        ],
      ),);


    });
  }*/
}

