// import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
// import 'package:intl/intl.dart';

// String getDaySuffix(int day) {
//   if (day >= 11 && day <= 13) {
//     return "th";
//   }
//   switch (day % 10) {
//     case 1:
//       return "st";
//     case 2:
//       return "nd";
//     case 3:
//       return "rd";
//     default:
//       return "th";
//   }
// }

// class AppointmentCompletedScreenView
//     extends GetView<AppointmentCompletedScreenController> {
//   const AppointmentCompletedScreenView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   controller.appointmentsCompleted(context: context);
//     // });
//     return GetBuilder<AppointmentCompletedScreenController>(
//         // init: AppointmentCompletedScreenController(),
//         builder: (appointmentCompletedScreenController) {
//       final sortedBookings = controller.filteredBookings;

//       return Obx(() {
//         if (controller.isLoading.value && !controller.isLoadingMore.value) {
//           return Center(child: CircularProgressIndicator());
//         }

//         return Stack(
//           children: [
//             sortedBookings.isEmpty
//                 ? Center(
//                     child: appTextWidget(
//                       textAlign: TextAlign.center,
//                       context: context,
//                       text: AppStrings.noCompletedAppointmentHistoryAvailable,
//                       textSize: 17,
//                       fontWeight: FontWeight.bold,
//                       textColor:
//                           AppColor.secondaryTextColor.withValues(alpha: 0.6),
//                     ),
//                   )
//                 : ListView.separated(
//                     padding: const EdgeInsets.only(
//                         left: 8, right: 8, top: 25, bottom: 25),
//                     controller: controller.scrollController,
//                     itemCount: sortedBookings.length +
//                         ((controller.isLoadingMore.value &&
//                                 controller.currentPage < controller.totalPages)
//                             ? 1
//                             : 0),
//                     itemBuilder: (context, index) {
//                       if (index >= sortedBookings.length) {
//                         if (controller.isLoadingMore.value &&
//                             controller.currentPage < controller.totalPages) {
//                           return Center(
//                             child: Padding(
//                               padding: const EdgeInsets.all(16.0),
//                               child: CircularProgressIndicator(
//                                 color: AppColor.primaryColor,
//                               ),
//                             ),
//                           );
//                         } else {
//                           // Return an empty container if we're at the end of the list
//                           return Container();
//                         }
//                       }
//                       final booking = sortedBookings[index];

//                       // final booking = controller.filteredBookings[index];
//                       final employeeName =
//                           booking.appointmentTreatments.isNotEmpty
//                               ? booking.appointmentTreatments.first.employee
//                                       .displayName ??
//                                   "N/A"
//                               : "N/A";
//                       final serviceName = booking.treatment.name ?? "Service";
//                       final imageUrl = booking.treatment.imageUrl ?? "Service";
//                       final treatmentId =
//                           booking.treatment.treatmentId ?? "Service";
//                       final treatmentDuration =
//                           booking.treatment.treatmentDuration ?? "Service";

//                       final appointmentDate = booking.StartDateTimeOffset;
//                       final dateTime = DateTime.parse(appointmentDate!);

