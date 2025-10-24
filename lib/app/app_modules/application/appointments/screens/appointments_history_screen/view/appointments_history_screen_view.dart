import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_modules/application/appointments/screens/appointments_cancelled_screen/view/appointments_cancelled_screen_view.dart';
import 'package:cgt_aesthetics/app/app_modules/application/appointments/screens/appointments_completed_screen/view/appointments_completed_screen_view.dart';

class AppointmentsHistoryScreenView
    extends GetView<AppointmentsHistoryScreenController> {
  const AppointmentsHistoryScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    // Get.put(AppointmentBookedScreenController());
    final bookingBookedController =
        Get.put(AppointmentBookedScreenController());
    final bookingCancelledController =
        Get.put(AppointmentCancelledScreenController());
    final bookingCompletedController =
        Get.put(AppointmentCompletedScreenController());

    return Stack(
      children: [
        DefaultTabController(
          length: 3,
          child: PopScope(
            canPop: false,
            child: Scaffold(
            resizeToAvoidBottomInset: true,
            backgroundColor: AppColor.appBackgroundColor,
            body: SafeArea(
              child: Column(
                children: [
                  // Custom AppBar Widget
                  appAppbarWidget(
                    isLeadingIconVisible: false,
                    context: context,
                    onTrailingIconTapAction: () {
                      controller.trailingButtonTapAction();
                    },
                    onBackIconTapAction: () {
                      controller.backIconTapAction();
                    },
                    screenTitle: AppStrings.appointments,
                  ),
                  // Tab Bar
                  Container(
                    padding: EdgeInsets.all(4),
                    margin: EdgeInsets.only(
                        left: 15, right: 15, top: 30, bottom: 8),
                    decoration: BoxDecoration(
                      // color: Colors.green,
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(color: AppColor.primaryColor),
                    ),
                    height: 38,
                    child: TabBar(
                      // splashFactory: NoSplash.splashFactory, // <-- Add this
                      // overlayColor: WidgetStatePropertyAll(Colors.transparent),
                      splashBorderRadius: BorderRadius.circular(8),
                      overlayColor: WidgetStatePropertyAll(
                        AppColor.primaryColor.withValues(alpha: 0.2),
                      ),
                      onTap: (value) {
                        // debugPrint("Appointment History Selected Tab: $value");
                        // if (value == 1) {
                        //   controller.fetchAppointmentCompletedTabDataOnce();
                        // } else if (value == 2) {
                        //   controller.fetchAppointmentCancelledTabDataOnce();
                        // }
                      },
                      labelColor: AppColor.appBackgroundColor,
                      unselectedLabelColor: AppColor.secondaryTextColor,
                      dividerColor: Colors.transparent,
                      indicatorColor: AppColor.primaryColor,
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicator: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: AppColor.primaryColor,
                      ),
                      labelStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        fontFamily: AppFonts.primaryFont,
                      ),
                      unselectedLabelStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w100,
                        fontFamily: AppFonts.primaryFont,
                      ),
                      tabs: [
                        Tab(text: AppStrings.bookedText),
                        Tab(text: AppStrings.completedText),
                        Tab(text:  AppStrings.cancelledText),
                      ],
                    ),
                  ),
                  // Container(
                  //   padding: EdgeInsets.all(4),
                  //   margin: EdgeInsets.only(left: 15, right: 15, top: 30, bottom: 8),
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(7),
                  //     border: Border.all(color: Colors.blue), // Use your AppColor
                  //   ),
                  //   height: 38,
                  //   child: TabBar(
                  //     controller: tabStateController.tabController,
                  //     splashBorderRadius: BorderRadius.circular(8),
                  //     overlayColor: WidgetStatePropertyAll(
                  //       Colors.blue.withOpacity(0.2),
                  //     ),
                  //     labelColor: Colors.white,
                  //     unselectedLabelColor: Colors.grey,
                  //     dividerColor: Colors.transparent,
                  //     indicatorColor: Colors.blue,
                  //     indicatorSize: TabBarIndicatorSize.tab,
                  //     indicator: BoxDecoration(
                  //       borderRadius: BorderRadius.circular(6),
                  //       color: Colors.blue,
                  //     ),
                  //     labelStyle: TextStyle(
                  //       fontSize: 14,
                  //       fontWeight: FontWeight.w900,
                  //       // fontFamily: 'YourFont',
                  //     ),
                  //     unselectedLabelStyle: TextStyle(
                  //       fontSize: 14,
                  //       fontWeight: FontWeight.w100,
                  //       // fontFamily: 'YourFont',
                  //     ),
                  //     tabs: [
                  //       Tab(text: "Booked"), // AppStrings.bookedText
                  //       Tab(text: "Completed"), // AppStrings.completedText
                  //       Tab(text: "Cancelled"), // AppStrings.cancelledText
                  //     ],
                  //   ),
                  // ),
                  // Tab View
                  Expanded(
                    child: TabBarView(
                      physics: ClampingScrollPhysics(),
                      children: [
                        AppointmentBookedScreenView(),
                        AppointmentCompletedScreenView(),
                        AppointmentCancelledScreenView(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          ),
        ),
        Obx(() {
          return bookingBookedController.isLoading.value
              ? appLoaderWidget()
              : bookingCancelledController.isLoading.value
                  ? appLoaderWidget()
                  : bookingCompletedController.isLoading.value
                      ? appLoaderWidget()
                      : SizedBox.shrink();
        }),
        // Obx(() {
        //   return bookingCancelledController.isLoading.value ? appLoaderWidget() : SizedBox.shrink();
        // }),
      ],
    );
  }
}


// class AppointmentsHistoryScreenView
//     extends GetView<AppointmentsHistoryScreenController> {
//   const AppointmentsHistoryScreenView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Initialize main controller first
//     if (!Get.isRegistered<AppointmentsHistoryScreenController>()) {
//       Get.put(AppointmentsHistoryScreenController());
//     }

//     // Initialize child controllers
//     if (!Get.isRegistered<AppointmentBookedScreenController>()) {
//       Get.put(AppointmentBookedScreenController());
//     }
//     if (!Get.isRegistered<AppointmentCancelledScreenController>()) {
//       Get.put(AppointmentCancelledScreenController());
//     }
//     if (!Get.isRegistered<AppointmentCompletedScreenController>()) {
//       Get.put(AppointmentCompletedScreenController());
//     }

//     final bookingBookedController = Get.find<AppointmentBookedScreenController>();
//     final bookingCancelledController = Get.find<AppointmentCancelledScreenController>();
//     final bookingCompletedController = Get.find<AppointmentCompletedScreenController>();

//     return Stack(
//       children: [
//         DefaultTabController(
//           length: 3,
//           child: PopScope(
//             canPop: false,
//             child: Scaffold(
//               resizeToAvoidBottomInset: true,
//               backgroundColor: AppColor.appBackgroundColor,
//               body: SafeArea(
//                 child: Column(
//                   children: [
//                     appAppbarWidget(
//                       isLeadingIconVisible: false,
//                       context: context,
//                       onTrailingIconTapAction: () {
//                         controller.trailingButtonTapAction();
//                       },
//                       onBackIconTapAction: () {
//                         controller.backIconTapAction();
//                       },
//                       screenTitle: AppStrings.appointments,
//                     ),
//                     Container(
//                       padding: const EdgeInsets.all(4),
//                       margin: const EdgeInsets.only(
//                           left: 15, right: 15, top: 30, bottom: 8),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(7),
//                         border: Border.all(color: AppColor.primaryColor),
//                       ),
//                       height: 38,
//                       child: TabBar(
//                         // isScrollable: true,
//                         physics: const ClampingScrollPhysics(),
//                         padding: EdgeInsets.zero,
//                         indicatorWeight: 0.1,
//                         labelPadding: EdgeInsets.zero,
//                         splashFactory: NoSplash.splashFactory,
//                         overlayColor: const WidgetStatePropertyAll(Colors.transparent),
//                         splashBorderRadius: BorderRadius.circular(8),
//                         labelColor: AppColor.appBackgroundColor,
//                         unselectedLabelColor: AppColor.secondaryTextColor,
//                         dividerColor: Colors.transparent,
//                         indicatorColor: AppColor.primaryColor,
//                         indicator: BoxDecoration(
//                           borderRadius: BorderRadius.circular(6),
//                           color: AppColor.primaryColor,
//                         ),
//                         labelStyle: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w900,
//                           fontFamily: AppFonts.primaryFont,
//                         ),
//                         unselectedLabelStyle: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w100,
//                           fontFamily: AppFonts.primaryFont,
//                         ),
//                         tabs: const [
//                           Tab(text: AppStrings.bookedText),
//                           Tab(text: AppStrings.completedText),
//                           Tab(text: AppStrings.cancelledText),
//                         ],
//                       ),
//                     ),
//                     Expanded(
//                       child: TabBarView(
//                         physics: const NeverScrollableScrollPhysics(),
//                         children: [
//                           AppointmentBookedScreenView(),
//                           AppointmentCompletedScreenView(),
//                           AppointmentCancelledScreenView(),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//         Obx(() =>
//         bookingBookedController.isLoading.value ||
//             bookingCancelledController.isLoading.value ||
//             bookingCompletedController.isLoading.value
//             ? appLoaderWidget()
//             : const SizedBox.shrink()
//         ),
//       ],
//     );
//   }
// }