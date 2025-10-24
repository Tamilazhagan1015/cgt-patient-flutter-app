import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:intl/intl.dart';

class BookingSuccessScreenView extends GetView<BookingSuccessScreenController> {
  const BookingSuccessScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BookingSuccessScreenController>(
      builder: (bookingSuccessScreenController) {
        return PopScope(
          canPop: false,
          child: Stack(
            children: [
              Scaffold(
                resizeToAvoidBottomInset: true,
                backgroundColor: AppColor.appBackgroundColor,
                body: Padding(
                  padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                  child: Column(
                    children: [
                      SizedBox(height: screenUtils.height(context: context) / 20),
                      appAppbarWidget(
                        isLeadingIconVisible: false,
                        isTrailingIconVisible: false,
                        context: context,
                        onBackIconTapAction: () {
                          bookingSuccessScreenController.backIconTapAction();
                        },
                        screenTitle: AppStrings
                            .appointmentBookingSuccessScreenAppBarTitle,
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          physics: BouncingScrollPhysics(),
                          child: Column(
                            children: [
                              SizedBox(
                                  height: screenUtils.height(context: context) /
                                      35),
                              Image.asset(AppIcons.successIcon, scale: 12),
                              SizedBox(
                                  height: screenUtils.height(context: context) /
                                      40),
                              appTextWidget(
                                context: context,
                                text: AppStrings.appSuccess,
                                textSize: 16,
                                textColor: AppColor.secondaryTextColor,
                                fontWeight: FontWeight.bold,
                              ),
                              SizedBox(
                                  height: screenUtils.height(context: context) /
                                      40),
                              Card(
                                margin: EdgeInsets.symmetric(
                                  horizontal:
                                      screenUtils.width(context: context) / 40,
                                ),
                                color: AppColor.cardBackgroundColor,
                                elevation: 6,
                                shadowColor: AppColor
                                    .appSecondaryBackgroundColor
                                    .withAlpha(128),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    left: screenUtils.width(context: context) /
                                        25,
                                    top: screenUtils.height(context: context) /
                                        40,
                                    bottom:
                                        screenUtils.height(context: context) /
                                            40,
                                  ),
                                  child: Column(children: [
                                    Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(8),
                                          child: appNetworkImageWidget(
                                            fit: BoxFit.cover,
                                            imageUrl:
                                            bookingSuccessScreenController
                                                .bookingTreatmentImage.value,
                                            context: context,
                                            imageHeight: screenUtils.height(
                                                context: context) /
                                                7.5,
                                            imageWidth: screenUtils.width(
                                                context: context) /
                                                3.5,
                                            errorWidgetContainerHeight:
                                            screenUtils.height(
                                                context: context) /
                                                7.5,
                                            errorWidgetContainerWidth: screenUtils
                                                .width(context: context) /
                                                3.5,
                                            errorImageScale: 1.5,
                                          ),
                                        ),
                                        SizedBox(
                                            width: screenUtils.width(
                                                context: context) /
                                                20),
                                        Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              alignment: Alignment.centerLeft,
                                              width: screenUtils.width(
                                                  context: context) /
                                                  2.05,
                                              // color: Colors.green,
                                              child: appTextWidget(
                                                textOverflow:
                                                TextOverflow.ellipsis,
                                                textAlign: TextAlign.left,
                                                maxLines: 2,
                                                context: context,
                                                text:
                                                bookingSuccessScreenController
                                                    .bookingTreatmentName
                                                    .value,
                                                textSize: 15,
                                                textColor:
                                                AppColor.primaryTextColor,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            SizedBox(
                                                height: screenUtils.height(
                                                    context: context) /
                                                    80),
                                            treatmentCardDetailsRichTextWidget(
                                              context: context,
                                              title: "Booking ID: ",
                                              body: bookingSuccessScreenController
                                                  .bookingID.value,
                                            ),
                                            SizedBox(
                                                height: screenUtils.height(
                                                    context: context) /
                                                    150),
                                            treatmentCardDetailsRichTextWidget(
                                              context: context,
                                              title: AppStrings
                                                  .treatmentCardTitleAssignedDoctor,
                                              body:
                                              "${bookingSuccessScreenController.bookingStaffName.value}",
                                            ),
                                            SizedBox(
                                                height: screenUtils.height(
                                                    context: context) /
                                                    150),
                                            treatmentCardDetailsRichTextWidget(
                                              context: context,
                                              title: AppStrings
                                                  .treatmentCardTitleAssignedDoctorsDate,
                                              body: DateFormat('MM-dd-yyyy').format(DateTime.parse(bookingSuccessScreenController.date.value)),
                                              // body: bookingSuccessScreenController
                                              //     .date.value,
                                            ),
                                            SizedBox(
                                                height: screenUtils.height(
                                                    context: context) /
                                                    150),
                                            treatmentCardDetailsRichTextWidget(
                                              context: context,
                                              title: AppStrings
                                                  .treatmentCardTitleAssignedDoctorsTime,
                                              body: bookingSuccessScreenController
                                                  .timeWithAmPm.value,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                   controller.selectedAddOns.length > 0
                                    ? 
                                    SizedBox(
                                        height: screenUtils.height(context: context) / 50)
                                        : SizedBox.shrink(),
                                    controller.selectedAddOns.length > 0
                                    ?
                                     Container(
                                      margin: EdgeInsets.only(right: screenUtils.width(context: context) / 25),
                                      padding: EdgeInsets.symmetric(
                                        // vertical: screenUtils.height(context: context) / 90,
                                        horizontal:
                                        screenUtils.width(context: context) / 30,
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
                                                  // Get.find<StaffSelectionScreenTwoController>().showAddOnsDialog(context: context);
                                                 Get.put(StaffSelectionScreenTwoController())
                                                  .showAddOnsDialog(
                                                      context: context);
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                vertical: screenUtils.height(context: context) / 90,
                                              ),
                                              color: Colors.transparent,
                                              child: appTextWidget(
                                                context: context,
                                                text: AppStrings.viewMoreText,
                                                fontWeight: FontWeight.normal,
                                                textSize: 13,
                                                isUnderlined: true,
                                                textColor: AppColor.appSecondaryBackgroundColor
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
                                    : SizedBox.shrink(),
                                     controller.selectedAddOns.length > 0
                                    ? 
                                    SizedBox(
                                        height: 10)
                                        : SizedBox.shrink(),
                                      Obx(() {
                                      return controller.selectedAddOns.length > 0
                                          ? Padding(
                                            padding: const EdgeInsets.only(right: 12.0),
                                            child: Container(
                                               padding: EdgeInsets.only(left: 4, right: 4),
                                                height: screenUtils.height(
                                                        context: context) /
                                                    20,
                                                width: screenUtils.width(
                                                    context: context),
                                                decoration: BoxDecoration(
                                                  color:
                                                      AppColor.appBackgroundColor,
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  border: Border.all(
                                                    color: AppColor
                                                        .appSecondaryBackgroundColor
                                                        .withValues(alpha: 0.3),
                                                  ),
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Obx(() {
                                                      return Container(
                                                        // color: Colors.green,
                                                        child: appTextWidget(
                                                          context: context,
                                                          textSpans: [
                                                            TextSpan(
                                                              text:
                                                                  "Total Duration: ",
                                                              style: TextStyle(
                                                                color: AppColor
                                                                    .secondaryTextColor,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: MediaQuery
                                                                        .textScalerOf(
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
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontSize: MediaQuery
                                                                        .textScalerOf(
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
                                                              text:
                                                                  "Total Price: ",
                                                              style: TextStyle(
                                                                color: AppColor
                                                                    .secondaryTextColor,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: MediaQuery
                                                                        .textScalerOf(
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
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontSize: MediaQuery
                                                                        .textScalerOf(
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
                                              ),
                                          )
                                          : SizedBox.shrink();
                                    }),
                                  ],),
                                ),
                              ),
                              // SizedBox(height: screenUtils.height(context: context) / 20),
                              // GestureDetector(
                              //   onTap: () {
                              //   },
                              //   child: appTextWidget(
                              //     context: context,
                              //     text: AppStrings.viewAppointmentHistory,
                              //     textSize: 14,
                              //     isUnderlined: true,
                              //   ),
                              // ),
                              // SizedBox(
                              //   height:
                              //       screenUtils.height(context: context) / 25,
                              // ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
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
                        bookingSuccessScreenController.doneButtonTapAction();
                      },
                      context: context,
                      children: [
                        appTextWidget(context: context, text: AppStrings.done)
                      ],
                      textColor: AppColor.primaryTextColor,
                    ),
                  ),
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
