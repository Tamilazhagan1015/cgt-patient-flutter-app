import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class AddOnsScreenView extends GetView<AddOnsScreenController> {
  const AddOnsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddOnsScreenController>(
      builder: (addOnsScreenController) {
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
                      Get.back();
                    },
                    screenTitle: AppStrings.addOnsScreenTitleText,
                  ),
                  SizedBox(height: screenUtils.height(context: context) / 25),
                  Container(
                    // Product Card section remains scroll-free
                    padding: EdgeInsets.symmetric(
                      vertical: screenUtils.height(context: context) / 50,
                      horizontal: screenUtils.width(context: context) / 25,
                    ),
                    margin: EdgeInsets.only(
                      left: screenUtils.width(context: context) / 20,
                      right: screenUtils.width(context: context) / 20,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.cardBackgroundColor,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: AppColor.borderColor,
                        width: 0.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: appNetworkImageWidget(
                                fit: BoxFit.cover,
                                imageUrl: controller.treatmentImage.value,
                                context: context,
                                imageHeight:
                                    screenUtils.height(context: context) / 8.5,
                                imageWidth:
                                    screenUtils.width(context: context) / 3.6,
                                errorWidgetContainerHeight:
                                    screenUtils.height(context: context) / 6.2,
                                errorWidgetContainerWidth:
                                    screenUtils.width(context: context) / 2,
                              ),
                            ),
                            SizedBox(
                                width:
                                    screenUtils.width(context: context) / 20),
                            // Text Details...
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  alignment: Alignment.centerLeft,
                                  // color: Colors.green,
                                  width: screenUtils.width(context: context) /
                                      2.05,
                                  child: appTextWidget(
                                    context: context,
                                    textAlign: TextAlign.left,
                                    maxLines: 2,
                                    text: controller.treatmentName.value,
                                    textSize: 16,
                                    textColor: AppColor.primaryTextColor,
                                    fontWeight: FontWeight.bold,
                                    textOverflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(
                                  height:
                                      screenUtils.height(context: context) / 80,
                                ),
                                appTextWidget(
                                  context: context,
                                  textSpans: [
                                    TextSpan(
                                      text: "Duration: ",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.primaryTextColor
                                            .withValues(alpha: 0.5),
                                        fontSize:
                                            MediaQuery.textScalerOf(context)
                                                .scale(14),
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          "${controller.treatmentDuration.value.toString()} mins",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.primaryTextColor
                                            .withValues(alpha: 0.35),
                                        fontSize:
                                            MediaQuery.textScalerOf(context)
                                                .scale(14),
                                      ),
                                    ),
                                  ],
                                  text: '',
                                ),
                                SizedBox(
                                  height:
                                      screenUtils.height(context: context) / 80,
                                ),
                                appTextWidget(
                                  context: context,
                                  textSpans: [
                                    TextSpan(
                                      text: "Price: ",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.primaryTextColor
                                            .withValues(alpha: 0.5),
                                        fontSize:
                                            MediaQuery.textScalerOf(context)
                                                .scale(14),
                                      ),
                                    ),
                                    TextSpan(
                                      text: "\$${controller.treatmentPrice.value.toStringAsFixed(0)}",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.primaryTextColor
                                            .withValues(alpha: 0.35),
                                        fontSize:
                                            MediaQuery.textScalerOf(context)
                                                .scale(14),
                                      ),
                                    ),
                                  ],
                                  text: '',
                                ),
                              ],
                            ),
                          ],
                        ),
                         controller.homeScreenData.value.treatments?.isNotEmpty == true
                        ? 
                        SizedBox(
                            height: screenUtils.height(context: context) / 30)
                            : SizedBox.shrink(),
                        controller.homeScreenData.value.treatments?.isNotEmpty == true
                        ? 
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: screenUtils.width(context: context) / 30),
                          height: screenUtils.height(context: context) / 20,
                          width: screenUtils.width(context: context),
                          decoration: BoxDecoration(
                            color: AppColor.appBackgroundColor,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: AppColor.appSecondaryBackgroundColor
                                  .withValues(alpha: 0.3),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Obx(() {
                                  return Container(
                                    // color: Colors.green,
                                    child: appTextWidget(
                                      context: context,
                                      textSpans: [
                                        TextSpan(
                                          text: "Total Duration: ",
                                          style: TextStyle(
                                            color: AppColor.secondaryTextColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.textScalerOf(context).scale(13),
                                          ),
                                        ),
                                        TextSpan(
                                          text: "${controller.totalDuration} mins",
                                          style: TextStyle(
                                            color: AppColor.secondaryTextColor,
                                            fontWeight: FontWeight.normal,
                                            fontSize: MediaQuery.textScalerOf(context).scale(13),
                                          ),
                                        ),
                                      ],
                                      text: '',
                                    ),
                                  );
                                }
                              ),
                              Container(
                                // color: Colors.green,
                                child: Obx(() {
                                  return appTextWidget(
                                    context: context,
                                    textSpans: [
                                      TextSpan(
                                        text: "Total Price: ",
                                        style: TextStyle(
                                          color: AppColor.secondaryTextColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize: MediaQuery.textScalerOf(context).scale(13),
                                        ),
                                      ),
                                      TextSpan(
                                        text: "\$${controller.totalPrice.toStringAsFixed(0)}",
                                        style: TextStyle(
                                          color: AppColor.secondaryTextColor,
                                          fontWeight: FontWeight.normal,
                                          fontSize: MediaQuery.textScalerOf(context).scale(13),
                                        ),
                                      ),
                                    ],
                                    text: '',
                                  );
                                },)

                              ),
                            ],
                          ),
                        )
                        : SizedBox.shrink(),
                      ],
                    ),
                  ),
                  SizedBox(height: screenUtils.height(context: context) / 40),
                  controller.homeScreenData.value.treatments?.isNotEmpty == true
                      ? Container(
                          padding: EdgeInsets.only(
                            top: screenUtils.height(context: context) / 180,
                            bottom: screenUtils.height(context: context) / 180,
                            left: screenUtils.width(context: context) / 25,
                          ),
                          margin: EdgeInsets.symmetric(
                            horizontal:
                                screenUtils.width(context: context) / 20,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: AppColor.primaryColor.withValues(alpha: 0.3),
                          ),
                          alignment: Alignment.centerLeft,
                          width: screenUtils.width(context: context),
                          child: appTextWidget(
                            context: context,
                            text: AppStrings.addOnsScreenAddOnsListsTitle,
                            fontWeight: FontWeight.bold,
                            textSize: 16,
                          ).paddingSymmetric(
                            vertical: screenUtils.height(context: context) / 95,
                          ),
                        )
                      : SizedBox.shrink(),
                  SizedBox(height: screenUtils.height(context: context) / 50),
                  // White space between Select Add-ons container and the Addons Lists.
                  /// ✅ Scrollable Add-ons List
                  controller.homeScreenData.value.treatments?.isNotEmpty == true
                      ? Expanded(
                          child: Scrollbar(
                            child: ListView.separated(
                              physics: BouncingScrollPhysics(),
                              padding: EdgeInsets.only(
                                top: screenUtils.height(context: context) / 70,
                                bottom:
                                    screenUtils.height(context: context) / 14,
                                left: screenUtils.width(context: context) / 25,
                                right: screenUtils.width(context: context) / 25,
                              ),
                              itemCount: controller.homeScreenData.value
                                      .treatments?.length ??
                                  0,
                              itemBuilder: (context, index) {
                                final treatment = controller
                                    .homeScreenData.value.treatments?[index];
                                final name = treatment?.name ?? "No name";
                                final price = treatment?.price?.amount ?? 0;
                                final duration = treatment?.totalDuration ?? 0;
                                final image = treatment?.imageURL ?? "";
                                return GestureDetector(
                                  onTap: controller.canSelectMore() ||
                                          controller.selectedTreatmentIndices
                                              .contains(index)
                                      ? () => controller.toggleSelection(index)
                                      : null,
                                  child: Container(
                                    color: Colors.transparent,
                                    child: Row(
                                      children: [
                                        Obx(
                                          () {
                                            return Icon(
                                              controller
                                                      .selectedTreatmentIndices
                                                      .contains(index)
                                                  ? Icons.check_box_rounded
                                                  : Icons
                                                      .check_box_outline_blank_rounded,
                                              color: controller
                                                      .selectedTreatmentIndices
                                                      .contains(index)
                                                  ? AppColor.primaryColor
                                                  : Colors.grey,
                                            );
                                          },
                                        ),
                                        SizedBox(
                                            width: screenUtils.width(
                                                    context: context) /
                                                25),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              // height:name.length > 25 ? 40 : 20,
                                              // width: screenUtils.width(
                                              //       context: context) / 1.68,
                                              width: 200,
                                              child: appTextWidget(
                                                context: context,
                                                text: name,
                                                maxLines: 2,
                                                textAlign: TextAlign.start,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            SizedBox(
                                              height: screenUtils.height(
                                                      context: context) /
                                                  160,
                                            ),
                                            appTextWidget(
                                              letterSpacing: 0.5,
                                              context: context,
                                              text:
                                                  "Duration: ${duration} mins",
                                              fontWeight: FontWeight.w600,
                                              textColor: AppColor
                                                  .primaryTextColor
                                                  .withValues(alpha: 0.35),
                                              textSize: 14.2,
                                            ),
                                          ],
                                        ),
                                        Spacer(),
                                        appTextWidget(
                                          context: context,
                                          text: "\$${price.toStringAsFixed(0)}",
                                          textColor: AppColor.primaryTextColor
                                              .withValues(alpha: 0.35),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ],
                                    ).paddingSymmetric(
                                      horizontal:
                                          screenUtils.width(context: context) /
                                              20,
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder: (context, index) {
                                return Divider(
                                  color: AppColor.addOnsScreenDividerColor,
                                  indent:
                                      screenUtils.width(context: context) / 45,
                                  endIndent:
                                      screenUtils.width(context: context) / 45,
                                  thickness: 1,
                                  height:
                                      screenUtils.height(context: context) / 40,
                                ).marginSymmetric(
                                    vertical:
                                        screenUtils.height(context: context) /
                                            80);
                              },
                            ),
                          ),
                        )
                      : SizedBox.shrink(),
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
                      final selectedAddOns =
                          controller.selectedTreatmentIndices.map((index) {
                        final treatment =
                            controller.homeScreenData.value.treatments?[index];
                        return {
                          'name': treatment?.name,
                          'duration': treatment?.totalDuration,
                          'price': treatment?.price?.amount,
                          'image': treatment?.imageURL,
                          'id': treatment?.iD,
                        };
                      }).toList();
                      // final selectedAddOns = controller
                      //     .homeScreenData.value.treatments
                      //     ?.map((treatment) {
                      //   return {
                      //     'name': treatment.name,
                      //     'duration': treatment.totalDuration,
                      //     'price': treatment.price?.amount,
                      //     'image': treatment.imageURL,
                      //     'id': treatment.iD,
                      //   };
                      // }).toList();
                      final args = {
                        'mainTreatmentName': controller.treatmentName.value,
                        'mainTreatmentDuration':
                            controller.treatmentDuration.value,
                        'mainTreatmentPrice': controller.treatmentPrice.value.toStringAsFixed(0),
                        'mainTreatmentImageUrl':
                            controller.treatmentImage.value,
                        'mainTreatmentId': controller.treatmentId.value,
                        'selectedAddOns': selectedAddOns,
                        'availableInAdvance': controller.availableInAdvance.value,
                        'availableInAdvanceType': controller.availableInAdvanceType.value
                      };

                      // Print arguments before navigation
                      debugPrint("Arguments to be passed to next screen:");
                      args.forEach((key, value) {
                        debugPrint("$key: $value");
                      });
                      debugPrint(
                          "Length of selectedAddOns: ${selectedAddOns?.length ?? 0}");
                      // Navigate
                      Get.toNamed(
                        AppRoutes.staffSelectionScreenTwo,
                        arguments: args,
                      );
                    },
                    context: context,
                    children: [
                      appTextWidget(
                          context: context, text: AppStrings.confirmNcontinue)
                    ],
                    textColor: AppColor.primaryTextColor,
                  ),
                ),
              ),
            ),
            if (controller.isLoading.value) appLoaderWidget(),
          ],
        );
      },
    );
  }
}
