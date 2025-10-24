import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_completed_history_model/customer_completed_history_model.dart';
import 'package:intl/intl.dart';

class AppointmentCompletedScreenController extends GetxController {
  var isSelected = false.obs;
  var isLoading = false.obs;
  List<Completed> filteredBookings = [];
// Format current date as "2025-04-16T00:00:00-0000"
  final formattedDate =
      DateFormat("yyyy-MM-dd").format(DateTime.now()) + "T23:59:00-0000";

  var currentPage = 1;
  var totalPages = 1;
  var isLoadingMore = false.obs;
  final ScrollController scrollController = ScrollController();

  void backIconTapAction() {
    Get.back();
  }

  void serviceDescriptionTapAction() {
    Get.toNamed(AppRoutes.serviceDescriptionScreen);
  }

  @override
  void onInit() {
    super.onInit();
    appointmentsCompleted(context: Get.context!);
    setupScrollController();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  // Your new scroll controller setup
  void setupScrollController() {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent * 0.8) {
        loadMoreAppointments();
      }
    });
  }

  // New method to handle loading more appointments
  void loadMoreAppointments() {
    if (!isLoadingMore.value && currentPage < totalPages && !isLoading.value) {
      appointmentsCompleted(context: Get.context!, loadMore: true);
    }
  }

  // @override
  // void onClose() {
  //   // Don't forget to dispose the scroll controller
  //   scrollController.removeListener(_scrollListener);
  //   scrollController.dispose();
  //   super.onClose();
  // }

  // void _scrollListener() {
  //   // If we're within 200 pixels of the bottom, load more data
  //   if (scrollController.position.pixels >=
  //       scrollController.position.maxScrollExtent - 200) {
  //     if (!isLoadingMore.value &&
  //         currentPage <= totalPages &&
  //         !isLoading.value) {
  //       appointmentsCompleted(context: Get.context!, loadMore: true);
  //     }
  //   }
  // }

//   void _scrollListener() {
//   if (!scrollController.hasClients) return;

//   // Calculate distance from bottom
//   final maxScroll = scrollController.position.maxScrollExtent;
//   final currentScroll = scrollController.position.pixels;
//   final threshold = 200.0;

