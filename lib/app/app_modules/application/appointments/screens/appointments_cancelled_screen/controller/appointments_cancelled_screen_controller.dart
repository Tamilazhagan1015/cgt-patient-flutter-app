import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_cancelled_history_model/customer_cancelled_history_model.dart';
import 'package:intl/intl.dart';

class AppointmentCancelledScreenController extends GetxController {
  var isSelected = false.obs;
  var isLoading = false.obs;
  List<Cancelled> filteredBookings = [];

  final formattedDate =
      "${DateFormat("yyyy-MM-dd").format(DateTime.now())}T23:59:00-0000";
  var currentPage = 1;
  var totalPages = 1;
  var isLoadingMore = false.obs;
  final ScrollController scrollController = ScrollController();

  void backIconTapAction() {
    Get.back();
  }

  @override
  void onInit() {
    super.onInit();
    appointmentsCancelled(context: Get.context!);
    setupScrollController();
  }

  @override
  void onClose() {
    scrollController.removeListener(() {});
    scrollController.dispose();
    super.onClose();
  }

  void setupScrollController() {
    scrollController.addListener(() {
      // This will trigger loading more data when the user scrolls to 80% of the list
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent * 0.8) {
        loadMoreAppointments();
      }
    });
  }

  Future<void> loadMoreAppointments() async {
    // Only load more if we're not already loading and there are more pages to load
    if (currentPage < totalPages && !isLoadingMore.value && !isLoading.value) {
      await appointmentsCancelled(context: Get.context!, loadMore: true);
    }
  }

  Future<void> appointmentsCancelled({
    required BuildContext context,
    bool loadMore = false,
    DateTime? datentime,
    bool isRetrying = false,
  }) async {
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
      debugPrint("formattedDate: $formattedDate");
      // await loginGuestUserAndFetchAccessToken(context: context);

      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getAccessToken();
      var customerID = appPreferences.getCustomerID();

      debugPrint("Customer ID: $customerID");
      debugPrint("Access Token: $accessToken");

      var response = await apiService.simplePostRequest(
        // context: Get.context!,
        endpoint: "${ApiConstants.baseUrlCustom}${ApiConstants.customCancelledHistory}",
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
          "AppointmentStatusID": 6,
          "SortBy": [
            {"SortBy": "StartDateTime", "SortDirection": 1}
          ]
        },
        successFromJson: (json) => CustomerCancelledHistoryModel.fromJson(json),
      );
      debugPrint("API Response: $response");
      if (response.errorMessage != null) {
        debugPrint("API Error: ${response.errorMessage}");

        // Handle token expiry with string comparison
        if (response.errorCode == "1000" &&
            response.errorMessage == "invalid access token" &&
            !isRetrying) {
          debugPrint("Access token expired. Refreshing and retrying...");

          if (context.mounted) {
            // Get the existing booked controller instance instead of creating a new one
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
              await appointmentsCancelled(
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
        //   if (response.errorCode == 1000 &&
        //       response.errorMessage == "invalid access token" &&
        //       !isRetrying) {
        //     debugPrint("Access token expired. Refreshing and retrying...");
        //     if (context.mounted) {
        //       await Get.put(AlmostThereScreenController()
        //           .loginUserToRefreshLoginAccessToken(context: context));
        //     }
        //     if (context.mounted) {
        //       await appointmentsCancelled(context: context, isRetrying: true);
        //     }
        //     return;
        //   }
      } else {
        final newBookings = response.results!.where((booking) {
          final statusName = booking.status.name?.toLowerCase();
          ;
          return statusName == 'cancelled' || statusName == 'no show';
        }).toList();
        totalPages = (response.totalResultsCount ?? 0) ~/ 5 +
            ((response.totalResultsCount ?? 0) % 5 > 0 ? 1 : 0);
        // Update bookings based on load type
        if (loadMore) {
          // Append new bookings to existing list
          filteredBookings.addAll(newBookings);
        } else {
          // Replace existing list with new bookings
          filteredBookings = newBookings;
        }
        // Only increment page if we have more pages and got data
        if (newBookings.isNotEmpty && currentPage < totalPages) {
          currentPage++;
        }
      }
      // // UPDATE BOOKINGS BASED ON LOAD TYPE
      // if (loadMore) {
      //   // Append new bookings to existing list
      //   filteredBookings.addAll(newBookings);
      // } else {
      //   // Replace existing list with new bookings
      //   filteredBookings = newBookings;
      // }

      // // INCREMENT PAGE FOR NEXT LOAD
      // if (currentPage < totalPages) {
      //   currentPage++;
      // }
      // }

      debugPrint("Filtered Bookings Length: ${filteredBookings.length}");
    } catch (error) {
      debugPrint("Login Exception appointments Cancelled: $error");
      if (error.toString().contains('502') && !isRetrying) {
        debugPrint("Received 502 Bad Gateway. Retrying...");
        if (context.mounted) {
          await Get.put(AlmostThereScreenController()
              .loginUserToRefreshLoginAccessToken(context: context));
        }
        await Future.delayed(const Duration(seconds: 2)); // Optional backoff
        if (context.mounted) {
          await appointmentsCancelled(context: context, isRetrying: true);
        }
        return;
      }
    } finally {
      if (!loadMore) {
        isLoading.value = false;
      } else {
        isLoadingMore.value = false;
      }
      // isLoading.value = false;
      update();
    }
  }

  void showAddOnsDialog({
    required BuildContext context,
    required Cancelled booking,
    bool hidePrice = false,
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
                                      mainAxisAlignment: hidePrice
                                          ? MainAxisAlignment.start
                                          : MainAxisAlignment.spaceBetween,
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
                                        SizedBox(
                                          width: 8,
                                        ),
                                        Expanded(
                                          child: appTextWidget(
                                            context: context,
                                            text: name,
                                            fontWeight: FontWeight.w500,
                                            // Removed textOverflow to allow wrapping
                                          ),
                                        ),
                                        if (!hidePrice) ...[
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
  //  void showAddOnsDialog({
  //   required BuildContext context,
  //   required Cancelled booking,
  //    bool hidePrice = false,
  //  }) {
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
  //                             if (!hidePrice)
  //                               appTextWidget(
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
