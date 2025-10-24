import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:flutter/cupertino.dart';

class StaffSelectionScreenTwoView
    extends GetView<StaffSelectionScreenTwoController> {
  const StaffSelectionScreenTwoView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StaffSelectionScreenTwoController>(
      builder: (staffSelectionScreenTwoController) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: AppColor.appBackgroundColor,
              body: Column(
                children: [
                  SizedBox(height: screenUtils.height(context: context) / 20),
                  appAppbarWidget(
                    isTrailingIconVisible: false,
                    context: context,
                    onBackIconTapAction: () {
                      staffSelectionScreenTwoController.backIconTapAction();
                    },
                    screenTitle: AppStrings.staffSelection,
                  ),
                  SizedBox(height: screenUtils.height(context: context) / 35),
                  Container(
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: appNetworkImageWidget(
                                  fit: BoxFit.cover,
                                  imageUrl: staffSelectionScreenTwoController
                                      .treatmentImage.value,
                                  context: context,
                                  imageHeight:
                                      screenUtils.height(context: context) /
                                          8.5,
                                  imageWidth:
                                      screenUtils.width(context: context) / 3.6,
                                  errorWidgetContainerHeight:
                                      screenUtils.height(context: context) /
                                          6.2,
                                  errorWidgetContainerWidth:
                                      screenUtils.width(context: context) / 2,
                                ),
                              ),
                            ),
                            SizedBox(
                                width:
                                    screenUtils.width(context: context) / 20),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  alignment: Alignment.centerLeft,
                                  // color: Colors.green,
                                  width: screenUtils.width(context: context) /
                                      2.05,
                                  child: appTextWidget(
                                    letterSpacing: 0.5,
                                    context: context,
                                    textAlign: TextAlign.left,
                                    maxLines: 2,
                                    text: staffSelectionScreenTwoController
                                        .treatmentName.value,
                                    textSize: 15,
                                    textColor: AppColor.primaryTextColor,
                                    fontWeight: FontWeight.bold,
                                    textOverflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(
                                  height:
                                      screenUtils.height(context: context) / 90,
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
                                                .scale(13.5),
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          "${staffSelectionScreenTwoController.treatmentDuration.value} mins",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.primaryTextColor
                                            .withValues(alpha: 0.35),
                                        fontSize:
                                            MediaQuery.textScalerOf(context)
                                                .scale(13.5),
                                      ),
                                    ),
                                  ],
                                  text: '',
                                ),
                                SizedBox(
                                  height:
                                      screenUtils.height(context: context) / 90,
                                ),
                                staffSelectionScreenTwoController.formatPrice(controller.treatmentPrice.value) == "0" ? SizedBox.shrink() : appTextWidget(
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
                                      text: Get.previousRoute == AppRoutes.serviceDescriptionScreen
                                          ? staffSelectionScreenTwoController.formatPrice(controller.treatmentPrice.value)
                                          : "\$${staffSelectionScreenTwoController.formatPrice(controller.treatmentPrice.value)}",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.primaryTextColor.withValues(alpha: 0.35),
                                        fontSize: MediaQuery.textScalerOf(context).scale(14),
                                      ),
                                    ),

                                  ],
                                  text: '',
                                ),
                                // appTextWidget(
                                //   context: context,
                                //   text:
                                //       "Duration ${staffSelectionScreenTwoController.treatmentDuration.value} mins",
                                //   textSize: 12.5,
                                //   textColor: AppColor.secondaryTextColor,
                                // ),
                              ],
                            ),
                          ],
                        ),
                        controller.selectedAddOnsList.length > 0
                        ? SizedBox(
                            height: screenUtils.height(context: context) / 50)
                            : SizedBox.shrink(),
                        Obx(() {
                          debugPrint(
                              "Selected Add Ons List Length: ${controller.selectedAddOnsList.length}");
                          return controller.selectedAddOnsList.length > 0
                              ? Container(
                                  padding: EdgeInsets.symmetric(
                                    // vertical: screenUtils.height(context: context) / 90,
                                    horizontal:
                                        screenUtils.width(context: context) /
                                            30,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColor.appBackgroundColor,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Row(
                                    children: [
                                      appTextWidget(
                                        context: context,
                                        text: AppStrings.addOnsText,
                                        fontWeight: FontWeight.bold,
                                        textSize: 14.6,
                                      ),
                                      Spacer(),
                                      GestureDetector(
                                        onTap: () {
                                          staffSelectionScreenTwoController
                                              .showAddOnsDialog(
                                                  context: context);
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            vertical: screenUtils.height(
                                                    context: context) /
                                                90,
                                          ),
                                          color: Colors.transparent,
                                          child: appTextWidget(
                                            context: context,
                                            text: AppStrings.viewMoreText,
                                            fontWeight: FontWeight.normal,
                                            textSize: 13,
                                            isUnderlined: true,
                                            textColor: AppColor
                                                .appSecondaryBackgroundColor
                                                .withValues(alpha: 0.5),
                                            underlineColor: AppColor
                                                .appSecondaryBackgroundColor
                                                .withValues(alpha: 0.5),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : SizedBox.shrink();
                        }),
                        controller.selectedAddOnsList.length > 0
                            ? SizedBox(height: 12)
                            : SizedBox.shrink(),
                        Obx(() {
                          return controller.selectedAddOnsList.length > 0
                              ? Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal:
                                          screenUtils.width(context: context) /
                                              30),
                                  height:
                                      screenUtils.height(context: context) / 20,
                                  width: screenUtils.width(context: context),
                                  decoration: BoxDecoration(
                                    color: AppColor.appBackgroundColor,
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      color: AppColor
                                          .appSecondaryBackgroundColor
                                          .withValues(alpha: 0.3),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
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
                                                  color: AppColor
                                                      .secondaryTextColor,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.textScalerOf(
                                                              context)
                                                          .scale(13),
                                                ),
                                              ),
                                              TextSpan(
                                                text:
                                                    "${Get.find<AddOnsScreenController>().totalDuration} mins",
                                                style: TextStyle(
                                                  color: AppColor
                                                      .secondaryTextColor,
                                                  fontWeight: FontWeight.normal,
                                                  fontSize:
                                                      MediaQuery.textScalerOf(
                                                              context)
                                                          .scale(13),
                                                ),
                                              ),
                                            ],
                                            text: '',
                                          ),
                                        );
                                      }),
                                      Container(
                                          // color: Colors.green,
                                          child: Obx(
                                        () {
                                          return appTextWidget(
                                            context: context,
                                            textSpans: [
                                              TextSpan(
                                                text: "Total Price: ",
                                                style: TextStyle(
                                                  color: AppColor
                                                      .secondaryTextColor,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.textScalerOf(
                                                              context)
                                                          .scale(13),
                                                ),
                                              ),
                                              TextSpan(
                                                text:
                                                    "\$${Get.find<AddOnsScreenController>().totalPrice.toStringAsFixed(0)}",
                                                style: TextStyle(
                                                  color: AppColor
                                                      .secondaryTextColor,
                                                  fontWeight: FontWeight.normal,
                                                  fontSize:
                                                      MediaQuery.textScalerOf(
                                                              context)
                                                          .scale(13),
                                                ),
                                              ),
                                            ],
                                            text: '',
                                          );
                                        },
                                      )),
                                    ],
                                  ),
                                )
                              : SizedBox.shrink();
                        }),
                      ],
                    ),
                  ),
                  SizedBox(height: screenUtils.height(context: context) / 40),
                  Divider(
                    color: AppColor.borderColor,
                    thickness: 0.5,
                    height: 0,
                  ),
                  SizedBox(height: screenUtils.height(context: context) / 100),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      appTextWidget(
                        context: context,
                        text: AppStrings.assignAnyAvailableStaffs,
                      ),
                      // Text(""),
                      Obx(
                        () => Transform.scale(
                          scale: 0.8,
                          child: CupertinoSwitch(
                            value: staffSelectionScreenTwoController
                                .selectedToggleSwitchState.value,
                            onChanged: (value) {
                              staffSelectionScreenTwoController.toggleSwitch(
                                value: value,
                                context: context,
                              );
                            },
                            activeTrackColor: AppColor.primaryColor,
                            inactiveTrackColor: AppColor.secondaryTextColor,
                          ),
                        ),
                      ),
                    ],
                  ).marginOnly(
                      right: screenUtils.width(context: context) / 25,
                      left: screenUtils.width(context: context) / 20),
                  SizedBox(height: screenUtils.height(context: context) / 70),
                  staffSelectionScreenTwoController
                              .selectedToggleSwitchState.value ==
                          true
                      ? SizedBox.shrink()
                      : Expanded(
                          child: Padding(
                            padding:
                                const EdgeInsets.only(left: 4.0, right: 4.0),
                            child: Scrollbar(
                              child: Builder(builder: (context) {
                                final commonEmployees =
                                    staffSelectionScreenTwoController
                                        .getCommonEmployeesAcrossAllTreatments();
                                return ListView.separated(
                                  shrinkWrap: true,
                                  // itemCount: staffSelectionScreenTwoController
                                  //     .results.length,
                                  itemCount: commonEmployees.length,
                                  physics: BouncingScrollPhysics(),
                                  padding: EdgeInsets.only(
                                    left: screenUtils.width(context: context) /
                                        40,
                                    right: screenUtils.width(context: context) /
                                        50,
                                  ),
                                  itemBuilder: (context, index) {
                                    var staff = commonEmployees[index];
                                    // var staff = staffSelectionScreenTwoController.results[index];
                                    return Card(
                                      color: AppColor.appBackgroundColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      elevation: 0,
                                      margin: const EdgeInsets.only(bottom: 10),
                                      child: ListTile(
                                        contentPadding: EdgeInsets.symmetric(
                                            vertical: screenUtils.height(
                                                    context: context) /
                                                100,
                                            horizontal: screenUtils.width(
                                                    context: context) /
                                                70),
                                        leading: CircleAvatar(
                                          backgroundColor:
                                              AppColor.appBackgroundColor,
                                          radius: 25,
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(100)),
                                            clipBehavior: Clip.antiAlias,
                                            child: appNetworkImageWidget(
                                              fit: BoxFit.cover,
                                              imageUrl:
                                                  staff.photo ?? "No Photo",
                                              context: context,
                                              imageHeight: screenUtils.height(
                                                      context: context) /
                                                  15,
                                              imageWidth: screenUtils.width(
                                                      context: context) /
                                                  6.5,
                                              errorWidgetContainerHeight:
                                                  screenUtils.height(
                                                          context: context) /
                                                      6.2,
                                              errorWidgetContainerWidth:
                                                  screenUtils.width(
                                                          context: context) /
                                                      2,
                                              errorWidgetBoxShape:
                                                  BoxShape.circle,
                                              errorImageScale: 3.2,
                                            ),
                                          ),
                                        ),
                                        title: Container(
                                          alignment: Alignment.centerLeft,
                                          // color: Colors.green,
                                          child: appTextWidget(
                                            textAlign: TextAlign.start,
                                            context: context,
                                            text:
                                                staff.displayName ?? "No Name",
                                            textSize: 14,
                                            textColor:
                                                AppColor.primaryTextColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        subtitle: SizedBox.shrink(),
                                        // Container(
                                        //   alignment: Alignment.centerLeft,
                                        //   // color: Colors.green,
                                        //   child: appTextWidget(
                                        //     textAlign: TextAlign.start,
                                        //     context: context,
                                        //     text: staff.profileDescription ??
                                        //         "Test Employee",
                                        //     textSize: 13,
                                        //     textColor:
                                        //         AppColor.secondaryTextColor,
                                        //   ),
                                        // ),
                                        trailing: Obx(
                                          () {
                                            bool isSelected =
                                                staffSelectionScreenTwoController
                                                        .selectedEmployeeId
                                                        .value ==
                                                    staff.iD;

                                            debugPrint(
                                                "Is Selected ID: $isSelected");
                                            return SizedBox(
                                              width: screenUtils.width(
                                                      context: context) /
                                                  3.2,
                                              child: appElevatedButtonWidget(
                                                context: context,
                                                backgroundColor: isSelected ? AppColor.primaryColor : AppColor.borderColor,
                                                onPressed: () {
                                                  staffSelectionScreenTwoController
                                                      .onDoctorSelected(
                                                    employeeId: staff.iD ?? 0,
                                                    staffName:
                                                        staff.displayName ??
                                                            "No Staff name",
                                                  );
                                                },
                                                children: [
                                                  appTextWidget(
                                                    context: context,
                                                    textColor: isSelected ? AppColor.appSecondaryBackgroundColor : Colors.white,
                                                    text: isSelected
                                                        ? "Selected"
                                                        : "Choose",
                                                    textSize: 14,
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                  separatorBuilder:
                                      (BuildContext context, int index) {
                                    return Divider(
                                      color: AppColor.borderColor,
                                      thickness: 0.5,
                                      height: 0,
                                    );
                                  },
                                );
                              }),
                            ),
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
                  child: appElevatedButtonWidget(
                    borderRadius: 5,
                    onPressed: () {
                      staffSelectionScreenTwoController
                          .confirmNContinueButtonTapAction();
                    },
                    context: context,
                    children: [
                      appTextWidget(
                        context: context,
                        text: AppStrings.confirmNcontinue,
                      ),
                    ],
                    textColor: AppColor.primaryTextColor,
                  ),
                ),
              ),
            ),
            if (appLoadingController.isLoading.value) appLoaderWidget(),
          ],
        );
      },
    );
  }
}