//                       final offsetDuration = const Duration(
//                           hours: -7); // Adjust for your time zone offset
//                       final localDateTime = dateTime.add(offsetDuration);
//                       final addons = booking.addOnItems ?? [];
//                       // Now you can format the date as you wish
//                       final formattedTime =
//                           DateFormat('hh:mm a').format(localDateTime);
//                       final daySuffix = getDaySuffix(localDateTime.day);
//                       final formattedDate =
//                           "${localDateTime.day}$daySuffix ${DateFormat('MMMM yyyy').format(localDateTime)}";
//                       final amount = booking.finalTotal?.amount;
//                       debugPrint(
//                           "Formatted Date: $formattedDate, Formatted Time: $formattedTime");
//                       debugPrint(
//                           "Employee Name: $employeeName, Service Name: $serviceName, Image URL: $imageUrl, Treatment ID: $treatmentId, Treatment Duration: $treatmentDuration");
//                       debugPrint(
//                           "Appointment Date: $appointmentDate, Local Date Time: $localDateTime");
//                       return Container(
//                         padding: EdgeInsets.only(
//                           top: screenUtils.height(context: context) / 50,
//                           bottom: screenUtils.height(context: context) / 35,
//                           left: screenUtils.width(context: context) / 20,
//                           right: screenUtils.width(context: context) / 20,
//                         ),
//                         width: screenUtils.width(context: context),
//                         decoration: BoxDecoration(
//                           color: AppColor.appBackgroundColor,
//                           borderRadius: BorderRadius.circular(15),
//                           border: Border.all(
//                             color: AppColor.appSecondaryBackgroundColor
//                                 .withValues(alpha: 0.1),
//                           ),
//                           boxShadow: [
//                             BoxShadow(
//                               color: AppColor.appSecondaryBackgroundColor
//                                   .withValues(alpha: 0.13),
//                               blurRadius: 7,
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 Container(
//                                   clipBehavior: Clip.antiAlias,
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(12),
//                                   ),
//                                   child: appNetworkImageWidget(
//                                     borderRadius: BorderRadius.circular(12),
//                                     imageUrl: imageUrl,
//                                     context: context,
//                                     imageHeight:
//                                         screenUtils.height(context: context) /
//                                             12,
//                                     imageWidth:
//                                         screenUtils.width(context: context) /
//                                             5.2,
//                                     errorWidgetContainerHeight:
//                                         screenUtils.height(context: context) /
//                                             12,
//                                     errorWidgetContainerWidth:
//                                         screenUtils.width(context: context) /
//                                             5.2,
//                                     errorImageScale: 2,
//                                   ),
//                                 ),
//                                 SizedBox(
//                                     width: screenUtils.width(context: context) /
//                                         25),
//                                 SizedBox(
//                                   width: screenUtils.width(context: context) /
//                                       1.65,
//                                   // color: Colors.green,
//                                   child: appTextWidget(
//                                     textAlign: TextAlign.left,
//                                     context: context,
//                                     text: serviceName ?? "Service Name",
//                                     textSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                     textColor: AppColor.primaryTextColor,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             addons.length > 0
//                                 ? SizedBox(
//                                     height:
//                                         screenUtils.height(context: context) /
//                                             35)
//                                 : SizedBox.shrink(),
//                             addons.length > 0
//                                 ? Container(
//                                     padding: EdgeInsets.symmetric(
//                                       // vertical: screenUtils.height(context: context) / 90,
//                                       horizontal:
//                                           screenUtils.width(context: context) /
//                                               30,
//                                     ),
//                                     decoration: BoxDecoration(
//                                       color: AppColor.primaryColor
//                                           .withValues(alpha: 0.2),
//                                       borderRadius: BorderRadius.circular(5),
//                                     ),
//                                     child: Row(
//                                       children: [
//                                         appTextWidget(
//                                           context: context,
//                                           text: AppStrings.addOnsText,
//                                           fontWeight: FontWeight.bold,
//                                           textSize: 14.6,
//                                         ),
//                                         Spacer(),
//                                         GestureDetector(
//                                           onTap: () {
//                                             controller.showAddOnsDialog(
//                                                 context: context,
//                                                 booking: booking);
//                                           },
//                                           child: Container(
//                                             padding: EdgeInsets.symmetric(
//                                               vertical: screenUtils.height(
//                                                       context: context) /
//                                                   90,
//                                             ),
//                                             color: Colors.transparent,
//                                             child: appTextWidget(
//                                               context: context,
//                                               text: AppStrings.viewMoreText,
//                                               fontWeight: FontWeight.normal,
//                                               textSize: 13,
//                                               isUnderlined: true,
//                                               textColor: AppColor
//                                                   .appSecondaryBackgroundColor,
//                                               underlineColor: AppColor
//                                                   .appSecondaryBackgroundColor,
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   )
//                                 : SizedBox.shrink(),
//                             SizedBox(
//                                 height:
//                                     screenUtils.height(context: context) / 40),
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 addons.length > 0
//                                     ? SizedBox(
//                                         height: screenUtils.height(
//                                                 context: context) /
//                                             35)
//                                     : SizedBox.shrink(),
//                                 addons.length > 0
//                                     ? Container(
//                                         padding: EdgeInsets.symmetric(
//                                           // vertical: screenUtils.height(context: context) / 90,
//                                           horizontal: screenUtils.width(
//                                                   context: context) /
//                                               30,
//                                         ),
//                                         decoration: BoxDecoration(
//                                           color: AppColor.primaryColor
//                                               .withValues(alpha: 0.2),
//                                           borderRadius:
//                                               BorderRadius.circular(5),
//                                         ),
//                                         child: Row(
//                                           children: [
//                                             appTextWidget(
//                                               context: context,
//                                               text: AppStrings.addOnsText,
//                                               fontWeight: FontWeight.bold,
//                                               textSize: 14.6,
//                                             ),
//                                             Spacer(),
//                                             GestureDetector(
//                                               onTap: () {
//                                                 controller.showAddOnsDialog(
//                                                     context: context,
//                                                     booking: booking);
//                                               },
//                                               child: Container(
//                                                 padding: EdgeInsets.symmetric(
//                                                   vertical: screenUtils.height(
//                                                           context: context) /
//                                                       90,
//                                                 ),
//                                                 color: Colors.transparent,
//                                                 child: appTextWidget(
//                                                   context: context,
//                                                   text: AppStrings.viewMoreText,
//                                                   fontWeight: FontWeight.normal,
//                                                   textSize: 13,
//                                                   isUnderlined: true,
//                                                   textColor: AppColor
//                                                       .appSecondaryBackgroundColor,
//                                                   underlineColor: AppColor
//                                                       .appSecondaryBackgroundColor,
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       )
//                                     : SizedBox.shrink(),
//                                 SizedBox(
//                                     height:
//                                         screenUtils.height(context: context) /
//                                             40),
//                                 Container(
//                                     // color: Colors.green,
//                                     ),
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Row(
//                                       children: [
//                                         SizedBox(
//                                             width: screenUtils.width(
//                                                     context: context) /
//                                                 100),
//                                         SizedBox(
//                                           width: screenUtils.width(
//                                                   context: context) /
//                                               2.8,
//                                           // color: Colors.green,
//                                           child: Row(
//                                             children: [
//                                               Image.asset(
//                                                 AppIcons.calendar2Icon,
//                                                 scale: 3.8,
//                                               ),
//                                               SizedBox(
//                                                   width: screenUtils.width(
//                                                           context: context) /
//                                                       40),
//                                               appTextWidget(
//                                                 context: context,
//                                                 text: formattedDate,
//                                                 textColor:
//                                                     AppColor.secondaryTextColor,
//                                                 textSize: 14,
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(
//                                             width: screenUtils.width(context: context) /
//                                                 10),
//                                         SizedBox(
//                                           width: screenUtils.width(
//                                                   context: context) /
//                                               2.7,
//                                           // color: Colors.green,
//                                           child: Row(
//                                             children: [
//                                               Image.asset(
//                                                 AppIcons.clockIcon,
//                                                 scale: 3.8,
//                                               ),
//                                               SizedBox(
//                                                   width: screenUtils.width(
//                                                           context: context) /
//                                                       40),
//                                               appTextWidget(
//                                                 textOverflow:
//                                                     TextOverflow.ellipsis,
//                                                 context: context,
//                                                 text: "$formattedTime",
//                                                 textColor:
//                                                     AppColor.secondaryTextColor,
//                                                 textSize: 14,
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     SizedBox(
//                                         height: screenUtils.height(
//                                                 context: context) /
//                                             50),
//                                     Container(
//                                       padding: EdgeInsets.only(
//                                           left: screenUtils.width(context: context) /
//                                               65),
//                                       // width: screenUtils.width(context: context) / 2.8,
//                                       child: Row(
//                                         children: [
//                                           Row(
//                                             children: [
//                                               Image.asset(
//                                                 AppIcons.stethoscopeIcon,
//                                                 scale: 3.8,
//                                               ),
//                                               SizedBox(
//                                                   width: screenUtils.width(
//                                                           context: context) /
//                                                       40),
//                                               SizedBox(
//                                                 // color: Colors.yellow,
//                                                 width: screenUtils.width(
//                                                         context: context) /
//                                                     3.1,
//                                                 child: appTextWidget(
//                                                   textAlign: TextAlign.left,
//                                                   textOverflow:
//                                                       TextOverflow.ellipsis,
//                                                   context: context,
//                                                   text: "Dr. $employeeName",
//                                                   textColor: AppColor
//                                                       .secondaryTextColor,
//                                                   textSize: 14,
//                                                 ),
//                                               )
//                                             ],
//                                           ),
//                                           SizedBox(
//                                               width: screenUtils.width(
//                                                       context: context) /
//                                                   18),
//                                           Row(
//                                             children: [
//                                               Image.asset(
//                                                 AppIcons.walletIcon,
//                                                 scale: 3.8,
//                                               ),
//                                               SizedBox(
//                                                   width: screenUtils.width(
//                                                           context: context) /
//                                                       40),
//                                               SizedBox(
//                                                 // color: Colors.yellow,
//                                                 width: screenUtils.width(
//                                                         context: context) /
//                                                     3.5,
//                                                 child: appTextWidget(
//                                                   textAlign: TextAlign.left,
//                                                   textOverflow:
//                                                       TextOverflow.ellipsis,
//                                                   context: context,
//                                                   text: "\$${amount?.toStringAsFixed(0) ?? '0'}",
//                                                   textColor: AppColor
//                                                       .secondaryTextColor,
//                                                   textSize: 14,
//                                                 ),
//                                               ),
//                                             ],
//                                                   ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 SizedBox(
//                                     height:
//                                         screenUtils.height(context: context) /
//                                             50),
//                                 // Container(
//                                 //    color: Colors.red,
//                                 //   padding: EdgeInsets.only(
//                                 //       left:
//                                 //           screenUtils.width(context: context) /
//                                 //               80),
//                                 //   // width: screenUtils.width(context: context) / 2.8,
//                                 //   // color: Colors.green,
//                                 //   child: Row(
//                                 //     children: [
//                                 //       Row(
//                                 //         children: [
//                                 //           Image.asset(
//                                 //             AppIcons.stethoscopeIcon,
//                                 //             scale: 3.8,
//                                 //           ),
//                                 //           SizedBox(
//                                 //               width: screenUtils.width(
//                                 //                       context: context) /
//                                 //                   40),
//                                 //           SizedBox(
//                                 //             // color: Colors.yellow,
//                                 //             width: screenUtils.width(
//                                 //                     context: context) /
//                                 //                 3.5,
//                                 //             child: appTextWidget(
//                                 //               textAlign: TextAlign.left,
//                                 //               textOverflow:
//                                 //                   TextOverflow.ellipsis,
//                                 //               context: context,
//                                 //               text: "Dr. $employeeName",
//                                 //               textColor:
//                                 //                   AppColor.secondaryTextColor,
//                                 //               textSize: 14,
//                                 //             ),
//                                 //           )
//                                 //         ],
//                                 //       ),
//                                 //       SizedBox(
//                                 //           width: screenUtils.width(
//                                 //                   context: context) /
//                                 //               60),
//                                 //       Row(
//                                 //         children: [
//                                 //           Image.asset(
//                                 //             AppIcons.walletIcon,
//                                 //             scale: 3.8,
//                                 //           ),
//                                 //           SizedBox(
//                                 //               width: screenUtils.width(
//                                 //                       context: context) /
//                                 //                   40),
//                                 //           SizedBox(
//                                 //             // color: Colors.yellow,
//                                 //             width: screenUtils.width(
//                                 //                     context: context) /
//                                 //                 3.5,
//                                 //             child: appTextWidget(
//                                 //               textAlign: TextAlign.left,
//                                 //               textOverflow:
//                                 //                   TextOverflow.ellipsis,
//                                 //               context: context,
//                                 //               text: () {
//                                 //                 // Calculate the sum of originalPrice from all appointment treatments
//                                 //                 double totalOriginalPrice = 0.0;
//                                 //                 if (booking
//                                 //                     .appointmentTreatments
//                                 //                     .isNotEmpty) {
//                                 //                   for (var treatment in booking
//                                 //                       .appointmentTreatments) {
//                                 //                     if (treatment
//                                 //                                 .dynamicPrice !=
//                                 //                             null &&
//                                 //                         treatment.dynamicPrice
//                                 //                                 ?.originalPrice !=
//                                 //                             null) {
//                                 //                       totalOriginalPrice +=
//                                 //                           treatment
//                                 //                               .dynamicPrice!
//                                 //                               .originalPrice!
//                                 //                               .amount;
//                                 //                     }
//                                 //                   }
//                                 //                 }
//                                 //                 return "\$${totalOriginalPrice.toStringAsFixed(0)}";
//                                 //                 // Alternative: Show both prices
//                                 //                 // return "\$${totalOriginalPrice.toStringAsFixed(0)} (\$${amount?.toStringAsFixed(0) ?? '0'})";
//                                 //               }(),
//                                 //               // text:
//                                 //               //     "\$${amount?.toStringAsFixed(0) ?? '0'}",
//                                 //               textColor:
//                                 //                   AppColor.secondaryTextColor,
//                                 //               textSize: 14,
//                                 //             ),
//                                 //           ),
//                                 //         ],
//                                 //       ),
//                                 //     ],
//                                 //   ),
//                                 // ),
//                               ],
//                             ),
//                             SizedBox(
//                                 height:
//                                     screenUtils.height(context: context) / 35),
//                             appElevatedButtonWidget2(
//                               buttonWidth: screenUtils.width(context: context),
//                               borderRadius: 6,
//                               context: context,
//                               buttonName: AppStrings.serviceDescription,
//                               onPressed: () {
//                                 debugPrint("Service Description tapped");
//                                 var screenName =
//                                     "Appointment Booking Screen"; // To hide button in service description screen while going to service description screen from "Appointment Booking Screen"
//                                 Get.toNamed(
//                                   AppRoutes.serviceDescriptionScreen,
//                                   arguments: [
//                                     treatmentId,
//                                     serviceName,
//                                     imageUrl,
//                                     treatmentDuration,
//                                     screenName,
//                                     "100"
//                                   ],
//                                 );
//                               },
//                               textSize: 13,
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                     separatorBuilder: (context, index) {
//                       return SizedBox(
//                         height: screenUtils.height(context: context) / 70,
//                       );
//                     },
//                   ),
//             if (controller.isLoading.value) SizedBox.shrink(),
//           ],
//         );
//       });
//     });
//   }
// }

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

class AppointmentCompletedScreenView
    extends GetView<AppointmentCompletedScreenController> {
  const AppointmentCompletedScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AppointmentCompletedScreenController>(
        builder: (appointmentCompletedScreenController) {
      final sortedBookings = controller.filteredBookings;

      return Obx(() {
        if (controller.isLoading.value && !controller.isLoadingMore.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return Stack(
          children: [
            sortedBookings.isEmpty
                ? Center(
                    child: appTextWidget(
                      textAlign: TextAlign.center,
                      context: context,
                      text: AppStrings.noCompletedAppointmentHistoryAvailable,
                      textSize: 17,
                      fontWeight: FontWeight.bold,
                      textColor:
                          AppColor.secondaryTextColor.withValues(alpha: 0.6),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.only(
                        left: 8, right: 8, top: 25, bottom: 25),
                    controller: controller.scrollController,
                    itemCount: sortedBookings.length +
                        ((controller.isLoadingMore.value &&
                                controller.currentPage < controller.totalPages)
                            ? 1
                            : 0),
                    itemBuilder: (context, index) {
                      if (index >= sortedBookings.length) {
                        if (controller.isLoadingMore.value &&
                            controller.currentPage < controller.totalPages) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: CircularProgressIndicator(
                                color: AppColor.primaryColor,
                              ),
                            ),
                          );
                        } else {
                          return Container();
                        }
                      }

                      return _buildBookingItem(context, sortedBookings[index]);
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(
                        height: screenUtils.height(context: context) / 70,
                      );
                    },
                  ),
          ],
        );
      });
    });
  }

  Widget _buildBookingItem(BuildContext context, dynamic booking) {
    final employeeName = booking.appointmentTreatments.isNotEmpty
        ? booking.appointmentTreatments.first.employee.displayName ?? "N/A"
        : "N/A";
    final serviceName = booking.treatment.name ?? "Service";
    final imageUrl = booking.treatment.imageUrl ?? "";
    final treatmentId = booking.treatment.treatmentId ?? "";
    final treatmentDuration = booking.treatment.treatmentDuration ?? "";
    final addons = booking.addOnItems ?? [];

    // Parse and format date time
    final appointmentDate = booking.StartDateTimeOffset;
    final dateTime = DateTime.parse(appointmentDate!);
    final offsetDuration = const Duration(hours: -5);
    final localDateTime = dateTime.add(offsetDuration);

    final formattedTime = DateFormat('hh:mm a').format(localDateTime);
    final daySuffix = getDaySuffix(localDateTime.day);
    final formattedDate =
        "${localDateTime.day}$daySuffix ${DateFormat('MMM yyyy').format(localDateTime)}";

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
          color: AppColor.appSecondaryBackgroundColor.withValues(alpha: 0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.appSecondaryBackgroundColor.withValues(alpha: 0.13),
            blurRadius: 7,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Service image and name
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
                  imageHeight: screenUtils.height(context: context) / 12,
                  imageWidth: screenUtils.width(context: context) / 5.2,
                  errorWidgetContainerHeight:
                      screenUtils.height(context: context) / 12,
                  errorWidgetContainerWidth:
                      screenUtils.width(context: context) / 5.2,
                  errorImageScale: 2,
                ),
              ),
              SizedBox(width: screenUtils.width(context: context) / 25),
              SizedBox(
                width: screenUtils.width(context: context) / 1.65,
                child: appTextWidget(
                  textAlign: TextAlign.left,
                  context: context,
                  text: serviceName,
                  textSize: 16,
                  fontWeight: FontWeight.bold,
                  textColor: AppColor.primaryTextColor,
                ),
              ),
            ],
          ),

          // Add-ons section (if any)
          if (addons.isNotEmpty) ...[
            SizedBox(height: screenUtils.height(context: context) / 35),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenUtils.width(context: context) / 30,
              ),
              decoration: BoxDecoration(
                color: AppColor.primaryColor.withValues(alpha: 0.2),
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
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      controller.showAddOnsDialog(
                          context: context, booking: booking);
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
                        textColor: AppColor.appSecondaryBackgroundColor,
                        underlineColor: AppColor.appSecondaryBackgroundColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          SizedBox(height: screenUtils.height(context: context) / 40),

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
                            textColor: AppColor.secondaryTextColor,
                            textSize: 14,
                            maxLines: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 16), // Space between the two sections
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
                            textOverflow: TextOverflow.ellipsis,
                            context: context,
                            text: formattedTime,
                            textColor: AppColor.secondaryTextColor,
                            textSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: screenUtils.height(context: context) / 50),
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
                            textColor: AppColor.secondaryTextColor,
                            textSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 16), // Space between the two sections
                  // Amount Section
                  Flexible(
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
                            text: "\$${amount?.toStringAsFixed(0) ?? '0'}",
                            textColor: AppColor.secondaryTextColor,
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
          // Date and time info
          // Row(
          //   children: [
          //     // SizedBox(width: screenUtils.width(context: context) / 100),
          //     SizedBox(
          //       width: screenUtils.width(context: context) / 2.8,
          //       child: Row(
          //         children: [
          //           Image.asset(AppIcons.calendar2Icon, scale: 3.8),
          //           SizedBox(width: screenUtils.width(context: context) / 40),
          //           appTextWidget(
          //             context: context,
          //             text: formattedDate,
          //             textColor: AppColor.secondaryTextColor,
          //             textSize: 14,
          //           ),
          //         ],
          //       ),
          //     ),
          //     // SizedBox(width: screenUtils.width(context: context) / 10),
          //     SizedBox(
          //       width: screenUtils.width(context: context) / 2.7,
          //       child: Row(
          //         children: [
          //           Image.asset(AppIcons.clockIcon, scale: 3.8),
          //           SizedBox(width: screenUtils.width(context: context) / 40),
          //           appTextWidget(
          //             textOverflow: TextOverflow.ellipsis,
          //             context: context,
          //             text: formattedTime,
          //             textColor: AppColor.secondaryTextColor,
          //             textSize: 14,
          //           ),
          //         ],
          //       ),
          //     ),
          //   ],
          // ),

          // SizedBox(height: screenUtils.height(context: context) / 50),

          // // Doctor and price info
          // Container(
          //   padding: EdgeInsets.only(left: screenUtils.width(context: context) / 65),
          //   child: Row(
          //     children: [
          //       Row(
          //         children: [
          //           Image.asset(AppIcons.stethoscopeIcon, scale: 3.8),
          //           SizedBox(width: screenUtils.width(context: context) / 40),
          //           SizedBox(
          //             width: screenUtils.width(context: context) / 3.1,
          //             child: appTextWidget(
          //               textAlign: TextAlign.left,
          //               textOverflow: TextOverflow.ellipsis,
          //               context: context,
          //               text: "Dr. $employeeName",
          //               textColor: AppColor.secondaryTextColor,
          //               textSize: 14,
          //             ),
          //           )
          //         ],
          //       ),
          //       SizedBox(width: screenUtils.width(context: context) / 18),
          //       Row(
          //         children: [
          //           Image.asset(AppIcons.walletIcon, scale: 3.8),
          //           SizedBox(width: screenUtils.width(context: context) / 40),
          //           SizedBox(
          //             width: screenUtils.width(context: context) / 3.5,
          //             child: appTextWidget(
          //               textAlign: TextAlign.left,
          //               textOverflow: TextOverflow.ellipsis,
          //               context: context,
          //               text: "\$${amount?.toStringAsFixed(0) ?? '0'}",
          //               textColor: AppColor.secondaryTextColor,
          //               textSize: 14,
          //             ),
          //           ),
          //         ],
          //       ),
          //     ],
          //   ),
          // ),

          SizedBox(height: screenUtils.height(context: context) / 35),

          // Service description button
          appElevatedButtonWidget2(
            buttonWidth: screenUtils.width(context: context),
            borderRadius: 6,
            context: context,
            buttonName: AppStrings.serviceDescription,
            onPressed: () {
              Get.toNamed(
                AppRoutes.serviceDescriptionScreen,
                arguments: [
                  treatmentId,
                  serviceName,
                  imageUrl,
                  treatmentDuration,
                  "Appointment Booking Screen",
                  "100",
                  3,
                  ""
                ],
              );
            },
            textSize: 13,
          ),
        ],
      ),
    );
  }
}