//   // Load more if within threshold and conditions are met
//   if (maxScroll - currentScroll <= threshold &&
//       !isLoadingMore.value &&
//       currentPage < totalPages &&
//       !isLoading.value) {
//     appointmentsCompleted(context: Get.context!, loadMore: true);
//   }
// }

  Future<void> appointmentsCompleted(
      {required BuildContext context,
      bool loadMore = false,
      DateTime? datentime,
      bool isRetrying = false}) async {
    if ((loadMore && isLoadingMore.value) || (!loadMore && isLoading.value)) {
      return;
    }
    try {
      if (!loadMore) {
        isLoading.value = true;
        currentPage = 1; // Reset to first page on refresh
      } else {
        isLoadingMore.value = true;
      }
      update();
      // isLoading.value = true;
      // update();
      // await loginGuestUserAndFetchAccessToken(context: context);
      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getAccessToken();
      var customerID = appPreferences.getCustomerID();
      debugPrint("Customer ID: $customerID");
      debugPrint("Access Token: $accessToken");
      debugPrint("formattedDate: $formattedDate");

      var response = await apiService.simplePostRequest(
        // context: Get.context!,
        endpoint: "${ApiConstants.baseUrlCustom}${ApiConstants.customCompletedHistory}",
        // headers: {
        //   "Ocp-Apim-Subscription-Key": subscriptionKey,
        // },
        // contentType: "application/json",
        payload: {
          "LocationID": locationId,
          "access_token": accessToken,
          // "FromStartDateOffset": "2000-02-01T00:00:00-0000",
          // "ToStartDateOffset": formattedDate,
          "CustomerID": customerID,
          "FromStartDateOffset": null,
          "ToStartDateOffset": null,
          "UsePaging": true,
          "PageNumber": currentPage,
          "PageSize": 10,
          "AppointmentStatusID": 5,
          "SortBy": [
            {"SortBy": "StartDateTime", "SortDirection": 1}
          ]
        },
        successFromJson: (json) => CustomerCompletedHistoryModel.fromJson(json),
      );
      debugPrint("API Completed Response: ${response.results}");
      if (response.errorMessage != null) {
        debugPrint("API Error: ${response.errorMessage}");

        // Handle token expiry with string comparison
        if (response.errorCode == "1000" &&
            response.errorMessage == "invalid access token" &&
            !isRetrying) {
          debugPrint("Access token expired. Refreshing and retrying...");

          if (context.mounted) {
            // Get the existing booked controller instance
            final bookedController =
                Get.find<AppointmentBookedScreenController>();
            await bookedController.loginUserToRefreshLoginAccessToken(
                context: context);

            if (context.mounted) {
              // Reset loading states to prevent lock-up
              isLoading.value = false;
              isLoadingMore.value = false;
              update();

              // Call the method again with retry flag
              await appointmentsCompleted(
                  context: context,
                  loadMore: loadMore,
                  datentime: datentime,
                  isRetrying: true);
              return; // Important: return early
            }
          }
        }

        // if (response.errorMessage != null) {
        //   debugPrint("API Error: ${response.errorMessage}");
        //   // Handle invalid token and retry once
        //   if (response.errorMessage == "invalid access token" && !isRetrying) {
        //     debugPrint("Access token expired. Refreshing and retrying...");
        //     if (context.mounted) {
        //       await Get.put(AlmostThereScreenController()
        //           .loginUserToRefreshLoginAccessToken(context: context));
        //     }
        //     if (context.mounted) {
        //       await appointmentsCompleted(context: context, isRetrying: true);
        //     }
        //     return;
        //   }
      } else {
        final newBookings = response.results!.where((booking) {
          final statusName = booking.status?.name;
          return statusName == 'Paid/Complete';
        }).toList();

        if (loadMore) {
          // Append new bookings to existing list
          filteredBookings.addAll(newBookings);
        } else {
          // Replace existing list with new bookings
          filteredBookings = newBookings;
        }

        // Set total pages based on the API response
        totalPages = (response.totalResultsCount ?? 0) ~/ 5 +
            ((response.totalResultsCount ?? 0) % 5 > 0 ? 1 : 0);

        // Increment page for next load if there are more pages
        if (currentPage < totalPages) {
          currentPage++;
        }
      }

      debugPrint("Filtered Bookings Length: ${filteredBookings.length}");
    } catch (error) {
      debugPrint("Login Exception appointments Completed: $error");
      if (error.toString().contains('502') && !isRetrying) {
        debugPrint("Received 502 Bad Gateway. Retrying...");
        if (context.mounted) {
          await Get.put(AlmostThereScreenController()
              .loginUserToRefreshLoginAccessToken(context: context));
        }
        await Future.delayed(const Duration(seconds: 2)); // Optional backoff
        if (context.mounted) {
          await appointmentsCompleted(context: context, isRetrying: true);
        }
        return;
      }
    } finally {
      if (!loadMore) {
        isLoading.value = false;
      } else {
        isLoadingMore.value = false;
      }
      update();
      // isLoading.value = false;
      // update();
    }
  }

  void showAddOnsDialog({
    required BuildContext context,
    required Completed booking,
  }) {
    final addons = booking.addOnItems ?? [];

    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(
            vertical: screenUtils.height(context: context) / 10,
            horizontal: screenUtils.width(context: context) / 20,
          ),
          elevation: 5,
          backgroundColor: AppColor.appBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              // Max height to prevent dialog from overflowing the screen
              maxHeight: screenUtils.height(context: context) * 0.8,
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: screenUtils.height(context: context) / 30,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min, // Dynamic height
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: screenUtils.width(context: context) / 20),
                      child: Row(
                        children: [
                          appTextWidget(
                            context: context,
                            text: AppStrings.addOnsText,
                            fontWeight: FontWeight.bold,
                            textSize: 18,
                          ),
                          Spacer(),
                          GestureDetector(
                            onTap: () {
                              Get.back();
                            },
                            child: Container(
                              color: Colors.transparent,
                              height: 16,
                              width: 16,
                              child: Image.asset(AppIcons.cancelIcon),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: screenUtils.height(context: context) / 30),
                    ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: addons.length,
                      itemBuilder: (context, index) {
                        final addOn = addons[index];
                        final name = addOn.name ?? 'No name';
                        final price = addOn.tagPrice?.amount
                                .toString()
                                .replaceAll(RegExp(r'\.0$'), '') ??
                            '0';
                        final image =
                            ""; // Add image property if available in your AddOnItem model

                        return Container(
                          margin: EdgeInsets.symmetric(
                              horizontal:
                                  screenUtils.width(context: context) / 30),
                          padding: EdgeInsets.symmetric(
                              vertical:
                                  screenUtils.height(context: context) / 180,
                              horizontal:
                                  screenUtils.width(context: context) / 50),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColor.appBackgroundColor,
                            boxShadow: [
                              BoxShadow(
                                color: AppColor.appSecondaryBackgroundColor
                                    .withAlpha(28),
                                blurRadius: 5,
                                offset: Offset(0, 0),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: appNetworkImageWidget(
                                            fit: BoxFit.cover,
                                            imageUrl: image,
                                            context: context,
                                            imageHeight: screenUtils.height(
                                                    context: context) /
                                                18,
                                            imageWidth: screenUtils.width(
                                                    context: context) /
                                                8,
                                            errorWidgetContainerHeight:
                                                screenUtils.height(
                                                        context: context) /
                                                    18,
                                            errorWidgetContainerWidth:
                                                screenUtils.width(
                                                        context: context) /
                                                    8,
                                            errorImageScale: 3,
                                          ),
                                        ),
                                        SizedBox(width: 8),
                                        Expanded(
                                          child: appTextWidget(
                                            context: context,
                                            text: name,
                                            fontWeight: FontWeight.w500,
                                            // Removed textOverflow to allow wrapping
                                          ),
                                        ),
                                        SizedBox(
                                            width:
                                                8), // Small spacing between name and price
                                        appTextWidget(
                                          context: context,
                                          text: "\$$price",
                                          textColor: AppColor.primaryTextColor
                                              .withAlpha(115),
                                          fontWeight: FontWeight.bold,
                                          textSize: 14,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(
                        height: screenUtils.height(context: context) / 40,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // void showAddOnsDialog({
  //   required BuildContext context,
  //   required Completed booking,
  // }) {
  //   final addons = booking.addOnItems ?? [];

  //   showDialog(
  //     barrierDismissible: true,
  //     context: context,
  //     builder: (BuildContext context) {
  //       return Dialog(
  //         insetPadding: EdgeInsets.symmetric(
  //           vertical: screenUtils.height(context: context) / 10,
  //           horizontal: screenUtils.width(context: context) / 20,
  //         ),
  //         elevation: 5,
  //         backgroundColor: AppColor.appBackgroundColor,
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(16),
  //         ),
  //         child: ConstrainedBox(
  //           constraints: BoxConstraints(
  //             // Max height to prevent dialog from overflowing the screen
  //             maxHeight: screenUtils.height(context: context) * 0.8,
  //           ),
  //           child: SingleChildScrollView(
  //             child: Padding(
  //               padding: EdgeInsets.symmetric(
  //                 vertical: screenUtils.height(context: context) / 30,
  //               ),
  //               child: Column(
  //                 mainAxisSize: MainAxisSize.min, // Dynamic height
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Padding(
  //                     padding: EdgeInsets.symmetric(
  //                         horizontal: screenUtils.width(context: context) / 20),
  //                     child: Row(
  //                       children: [
  //                         appTextWidget(
  //                           context: context,
  //                           text: AppStrings.addOnsText,
  //                           fontWeight: FontWeight.bold,
  //                           textSize: 18,
  //                         ),
  //                         Spacer(),
  //                         GestureDetector(
  //                           onTap: () {
  //                             Get.back();
  //                           },
  //                           child: Container(
  //                             color: Colors.transparent,
  //                             height: 16,
  //                             width: 16,
  //                             child: Image.asset(AppIcons.cancelIcon),
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                   SizedBox(height: screenUtils.height(context: context) / 30),
  //                   ListView.separated(
  //                     physics: NeverScrollableScrollPhysics(),
  //                     shrinkWrap: true,
  //                     itemCount: addons.length,
  //                     itemBuilder: (context, index) {
  //                       final addOn = addons[index];
  //                       final name = addOn.name ?? 'No name';
  //                       final price = addOn.tagPrice?.amount
  //                               .toString()
  //                               .replaceAll(RegExp(r'\.0$'), '') ??
  //                           '0';
  //                       final image =
  //                           ""; // Add image property if available in your AddOnItem model

  //                       return Container(
  //                         margin: EdgeInsets.symmetric(
  //                             horizontal:
  //                                 screenUtils.width(context: context) / 30),
  //                         padding: EdgeInsets.symmetric(
  //                             vertical:
  //                                 screenUtils.height(context: context) / 180,
  //                             horizontal:
  //                                 screenUtils.width(context: context) / 50),
  //                         decoration: BoxDecoration(
  //                           borderRadius: BorderRadius.circular(8),
  //                           color: AppColor.appBackgroundColor,
  //                           boxShadow: [
  //                             BoxShadow(
  //                               color: AppColor.appSecondaryBackgroundColor
  //                                   .withAlpha(28),
  //                               blurRadius: 5,
  //                               offset: Offset(0, 0),
  //                             ),
  //                           ],
  //                         ),
  //                         child: Row(
  //                           children: [
  //                             ClipRRect(
  //                               borderRadius: BorderRadius.circular(8),
  //                               child: appNetworkImageWidget(
  //                                 fit: BoxFit.cover,
  //                                 imageUrl: image,
  //                                 context: context,
  //                                 imageHeight:
  //                                     screenUtils.height(context: context) / 18,
  //                                 imageWidth:
  //                                     screenUtils.width(context: context) / 8,
  //                                 errorWidgetContainerHeight:
  //                                     screenUtils.height(context: context) / 18,
  //                                 errorWidgetContainerWidth:
  //                                     screenUtils.width(context: context) / 8,
  //                                 errorImageScale: 3,
  //                               ),
  //                             ),
  //                             SizedBox(
  //                                 width:
  //                                     screenUtils.width(context: context) / 35),
  //                             Container(
  //                               width:
  //                                   screenUtils.width(context: context) / 2.5,
  //                               alignment: Alignment.centerLeft,
  //                               child: appTextWidget(
  //                                 textOverflow: TextOverflow.ellipsis,
  //                                 context: context,
  //                                 text: name,
  //                                 fontWeight: FontWeight.w500,
  //                               ),
  //                             ),
  //                             Spacer(),
  //                             appTextWidget(
  //                               context: context,
  //                               text: "\$$price",
  //                               textColor:
  //                                   AppColor.primaryTextColor.withAlpha(115),
  //                               fontWeight: FontWeight.bold,
  //                               textSize: 14,
  //                             ),
  //                           ],
  //                         ),
  //                       );
  //                     },
  //                     separatorBuilder: (context, index) => SizedBox(
  //                       height: screenUtils.height(context: context) / 40,
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }
}
