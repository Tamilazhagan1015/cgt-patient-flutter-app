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

class AppointmentCancelledScreenView
    extends GetView<AppointmentCancelledScreenController> {
  const AppointmentCancelledScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   controller.appointmentsCancelled(context: context);
    // });
    return GetBuilder<AppointmentCancelledScreenController>(
        init: AppointmentCancelledScreenController(),
        builder: (appointmentCancelledScreenController) {
          // final sortedBookings = List.from(controller.filteredBookings)
          //   ..sort((a, b) {
          //     final dateA = DateTime.parse(a.StartDateTimeOffset!);
          //     final dateB = DateTime.parse(b.StartDateTimeOffset!);
          //     return dateB.compareTo(dateA); // Sort by latest date first
          //   });
          final sortedBookings = controller.filteredBookings;

          return Stack(
            children: [
              Obx(() {
                if (controller.isLoading.value &&
                    !controller.isLoadingMore.value) {
                  return Center(child: CircularProgressIndicator());
                }

                // Show empty state message when there are no appointments and not loading
                if (sortedBookings.isEmpty && !controller.isLoading.value) {
                  return Center(
                    child: appTextWidget(
                      textAlign: TextAlign.center,
                      context: context,
                      text: AppStrings.noCancelledAppointmentHistoryAvailable,
                      textSize: 17,
                      fontWeight: FontWeight.bold,
                      textColor:
                          AppColor.secondaryTextColor.withValues(alpha: 0.6),
                    ),
                  );
                }
                // if (controller.isLoading.value &&
                //     !controller.isLoadingMore.value) {
                //   return Center(child: CircularProgressIndicator());
                // }
                // else {
                //   return sortedBookings.isEmpty
                //       // controller.filteredBookings.isEmpty
                //       ? Center(
                //           child: appTextWidget(
                //             textAlign: TextAlign.center,
                //             context: context,
                //             text: AppStrings
                //                 .noCancelledAppointmentHistoryAvailable,
                //             textSize: 17,
                //             fontWeight: FontWeight.bold,
                //             textColor: AppColor.secondaryTextColor
                //                 .withValues(alpha: 0.6),
                //           ),
                //         )
                //       :
                return ListView.separated(
                  padding: const EdgeInsets.only(
                      left: 8, right: 8, top: 25, bottom: 25),
                  controller: controller.scrollController,
                  itemCount: sortedBookings.length +
                      (controller.isLoadingMore.value ? 1 : 0),
                  // itemCount: controller.filteredBookings.length,
                  // itemCount: sortedBookings.length +
                  //     (controller.isLoadingMore.value ? 1 : 0) +
                  //     (controller.currentPage >= controller.totalPages &&
                  //             sortedBookings.isNotEmpty
                  //         ? 1
                  //         : 0),
                  // itemCount: sortedBookings.length,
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
                    // if (controller.isLoadingMore.value &&
                    //     index == sortedBookings.length) {
                    //   return Center(
                    //     child: Padding(
                    //       padding: const EdgeInsets.all(16.0),
                    //       child: CircularProgressIndicator(),
                    //     ),
                    //   );
                    // }

                    // if (!controller.isLoadingMore.value &&
                    //     index == sortedBookings.length &&
                    //     controller.currentPage >= controller.totalPages) {
                    //   return Center(
                    //     child: Padding(
                    //       padding: const EdgeInsets.all(16.0),
                    //       child: Text(
                    //         'No more appointments',
                    //         style: TextStyle(color: Colors.grey),
                    //       ),
                    //     ),
                    //   );
                    // }
                    final booking = sortedBookings[index];

                    // final booking = controller.filteredBookings[index];
                    final employeeName =
                        booking.appointmentTreatments.isNotEmpty
                            ? booking.appointmentTreatments.first.employee
                                    .displayName ??
                                "N/A"
                            : "N/A";
                    final serviceName = booking.treatment.name ?? "Service";
                    final imageUrl = booking.treatment.imageUrl ?? "Service";

                    final appointmentDate = booking.StartDateTimeOffset;
                    final dateTime = DateTime.parse(appointmentDate!);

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
                    final amount = booking.finalTotal?.amount;
                    return Container(
                      padding: EdgeInsets.only(
                        top: screenUtils.height(context: context) / 50,
                        bottom: screenUtils.height(context: context) / 35,
                        left: screenUtils.width(context: context) / 20,
                        right: screenUtils.width(context: context) / 20,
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
                                      screenUtils.height(context: context) /
                                          10.5,
                                  imageWidth:
                                      screenUtils.width(context: context) / 5,
                                  errorWidgetContainerHeight:
                                      screenUtils.height(context: context) /
                                          10.5,
                                  errorWidgetContainerWidth:
                                      screenUtils.width(context: context) / 5,
                                  errorImageScale: 2,
                                ),
                              ),
                              SizedBox(
                                  width:
                                      screenUtils.width(context: context) / 30),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(
                                        left: screenUtils.width(
                                                context: context) /
                                            40),
                                    width: screenUtils.width(context: context) /
                                        1.65,
                                    // color: Colors.green,
                                    child: appTextWidget(
                                      textAlign: TextAlign.left,
                                      context: context,
                                      text: serviceName ?? "Service Name",
                                      textSize: 16,
                                      fontWeight: FontWeight.bold,
                                      textColor: AppColor.primaryTextColor,
                                    ),
                                  ),
                                  SizedBox(
                                      height:
                                          screenUtils.height(context: context) /
                                              70),
                                  booking.status.name?.toLowerCase() ==
                                          'no show'
                                      ? Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: screenUtils.width(
                                                    context: context) /
                                                22,
                                            vertical: screenUtils.height(
                                                    context: context) /
                                                110,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColor.noShowColor
                                                .withValues(alpha: 0.08),
                                            borderRadius:
                                                BorderRadius.circular(50),
                                          ),
                                          child: appTextWidget(
                                            context: context,
                                            text: AppStrings.noShow,
                                            textSize: 13.5,
                                            fontWeight: FontWeight.normal,
                                            textColor: AppColor.noShowColor,
                                          ),
                                        )
                                      : SizedBox.shrink(),
                                ],
                              ),
                            ],
                          ),
                          addons.length > 0
                              ? SizedBox(height: 14)
                              : SizedBox.shrink(),
                          // SizedBox(
                          //     height: screenUtils.height(context: context) / 35),
                          addons.length > 0
                              ? Container(
                                  padding: EdgeInsets.symmetric(
                                    // vertical: screenUtils.height(context: context) / 90,
                                    horizontal:
                                        screenUtils.width(context: context) /
                                            30,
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
                                              context: context,
                                              booking: booking,
                                              hidePrice: true
                                          );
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
                          SizedBox(
                              height:
                                  screenUtils.height(context: context) / 40),
                          // Container(
                          //     color: Colors.green,
                          //     ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // First Row - Date and Time
                              Row(
                                children: [
                                  // Date Section
                                  Flexible(
                                    flex: 1,
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          AppIcons.calendar2Icon,
                                          scale: 3.8,
                                        ),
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
                                  SizedBox(
                                      width:
                                          16), // Space between the two sections
                                  // Time Section
                                  Flexible(
                                    flex: 1,
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          AppIcons.clockIcon,
                                          scale: 3.8,
                                        ),
                                        SizedBox(width: 8),
                                        Flexible(
                                          child: appTextWidget(
                                            textOverflow:
                                                TextOverflow.ellipsis,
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
                              SizedBox(
                                  height: screenUtils.height(context: context) /
                                      50),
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
                                  // Flexible(
                                  //   flex: 1,
                                  //   child: Row(
                                  //     children: [
                                  //       Image.asset(
                                  //         AppIcons.walletIcon,
                                  //         scale: 3.8,
                                  //       ),
                                  //       SizedBox(width: 8),
                                  //       Flexible(
                                  //         child: appTextWidget(
                                  //           textAlign: TextAlign.left,
                                  //           textOverflow: TextOverflow.ellipsis,
                                  //           context: context,
                                  //           text:
                                  //               "\$${amount?.toStringAsFixed(0) ?? '0'}",
                                  //           textColor:
                                  //               AppColor.secondaryTextColor,
                                  //           textSize: 14,
                                  //         ),
                                  //       ),
                                  //     ],
                                  //   ),
                                  // ),
                                ],
                              ),
                            ],
                          ),
                          // Column(
                          //   crossAxisAlignment: CrossAxisAlignment.start,
                          //   children: [
                          //     Row(
                          //       // mainAxisAlignment:
                          //       //     MainAxisAlignment.spaceBetween,
                          //       children: [
                          //         SizedBox(
                          //             width:
                          //                 screenUtils.width(context: context) /
                          //                     100),
                          //         SizedBox(
                          //           child: Row(
                          //             children: [
                          //               Row(
                          //                 children: [
                          //                   Image.asset(
                          //                     AppIcons.calendar2Icon,
                          //                     scale: 3.8,
                          //                   ),
                          //                   SizedBox(
                          //                       width: screenUtils.width(
                          //                               context: context) /
                          //                           40),
                          //                   appTextWidget(
                          //                     context: context,
                          //                     text: formattedDate,
                          //                     textColor:
                          //                         AppColor.secondaryTextColor,
                          //                     textSize: 14,
                          //                   ),
                          //                 ],
                          //               ),
                          //             ],
                          //           ),
                          //         ),
                          //         SizedBox(
                          //             width: screenUtils.width(context: context) /
                          //                 7.8),
                          //         Container(
                          //           width:
                          //           screenUtils.width(context: context) / 3,
                          //           // color: Colors.green,
                          //           child: Row(
                          //             children: [
                          //               Image.asset(
                          //                 AppIcons.clockIcon,
                          //                 scale: 3.8,
                          //               ),
                          //               SizedBox(
                          //                   width: screenUtils.width(
                          //                           context: context) /
                          //                       40),
                          //               appTextWidget(
                          //                 textOverflow: TextOverflow.ellipsis,
                          //                 context: context,
                          //                 text: "$formattedTime",
                          //                 textColor:
                          //                     AppColor.secondaryTextColor,
                          //                 textSize: 14,
                          //               ),
                          //             ],
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //     SizedBox(
                          //         height: screenUtils.height(context: context) /
                          //             50),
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
                          //                           context: context) /
                          //                       40),
                          //               SizedBox(
                          //                 // color: Colors.yellow,
                          //                 width: screenUtils.width(
                          //                         context: context) /
                          //                     3.1,
                          //                 child: appTextWidget(
                          //                   textAlign: TextAlign.left,
                          //                   textOverflow: TextOverflow.ellipsis,
                          //                   context: context,
                          //                   text: "Dr. $employeeName",
                          //                   textColor:
                          //                       AppColor.secondaryTextColor,
                          //                   textSize: 14,
                          //                 ),
                          //               )
                          //             ],
                          //           ),
                          //           SizedBox(
                          //               width:
                          //               screenUtils.width(context: context) /
                          //                   16),
                          //           Row(
                          //             children: [
                          //               Image.asset(
                          //                 AppIcons.walletIcon,
                          //                 scale: 3.8,
                          //               ),
                          //               SizedBox(
                          //                   width: screenUtils.width(
                          //                           context: context) /
                          //                       40),
                          //               SizedBox(
                          //                 // color: Colors.yellow,
                          //                 width: screenUtils.width(
                          //                         context: context) /
                          //                     3.6,
                          //                 child: appTextWidget(
                          //                   textAlign: TextAlign.left,
                          //                   textOverflow: TextOverflow.ellipsis,
                          //                   context: context,
                          //                   // text: "\$${amount?.toStringAsFixed(0) ?? '0'}",
                          //                           text: () {
                          //                       // Calculate the sum of originalPrice from all appointment treatments
                          //                       double totalOriginalPrice = 0.0;
                          //                       if (booking
                          //                           .appointmentTreatments
                          //                           .isNotEmpty) {
                          //                         for (var treatment in booking
                          //                             .appointmentTreatments) {
                          //                           if (treatment
                          //                                       .dynamicPrice !=
                          //                                   null &&
                          //                               treatment.dynamicPrice
                          //                                       ?.originalPrice !=
                          //                                   null) {
                          //                             totalOriginalPrice +=
                          //                                 treatment
                          //                                     .dynamicPrice!
                          //                                     .originalPrice!
                          //                                     .amount;
                          //                           }
                          //                         }
                          //                       }
                          //                       return "\$${totalOriginalPrice.toStringAsFixed(0)}";
                          //                       // Alternative: Show both prices
                          //                       // return "\$${totalOriginalPrice.toStringAsFixed(0)} (\$${amount?.toStringAsFixed(0) ?? '0'})";
                          //                     }(),
                          //                   textColor:
                          //                       AppColor.secondaryTextColor,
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
                        ],
                      ),
                    );

                    /*return Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColor.appBackgroundColor,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: AppColor.appSecondaryBackgroundColor
                                        .withValues(alpha: 0.15),
                                  ),
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical:
                                      screenUtils.height(context: context) / 50,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: appNetworkImageWidget(
                                            fit: BoxFit.cover,
                                            imageUrl: imageUrl ?? '',
                                            context: context,
                                            imageHeight: 100,
                                            imageWidth: 100,
                                            errorWidgetContainerHeight: 100,
                                            errorWidgetContainerWidth: 100,
                                          ),
                                        ),
                                        SizedBox(width: 18),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              alignment: AlignmentDirectional
                                                  .centerStart,
                                              // color: Colors.yellow,
                                              width: screenUtils.width(
                                                      context: context) /
                                                  1.9,
                                              child: appTextWidget(
                                                context: context,
                                                text: serviceName,
                                                textSize: 16,
                                                textColor:
                                                    AppColor.primaryTextColor,
                                                fontWeight: FontWeight.bold,
                                                textOverflow:
                                                    TextOverflow.ellipsis,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            Container(
                                              alignment: AlignmentDirectional
                                                  .centerStart,
                                              // color: Colors.yellow,
                                              width: screenUtils.width(
                                                      context: context) /
                                                  1.9,
                                              child: appTextWidget(
                                                textOverflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.start,
                                                context: context,
                                                textSpans: [
                                                  TextSpan(
                                                    text: "Assigned: ",
                                                    style: TextStyle(
                                                      fontSize: 13.5,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: AppColor
                                                          .appSecondaryBackgroundColor,
                                                      fontFamily:
                                                          AppFonts.primaryFont,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: employeeName,
                                                    style: TextStyle(
                                                        fontSize: 13.5,
                                                        color: AppColor
                                                            .secondaryTextColor,
                                                        fontFamily: AppFonts
                                                            .primaryFont,
                                                        overflow: TextOverflow
                                                            .ellipsis),
                                                  ),
                                                ],
                                                text: '',
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            Container(
                                              alignment: AlignmentDirectional
                                                  .centerStart,
                                              // color: Colors.yellow,
                                              width: screenUtils.width(
                                                      context: context) /
                                                  1.9,
                                              child: appTextWidget(
                                                context: context,
                                                textSpans: [
                                                  TextSpan(
                                                    text: "Date: ",
                                                    style: TextStyle(
                                                      fontSize: 13.5,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: AppColor
                                                          .appSecondaryBackgroundColor,
                                                      fontFamily:
                                                          AppFonts.primaryFont,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: formattedDate,
                                                    style: TextStyle(
                                                      fontSize: 13.5,
                                                      color: AppColor
                                                          .secondaryTextColor,
                                                      fontFamily:
                                                          AppFonts.primaryFont,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ],
                                                text: '',
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            Container(
                                              alignment: AlignmentDirectional
                                                  .centerStart,
                                              // color: Colors.yellow,
                                              width: screenUtils.width(
                                                      context: context) /
                                                  1.9,
                                              child: appTextWidget(
                                                context: context,
                                                textSpans: [
                                                  TextSpan(
                                                    text: "Time: ",
                                                    style: TextStyle(
                                                      fontSize: 13.5,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: AppColor
                                                          .appSecondaryBackgroundColor,
                                                      fontFamily:
                                                          AppFonts.primaryFont,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: formattedTime,
                                                    style: TextStyle(
                                                      fontSize: 13.5,
                                                      color: AppColor
                                                          .secondaryTextColor,
                                                      fontFamily:
                                                          AppFonts.primaryFont,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ],
                                                text: '',
                                              ),
                                            ),
                                          SizedBox(height: 8),
                                          if(booking.status.name?.toLowerCase() ==
                                            'no show')
                                         Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10),
                                            color: AppColor.secondaryColor,
                                            ),
                                            alignment: AlignmentDirectional
                                                .centerStart,
                                            child: Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: appTextWidget(
                                                context: context,
                                                text: "No Show",
                                                textSize: 12.5,                                                
                                                textColor: AppColor
                                                    .errorColor, // or any distinct color
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );*/
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(
                      height: screenUtils.height(context: context) / 70,
                    );
                  },
                );
              }),
              // if (appLoadingController.isLoading.value) appLoaderWidget(),
            ],
          );
        });
  }
}
