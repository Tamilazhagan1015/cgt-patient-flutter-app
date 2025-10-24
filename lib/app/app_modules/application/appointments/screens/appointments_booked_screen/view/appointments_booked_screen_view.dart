import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:intl/intl.dart';

String getDaySuffix(int day) {
  if (day >= 11 && day <= 13) {
    return "th";
  }
  switch (day % 10) {
    case 1:
      return "st";
    case 2:
      return "nd";
    case 3:
      return "rd";
    default:
      return "th";
  }
}

class AppointmentBookedScreenView
    extends GetView<AppointmentBookedScreenController> {
  const AppointmentBookedScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AppointmentBookedScreenController>(
      // init: AppointmentBookedScreenController(),
        builder: (controller) {
          final sortedBookings = controller.filteredBookings;

          return Obx(() {
            if (controller.isLoading.value && !controller.isLoadingMore.value) {
              return Center(
                  child: CircularProgressIndicator(
                    color: AppColor.appBackgroundColor,
                  ));
            }

            return sortedBookings.isEmpty && !controller.isLoading.value
            // controller.filteredBookings.isEmpty
                ? Center(
              child: appTextWidget(
                textAlign: TextAlign.center,
                context: context,
                text: AppStrings.noBookedAppointmentHistoryAvailable,
                textSize: 17,
                fontWeight: FontWeight.bold,
                textColor: AppColor.secondaryTextColor.withValues(alpha: 0.6),
              ),
            )
                : ListView.separated(
              padding: const EdgeInsets.only(
                  left: 10, right: 10, top: 25, bottom: 25),
              controller: controller.scrollController,
              itemCount: sortedBookings.length +
                  (controller.isLoadingMore.value ? 1 : 0),
              itemBuilder: (context, index) {
                if (controller.isLoadingMore.value &&
                    index == sortedBookings.length) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: CircularProgressIndicator(
                        color: AppColor.primaryColor,
                      ),
                    ),
                  );
                }
                final booking = sortedBookings[index];
                final amount = booking.finalTotal?.amount;
                final employeeName = booking.appointmentTreatments.isNotEmpty
                    ? booking.appointmentTreatments.first.employee
                    .displayName ??
                    "N/A"
                    : "N/A";
                final serviceName = booking.treatment.name ?? "Service";
                final treatmentId =
                    booking.treatment.treatmentId ?? "Service";
                final treatmentDuration =
                    booking.treatment.treatmentDuration ?? "Service";
                final appId = booking.id;
                final consentFormStatus = booking.consentFormStatus ?? false;
                final consentFormAvailable =
                    booking.isConsentFormAvailable ?? false;
                final imageUrl = booking.treatment.imageUrl ?? "Service";
                final appointmentDate = booking.StartDateTimeOffset;
                final dateTime = DateTime.parse(appointmentDate!);
                debugPrint("Treatment ID --> $treatmentId");
                debugPrint("Treatment Duration --> $appointmentDate");

                // Adjust the time by the offset (you already have the `-07:00` timezone info)
                final offsetDuration = const Duration(
                    hours: -5); // Adjust for your time zone offset
                final localDateTime = dateTime.add(offsetDuration);

                // Now you can format the date as you wish
                final formattedTime =
                DateFormat('hh:mm a').format(localDateTime);
                final daySuffix = getDaySuffix(localDateTime.day);
                final formattedDate =
                    "${localDateTime.day}$daySuffix ${DateFormat('MMM yyyy').format(localDateTime)}";
                final addons = booking.addOnItems ?? [];
                return Container(
                  padding: EdgeInsets.only(
                    top: 8,
                    bottom: 12,
                    left: 16,
                    right: 16,
                  ),
                  width: screenUtils.width(context: context),
                  decoration: BoxDecoration(
                    color: AppColor.appBackgroundColor,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: AppColor.appSecondaryBackgroundColor
                          .withValues(alpha: 0.1),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.appSecondaryBackgroundColor
                            .withValues(alpha: 0.13),
                        blurRadius: 7,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: appNetworkImageWidget(
                              borderRadius: BorderRadius.circular(12),
                              imageUrl: imageUrl,
                              context: context,
                              imageHeight:
                              screenUtils.height(context: context) / 10.5,
                              imageWidth:
                              screenUtils.width(context: context) / 5,
                              errorWidgetContainerHeight:
                              screenUtils.height(context: context) / 10.5,
                              errorWidgetContainerWidth:
                              screenUtils.width(context: context) / 5,
                              errorImageScale: 2,
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                appTextWidget(
                                  textAlign: TextAlign.left,
                                  context: context,
                                  text: serviceName,
                                  textSize: 16,
                                  fontWeight: FontWeight.bold,
                                  textColor: AppColor.primaryTextColor,
                                ),
                                SizedBox(
                                  height: consentFormAvailable
                                      ? consentFormStatus
                                      ? 10
                                      : 10
                                      : null,
                                ),
                                consentFormAvailable
                                    ? consentFormStatus
                                    ? GestureDetector(
                                  onTap: () {
                                    debugPrint(
                                        "Consent form filled Indicator Tapped");
                                    Get.toNamed(
                                        AppRoutes
                                            .showConsentFormScreen,
                                        arguments: [
                                          booking.treatment
                                              .treatmentId ??
                                              0,
                                          false,
                                          "Booked"
                                        ]);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColor
                                          .consentFormAvailableColor
                                          .withValues(alpha: 0.15),
                                      borderRadius:
                                      BorderRadius.circular(50),
                                    ),
                                    child: appTextWidget(
                                      context: context,
                                      text: AppStrings
                                          .consentFormCompleted,
                                      textSize: 13.5,
                                      fontWeight: FontWeight.normal,
                                      textColor: AppColor
                                          .consentFormAvailableColor,
                                    ),
                                  ),
                                )
                                    : GestureDetector(
                                  onTap: () {
                                    debugPrint(
                                        "Consent form pending Indicator Tapped");
                                    controller
                                        .consentFormPendingContainerTapAction(
                                        booking.treatment
                                            .treatmentId ??
                                            0,
                                        true);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColor.noShowColor
                                          .withValues(alpha: 0.15),
                                      borderRadius:
                                      BorderRadius.circular(50),
                                    ),
                                    child: appTextWidget(
                                      context: context,
                                      text: AppStrings
                                          .consentFormPending,
                                      textSize: 13.5,
                                      fontWeight: FontWeight.normal,
                                      textColor: AppColor.noShowColor,
                                      isUnderlined: true,
                                      underlineColor:
                                      AppColor.noShowColor,
                                    ),
                                  ),
                                )
                                    : SizedBox.shrink(),
                              ],
                            ),
                          ),
                        ],
                      ),
                      addons.length > 0
                          ? SizedBox(
                          height:
                          screenUtils.height(context: context) / 35)
                          : SizedBox.shrink(),
                      addons.length > 0
                          ? Container(
                        padding: EdgeInsets.symmetric(
                          // vertical: screenUtils.height(context: context) / 90,
                          horizontal:
                          screenUtils.width(context: context) / 30,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.primaryColor
                              .withValues(alpha: 0.2),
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
                                controller.showAddOnsDialog(
                                    context: context, booking: booking);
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
                                      .appSecondaryBackgroundColor,
                                  underlineColor: AppColor
                                      .appSecondaryBackgroundColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                          : SizedBox.shrink(),
                      SizedBox(height: 20),
                      // Column(
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     // First Row - Date and Time
                      //     Row(
                      //       children: [
                      //         // Date Section
                      //         Expanded(
                      //           child: Row(
                      //             children: [
                      //               Image.asset(
                      //                 AppIcons.calendar2Icon,
                      //                 scale: 3.8,
                      //               ),
                      //               SizedBox(width: 8),
                      //               Container(
                      //                 color: Colors.transparent,
                      //                 child: Expanded(
                      //                   child: appTextWidget(
                      //                     context: context,
                      //                     text: formattedDate,
                      //                     textColor:
                      //                         AppColor.secondaryTextColor,
                      //                     textSize: 14,
                      //                   ),
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //         SizedBox(
                      //             width:
                      //                 16), // Space between the two sections
                      //         // Time Section
                      //         Expanded(
                      //           child: Row(
                      //             children: [
                      //               Image.asset(
                      //                 AppIcons.clockIcon,
                      //                 scale: 3.8,
                      //               ),
                      //               SizedBox(width: 8),
                      //               Container(
                      //                  color: Colors.transparent,
                      //                 child: Expanded(
                      //                   child: appTextWidget(
                      //                     textOverflow: TextOverflow.ellipsis,
                      //                     context: context,
                      //                     text: formattedTime,
                      //                     textColor:
                      //                         AppColor.secondaryTextColor,
                      //                     textSize: 14,
                      //                   ),
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //     SizedBox(
                      //         height:
                      //             screenUtils.height(context: context) / 50),
                      //     // Second Row - Doctor and Amount
                      //     Row(
                      //       children: [
                      //         // Doctor Section
                      //         Expanded(
                      //           child: Row(
                      //             children: [
                      //               Image.asset(
                      //                 AppIcons.stethoscopeIcon,
                      //                 scale: 3.8,
                      //               ),
                      //               SizedBox(width: 8),
                      //               Expanded(
                      //                 child: appTextWidget(
                      //                   textAlign: TextAlign.left,
                      //                   textOverflow: TextOverflow.ellipsis,
                      //                   context: context,
                      //                   text: "Dr. $employeeName",
                      //                   textColor:
                      //                       AppColor.secondaryTextColor,
                      //                   textSize: 14,
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //         SizedBox(
                      //             width:
                      //                 16), // Space between the two sections
                      //         // Amount Section
                      //         Expanded(
                      //           child: Row(
                      //             children: [
                      //               Image.asset(
                      //                 AppIcons.walletIcon,
                      //                 scale: 3.8,
                      //               ),
                      //               SizedBox(width: 8),
                      //               Expanded(
                      //                 child: appTextWidget(
                      //                   textAlign: TextAlign.left,
                      //                   textOverflow: TextOverflow.ellipsis,
                      //                   context: context,
                      //                   text:
                      //                       "\$${amount?.toStringAsFixed(0) ?? '0'}",
                      //                   textColor:
                      //                       AppColor.secondaryTextColor,
                      //                   textSize: 14,
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ],
                      // ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // First Row - Date and Time
                          Row(
                            children: [
                              Flexible(
                                flex: 1,
                                child: Row(
                                  children: [
                                    Image.asset(AppIcons.calendar2Icon,
                                        scale: 3.8),
                                    SizedBox(width: 8),
                                    Flexible(
                                      child: appTextWidget(
                                        context: context,
                                        text: formattedDate,
                                        textColor:
                                        AppColor.secondaryTextColor,
                                        textSize: 14,
                                        maxLines: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 16),
                              Flexible(
                                flex: 1,
                                child: Row(
                                  children: [
                                    Image.asset(AppIcons.clockIcon,
                                        scale: 3.8),
                                    SizedBox(width: 8),
                                    Flexible(
                                      child: appTextWidget(
                                        textOverflow: TextOverflow.ellipsis,
                                        context: context,
                                        text: formattedTime,
                                        textColor:
                                        AppColor.secondaryTextColor,
                                        textSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          // Row(
                          //   children: [
                          //     // Date Section
                          //     Expanded(
                          //       child: Row(
                          //         children: [
                          //           Image.asset(
                          //             AppIcons.calendar2Icon,
                          //             scale: 3.8,
                          //           ),
                          //           SizedBox(width: 8),
                          //           Expanded(
                          //             child: appTextWidget(
                          //               context: context,
                          //               text: formattedDate,
                          //               textColor:
                          //                   AppColor.secondaryTextColor,
                          //               textSize: 14,
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //     SizedBox(
                          //         width:
                          //             16), // Space between the two sections
                          //     // Time Section
                          //     Expanded(
                          //       child: Row(
                          //         children: [
                          //           Image.asset(
                          //             AppIcons.clockIcon,
                          //             scale: 3.8,
                          //           ),
                          //           SizedBox(width: 8),
                          //           Expanded(
                          //             child: appTextWidget(
                          //               textOverflow:
                          //                   TextOverflow.ellipsis,
                          //               context: context,
                          //               text: formattedTime,
                          //               textColor:
                          //                   AppColor.secondaryTextColor,
                          //               textSize: 14,
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //   ],
                          // ),
                          SizedBox(
                              height:
                              screenUtils.height(context: context) / 50),
                          // Second Row - Doctor and Amount
                          Row(
                            children: [
                              // Doctor Section
                              Flexible(
                                flex: 1,
                                child: Row(
                                  children: [
                                    Image.asset(
                                      AppIcons.stethoscopeIcon,
                                      scale: 3.8,
                                    ),
                                    SizedBox(width: 8),
                                    Flexible(
                                      child: appTextWidget(
                                        textAlign: TextAlign.left,
                                        textOverflow: TextOverflow.ellipsis,
                                        context: context,
                                        text: "$employeeName",
                                        textColor:
                                        AppColor.secondaryTextColor,
                                        textSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                  width:
                                  16), // Space between the two sections
                              // Amount Section
                              (amount?.toStringAsFixed(0) ?? '0') == '0' ? SizedBox.shrink() : Flexible(
                                flex: 1,
                                child: Row(
                                  children: [
                                    Image.asset(
                                      AppIcons.walletIcon,
                                      scale: 3.8,
                                    ),
                                    SizedBox(width: 8),
                                    Flexible(
                                      child: appTextWidget(
                                        textAlign: TextAlign.left,
                                        textOverflow: TextOverflow.ellipsis,
                                        context: context,
                                        text:
                                        "\$${amount?.toStringAsFixed(0) ?? '0'}",
                                        textColor:
                                        AppColor.secondaryTextColor,
                                        textSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      // Column(
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     Row(
                      //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      //       children: [
                      //         SizedBox(
                      //           child: Row(
                      //             children: [
                      //               Image.asset(
                      //                 AppIcons.calendar2Icon,
                      //                 scale: 3.8,
                      //               ),
                      //               SizedBox(
                      //                   width: screenUtils.width(
                      //                       context: context) /
                      //                       40),
                      //               appTextWidget(
                      //                 context: context,
                      //                 text: formattedDate,
                      //                 textColor: AppColor.secondaryTextColor,
                      //                 textSize: 14,
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //         SizedBox(
                      //             width: screenUtils.width(context: context) /
                      //                 10),
                      //         Container(
                      //           width:
                      //           screenUtils.width(context: context) / 2.6,
                      //           // color: Colors.green,
                      //           child: Row(
                      //             children: [
                      //               Image.asset(
                      //                 AppIcons.clockIcon,
                      //                 scale: 3.8,
                      //               ),
                      //               SizedBox(
                      //                   width: screenUtils.width(
                      //                       context: context) /
                      //                       40),
                      //               appTextWidget(
                      //                 textOverflow: TextOverflow.ellipsis,
                      //                 context: context,
                      //                 text: "$formattedTime",
                      //                 textColor: AppColor.secondaryTextColor,
                      //                 textSize: 14,
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //     SizedBox(
                      //         height:
                      //         screenUtils.height(context: context) / 50),
                      //     Container(
                      //       padding: EdgeInsets.only(
                      //           left: screenUtils.width(context: context) /
                      //               65),
                      //       // width: screenUtils.width(context: context) / 2.8,
                      //       // color: Colors.green,
                      //       child: Row(
                      //         children: [
                      //           Row(
                      //             children: [
                      //               Image.asset(
                      //                 AppIcons.stethoscopeIcon,
                      //                 scale: 3.8,
                      //               ),
                      //               SizedBox(
                      //                   width: screenUtils.width(
                      //                       context: context) /
                      //                       45),
                      //               Container(
                      //                 // color: Colors.yellow,
                      //                 width: screenUtils.width(
                      //                     context: context) /
                      //                     3.1,
                      //                 child: appTextWidget(
                      //                   textAlign: TextAlign.left,
                      //                   textOverflow: TextOverflow.ellipsis,
                      //                   context: context,
                      //                   text: "Dr. $employeeName",
                      //                   textColor:
                      //                   AppColor.secondaryTextColor,
                      //                   textSize: 14,
                      //                 ),
                      //               )
                      //             ],
                      //           ),
                      //           SizedBox(
                      //               width:
                      //               screenUtils.width(context: context) /
                      //                   18),
                      //           Row(
                      //             children: [
                      //               Image.asset(
                      //                 AppIcons.walletIcon,
                      //                 scale: 3.8,
                      //               ),
                      //               SizedBox(
                      //                   width: screenUtils.width(
                      //                       context: context) /
                      //                       40),
                      //               SizedBox(
                      //                 // color: Colors.yellow,
                      //                 width: screenUtils.width(
                      //                     context: context) /
                      //                     3.5,
                      //                 child: appTextWidget(
                      //                   textAlign: TextAlign.left,
                      //                   textOverflow: TextOverflow.ellipsis,
                      //                   context: context,
                      //                   text: "\$${amount?.toStringAsFixed(0) ?? '0'}",
                      //                   // text: "\$100",
                      //                   textColor:
                      //                   AppColor.secondaryTextColor,
                      //                   textSize: 14,
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: appOutlinedButtonWidget2(
                              horizontalPadding: 8,
                              borderRadius: 6,
                              context: context,
                              buttonName: AppStrings.cancelAppointment,
                              onPressed: () {
                                appLogoutConfirmationDialogWidget(
                                  alertTextSize: 12,
                                  context: context,
                                  title:
                                  AppStrings.cancelAppointmentAlertText,
                                  yesButtonTapAction: () {
                                    Get.back();
                                    controller.cancelAppointment(
                                        context: context,
                                        id: appId,
                                        serviceName: serviceName);
                                  },
                                );
                              },
                              textSize: 12.5,
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: appElevatedButtonWidget2(
                              borderRadius: 6,
                              horizontalPadding: 8,
                              context: context,
                              buttonName: AppStrings.serviceDescription,
                              onPressed: () {
                                debugPrint("Service Description tapped");
                                var screenName =
                                    "Appointment Booking Screen"; // To hide button in service description screen while going to service description screen from "Appointment Booking Screen"
                                Get.toNamed(
                                  AppRoutes.serviceDescriptionScreen,
                                  arguments: [
                                    treatmentId,
                                    serviceName,
                                    imageUrl,
                                    treatmentDuration,
                                    screenName,
                                    "100",
                                    3,
                                    ""
                                  ],
                                );
                              },
                              textSize: 12.5,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(
                  height: screenUtils.height(context: context) / 25,
                );
              },
            );
          });
        });
  }
}
