import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class NonBookableScreenView extends GetView<NonBookableScreenController> {
  const NonBookableScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NonBookableScreenController>(
      builder: (nonBookableScreenController) {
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
                      nonBookableScreenController.backIconTapAction();
                    },
                    screenTitle:
                        nonBookableScreenController.selectedTreatmentName.value,
                  ),
                  Expanded(
                    child: ListView.separated(
                      controller: nonBookableScreenController.scrollController,
                      padding: EdgeInsets.only(
                        left: screenUtils.width(context: context) / 20,
                        right: screenUtils.width(context: context) / 20,
                        top: screenUtils.height(context: context) / 40,
                        bottom: screenUtils.height(context: context) / 20,
                      ),
                      physics: BouncingScrollPhysics(),
                      shrinkWrap: true,
                      itemCount:
                          nonBookableScreenController.questionnaireItems.length,
                      itemBuilder: (context, index) {
                        final question = nonBookableScreenController
                            .questionnaireItems[index].question;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            appTextWidget(
                              textAlign: TextAlign.start,
                              context: context,
                              text: question,
                              textColor: AppColor.secondaryTextColor,
                            ),
                            SizedBox(
                                height:
                                screenUtils.height(context: context) / 30),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    nonBookableScreenController
                                        .yesButtonTapAction(index: index);
                                  },
                                  child: Container(
                                    height:
                                    screenUtils.height(context: context) /
                                        25,
                                    width: screenUtils.width(context: context) /
                                        5.5,
                                    decoration: BoxDecoration(
                                      color: nonBookableScreenController
                                          .isYesOptionSelected[index]
                                          ? AppColor.primaryColor
                                          : AppColor.appBackgroundColor,
                                      border: Border.all(
                                        color: AppColor.primaryColor,
                                      ),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Center(
                                      child: appTextWidget(
                                        textSize: 13.5,
                                        context: context,
                                        text: AppStrings.yes,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                    width: screenUtils.width(context: context) /
                                        30),
                                GestureDetector(
                                  onTap: () {
                                    nonBookableScreenController
                                        .noButtonTapAction(index: index);
                                  },
                                  child: Container(
                                    height:
                                    screenUtils.height(context: context) /
                                        25,
                                    width: screenUtils.width(context: context) /
                                        5.5,
                                    decoration: BoxDecoration(
                                      color: nonBookableScreenController
                                          .isNoOptionSelected[index]
                                          ? AppColor.primaryColor
                                          : AppColor.appBackgroundColor,
                                      border: Border.all(
                                        color: AppColor.primaryColor,
                                      ),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Center(
                                      child: appTextWidget(
                                        textSize: 13.5,
                                        context: context,
                                        text: AppStrings.no,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                                height:
                                screenUtils.height(context: context) / 40),
                            nonBookableScreenController.isErrorVisible[index]
                                ? Container(
                              // color: Colors.green,
                              alignment: Alignment.centerLeft,
                              width: screenUtils.width(context: context),
                              child: appTextWidget(
                                textColor: AppColor.errorColor,
                                context: context,
                                text:
                                "Kindly select an option to proceed*",
                                fontFamily: AppFonts.secondaryFont,
                                textSize: 12,
                              ),
                            )
                                : SizedBox.shrink(),
                          ],
                        );

                      },
                      separatorBuilder: (context, index) {
                        return Column(
                          children: [
                            SizedBox(
                              height: nonBookableScreenController
                                      .isErrorVisible[index]
                                  ? screenUtils.height(context: context) / 160
                                  : 0,
                            ),
                            Divider(thickness: 0.5),
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 60),
                          ],
                        );
                      },
                    ),
                  ),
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
                  color: AppColor.appBackgroundColor,
                  // Ensure background color
                  child: appElevatedButtonWidget(
                    borderRadius: 5,
                    onPressed: () {
                      nonBookableScreenController.submitButtonTapAction();
                    },
                    context: context,
                    children: [
                      appTextWidget(
                        context: context,
                        text: AppStrings.submitText,
                      ),
                    ],
                    textColor: AppColor.primaryTextColor,
                  ),
                ),
              ),
            ),
            if(nonBookableScreenController.isLoading.value)
              appLoaderWidget()
          ],
        );
      },
    );
  }
}
