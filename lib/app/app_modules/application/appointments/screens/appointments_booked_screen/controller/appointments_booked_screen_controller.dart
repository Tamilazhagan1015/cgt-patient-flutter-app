import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_appointment_cancel/customer_appointment_cancel.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_booked_history_model/customer_booked_history_model.dart';
import 'package:intl/intl.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

class AppointmentBookedScreenController extends GetxController {
  var isSelected = false.obs;
  var isLoading = false.obs;
  List<Booking> filteredBookings = [];
  final formattedDate =
      DateFormat("yyyy-MM-dd").format(DateTime.now()) + "T23:59:00-0000";

  var currentPage = 1;
  var totalPages = 1;
  var isLoadingMore = false.obs;
  var isHasMore = false.obs;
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
    appointmentsBooked(context: Get.context!);
    setupScrollController();
  }

  @override
  void onClose() {
    scrollController.removeListener(() {});
    scrollController.dispose();
    super.onClose();
  }

  void reloadPage() {
    filteredBookings.clear();
    appointmentsBooked(context: Get.context!);
  }

  void setupScrollController() {
    scrollController.addListener(() {
      // Trigger when we're close to the end, not exactly at the end
      // This detects when we're within 80% of the max scroll distance
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent * 0.8) {
        loadMoreAppointments();
      }
    });
  }

  // Future<void> loadMoreAppointments() async {
  //   if (currentPage < totalPages && !isLoadingMore.value) {
  //     currentPage++;
  //     await appointmentsBooked(context: Get.context!, loadMore: true);
  //   }
  // }

  Future<void> loadMoreAppointments() async {
    // Don't load more if we're already loading or if we've reached the end
    if (currentPage < totalPages &&
        !isLoadingMore.value &&
        !isLoading.value &&
        isHasMore.value) {
      await appointmentsBooked(context: Get.context!, loadMore: true);
    }
  }

  // Future<void> appointmentsBooked({
  //   required BuildContext context,
  //   bool loadMore = false,
  //   DateTime? datentime,
  //   bool isRetrying = false,
  // }) async {
  //   if ((loadMore && isLoadingMore.value) || (!loadMore && isLoading.value)) {
  //     return;
  //   }
  //   try {
  //     if (!loadMore) {
  //       isLoading.value = true;
  //       currentPage = 1; // Reset to first page on refresh
  //     } else {
  //       isLoadingMore.value = true;
  //     }
  //     update();
  //     // isLoading.value = true;
  //     // update();
  //     var locationId = BookerApiConfig.cgtAestheticsLocationID;
  //     var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
  //     var accessToken = appPreferences.getAccessToken();
  //     var customerID = appPreferences.getCustomerID();
  //     debugPrint("Customer ID: $customerID");
  //     debugPrint("Access Token: $accessToken");
  //     debugPrint("Formatted Date: $formattedDate");
  //     var response = await apiService.simplePostRequest(
  //       endpoint: "${ApiConstants.baseUrlCustomBookedHistory}",
  //       payload: {
  //         "LocationID": locationId,
  //         "access_token": accessToken,
  //         "CustomerID": customerID,
  //         "FromStartDateOffset": null,
  //         "ToStartDateOffset": null,
  //         "UsePaging": true,
  //         "PageNumber": currentPage,
  //         "PageSize": 10,
  //         "AppointmentStatusID": 2,
  //         "SortBy": [
  //           {"SortBy": "StartDateTime", "SortDirection": 1}
  //         ]
  //       },
  //       successFromJson: (json) => CustomerBookedHistoryModel.fromJson(json),
  //     );
  //     if (response.errorMessage != null) {
  //       debugPrint("API Error: ${response.errorMessage}");
  //       // Handle token expiry
  //       if (response.errorCode == 1000 &&
  //           response.errorMessage == "invalid access token" &&
  //           !isRetrying) {
  //         debugPrint("Access token expired. Refreshing and retrying...");
  //         if (context.mounted) {
  //           await Get.put(AlmostThereScreenController())
  //               .loginUserToRefreshLoginAccessToken(context: context);
  //           await appointmentsBooked(context: context, isRetrying: true);
  //         }
  //         return;
  //       }
  //     } else {
  //       // totalPages = response.totalPages;
  //       // totalItems = response.totalItems;
  //       final newBookings = response.results!.where((booking) {
  //         final statusName = booking.status.name;
  //         return statusName == 'Booked' || statusName == 'Confirmed';
  //       }).toList();
  //       // Update bookings based on load type
  //       if (loadMore) {
  //         // Append new bookings to existing list
  //         filteredBookings.addAll(newBookings);
  //       } else {
  //         // Replace existing list with new bookings
  //         filteredBookings = newBookings;
  //       }
  //       // Set total pages based on the API response
  //       totalPages = (response.totalResultsCount ?? 0) ~/ 5 +
  //           ((response.totalResultsCount ?? 0) % 5 > 0 ? 1 : 0);
  //       // Only increment page if we got new data
  //       if (newBookings.isNotEmpty && currentPage < totalPages) {
  //         currentPage++;
  //       }
  //       // UPDATE BOOKINGS BASED ON LOAD TYPE
  //       // if (loadMore) {
  //       //   // Append new bookings to existing list
  //       //   filteredBookings.addAll(newBookings);
  //       // } else {
  //       //   // Replace existing list with new bookings
  //       //   filteredBookings = newBookings;
  //       // }
  //       // // INCREMENT PAGE FOR NEXT LOAD
  //       // if (currentPage < totalPages) {
  //       //   currentPage++;
  //       // }
  //       // debugPrint("Customer Appointment Booking API Called Successfully");
  //       // filteredBookings = response.results!.where((booking) {
  //       //   final statusName = booking.status.name;
  //       //   return statusName == 'Booked' || statusName == 'Confirmed';
  //       // }).toList();
  //     }
  //     debugPrint("Filtered Bookings Length: ${filteredBookings.length}");
  //   } catch (error) {
  //     final errorMessage = error.toString();
  //     debugPrint("Login Exception appointments Booked -->: $errorMessage");
  //     // Retry once on 502 error
  //     if (errorMessage.contains('502') && !isRetrying) {
  //       debugPrint("Received 502 Bad Gateway. Retrying...");
  //       if (context.mounted) {
  //         await Get.put(AlmostThereScreenController()
  //             .loginUserToRefreshLoginAccessToken(context: context));
  //       }
  //       await Future.delayed(const Duration(seconds: 2)); // Optional backoff
  //       if (context.mounted) {
  //         await appointmentsBooked(context: context, isRetrying: true);
  //       }
  //       return;
  //     }
  //   } finally {
  //     isLoading.value = false;
  //     isLoadingMore.value = false;
  //     update();
  //   }
  // }

  Future<void> loginUserToRefreshLoginAccessToken(
      {required BuildContext context}) async {
    try {
      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var email = await appSecuredPreferences.retrieveEmailAddress();
      var password = await appSecuredPreferences.retrievePassword();
      var clientId = BookerApiConfig.clientID.trim();
      var clientSecret = BookerApiConfig.clientSecret.trim();
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();

      debugPrint(
          "loginUserToRefreshLoginAccessToken Email: $email, loginUserToRefreshLoginAccessToken Password:$password");

      var response = await apiService.performAuthenticationPostRequest(
        endpoint: ApiConstants.customerLoginEndpoint,
        headers: {
          "Cache-Control": "no-cache",
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/json",
        credentials: {
          "LocationID": locationId,
          "Email": email,
          "Password": password,
          "client_id": clientId,
          "client_secret": clientSecret,
        },
        successFromJson: (json) => CustomerLoginModel.fromJson(json),
      );

      if (context.mounted && response.accessToken != null) {
        await appPreferences.setAccessToken(accessToken: response.accessToken!);
        debugPrint("Access token refreshed successfully.");
      } else {
        debugPrint("Login refresh failed: ${response.error}");
      }
    } catch (error) {
      // appLoadingController.hideLoading2();
      isLoading.value = false;
      debugPrint("Login refresh exception: $error");
    }
  }

  Future<void> appointmentsBooked({
    required BuildContext context,
    bool loadMore = false,
    DateTime? datentime,
    bool isRetrying = false,
  }) async {
    if ((loadMore && isLoadingMore.value) || (!loadMore && isLoading.value)) {
      return;
    }
    try {
      // Set loading state
      if (!loadMore) {
        isLoading.value = true;
        currentPage = 1; // Reset to first page on refresh
        update();
      } else {
        isLoadingMore.value = true;
        update();
      }
      update();

      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();

      // Get the CURRENT token - Important to fetch fresh token here in case it was refreshed
      // var accessToken = "bf9bff20-d38c-43a0-9f7d-462b8e49dd26";
      var accessToken = appPreferences.getAccessToken();
      var customerID = appPreferences.getCustomerID();

      debugPrint("Customer ID: $customerID");
      debugPrint("Access Token: $accessToken");
      debugPrint("Formatted Date: $formattedDate");

      var response = await apiService.simplePostRequest(
        endpoint:
            "${ApiConstants.baseUrlCustom}${ApiConstants.customBookedHistory}",
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        payload: {
          "LocationID": locationId,
          "access_token": accessToken, // Using the freshly fetched token
          "CustomerID": customerID,
          "FromStartDateOffset": null,
          "ToStartDateOffset": null,
          "UsePaging": true,
          "PageNumber": currentPage,
          "PageSize": 10,
          "AppointmentStatusID": 2,
          "SortBy": [
            {"SortBy": "StartDateTime", "SortDirection": 1}
          ]
        },
        successFromJson: (json) => CustomerBookedHistoryModel.fromJson(json),
      );

      // Check for token error
      if (response.errorMessage != null) {
        debugPrint("API Error: ${response.errorMessage}");

        // Handle token expiry
        if (response.errorCode ==
                "1000" && // Make sure it's a string comparison
            response.errorMessage == "invalid access token" &&
            !isRetrying) {
          debugPrint("Access token expired. Refreshing and retrying...");

          if (context.mounted) {
            await loginUserToRefreshLoginAccessToken(context: context);
            if (context.mounted) {
              // Reset loading states to prevent lock-up
              isLoading.value = false;
              isLoadingMore.value = false;
              update();
              // Call the method again with retry flag
              await appointmentsBooked(
                  context: context,
                  loadMore: loadMore,
                  datentime: datentime,
                  isRetrying: true);
              return; // Important: return early to prevent further processing
            } else {
              // Handle refresh failure - maybe redirect to login
              debugPrint("Token refresh failed");
              // Add code to handle failed refresh (e.g., redirect to login)
            }
          }
        } else {
          // Handle other API errors
          debugPrint("Non-token related API error: ${response.errorMessage}");
          // You could show an error message to the user here
        }
      } else {
        // Process successful response
        final newBookings = response.results!.where((booking) {
          final statusName = booking.status.name;
          return statusName == 'Booked' || statusName == 'Confirmed' || statusName == 'Guest Checked-in';
        }).toList();

        // Update bookings based on load type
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

        // Only increment page if we got new data
        if (newBookings.isNotEmpty && currentPage < totalPages) {
          currentPage++;
        }
      }

      if (filteredBookings.length < (response.totalResultsCount ?? 0)) {
        isHasMore.value = true;
      } else {
        isHasMore.value = false;
      }
    } catch (error) {
      final errorMessage = error.toString();
      debugPrint("Exception in appointmentsBooked: $errorMessage");
      // Retry once on network errors
      if ((errorMessage.contains('1000') ||
              errorMessage.contains('invalid access token') ||
              errorMessage.contains('connection failed')) &&
          !isRetrying) {
        debugPrint("Network error detected. Retrying...");
        if (context.mounted) {
          // Try to refresh token on network error as well
          // final refreshController = Get.find<AlmostThereScreenController>();
          await loginUserToRefreshLoginAccessToken(context: context);
        }
        await Future.delayed(const Duration(seconds: 2)); // Backoff
        if (context.mounted) {
          // Reset loading states
          isLoading.value = false;
          isLoadingMore.value = false;
          update();
          await appointmentsBooked(
              context: context,
              loadMore: loadMore,
              datentime: datentime,
              isRetrying: true);
          return; // Important: return early
        }
      } else if (isRetrying) {
        // If already retrying and still failing, show error to user
        // You could add code here to show an error message
        debugPrint("Request failed even after retry");
      }
    } finally {
      // Only set loading states to false if we're not in a retry cycle
      // that's already returning early
      isLoading.value = false;
      isLoadingMore.value = false;
      update();
    }
  }

  // void showAddOnsDialog({
  //   required BuildContext context,
  //   required Booking booking,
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

  void showAddOnsDialog({
    required BuildContext context,
    required Booking booking,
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
                                          CrossAxisAlignment.start,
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
                                        Flexible(
                                          child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: appTextWidget(
                                                context: context,
                                                text: name,
                                                fontWeight: FontWeight.w500,
                                                textAlign: TextAlign.left,
                                                // Remove textOverflow to allow wrapping
                                              )),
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

/*  Future<void> cancelAppointment({
    required BuildContext context,
    int? id,
    bool isRetrying = false,
  }) async {
    debugPrint("Cancel Appointment ID: $id");
    final startTime = DateTime.now();

    try {
      isLoading.value = true;
      update();

      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getAccessToken();

      var response = await apiService.performPutRequest(
        context: Get.context!,
        endpoint: ApiConstants.customerAppointmentCancel,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/json",
        payload: {
          "access_token": accessToken,
          "ID": id,
          "SkipItemsForOtherAppointmentsInGroup": true,
          "ShowAppointmentIconFlags": false,
          "RequireCancellationReason": false,
          "IncludeFieldValuesInResults": true,
          "ChargeNow": false,
        },
        successFromJson: (json) => AppointmentCancel.fromJson(json),
      );
      debugPrint("API Response: $response");

      if (response.errorMessage == "invalid access token" && !isRetrying) {
        debugPrint("Access token expired. Refreshing and retrying...");

        if (context.mounted) {
          // await Get.put(AlmostThereScreenController())
          //     .loginUserToRefreshLoginAccessToken(context: context);
          await loginUserToRefreshLoginAccessToken(context: context);
        }
        if (context.mounted) {
          await cancelAppointment(context: context, id: id, isRetrying: true);
        }
        Get.back(); // Close the dialog
        return;
      } else {
        final opStart = DateTime.now();
        debugPrint("Starting appointmentsCancelled and appointmentsBooked");
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          await appointmentsBooked(context: context);
          update();
        });

        final opEnd = DateTime.now();
        debugPrint(
            "Operations took: ${opEnd.difference(opStart).inMilliseconds} ms");
      }
    } catch (error) {
      debugPrint("Cancel Appointment Exception: $error");
    } finally {
      isLoading.value = false;

      update();
      final totalTime = DateTime.now().difference(startTime).inMilliseconds;
      debugPrint("Total cancelAppointment time: ${totalTime} ms");
    }
  }*/

  Future<void> cancelAppointment({
    required BuildContext context,
    int? id,
    bool isRetrying = false,
    required String serviceName,
  }) async {
    debugPrint("Cancel Appointment ID: $id");
    final startTime = DateTime.now();

    try {
      isLoading.value = true;

      final subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      final accessToken = appPreferences.getAccessToken();

      final response = await apiService.performPutRequest(
        context: Get.context!,
        endpoint: ApiConstants.customerAppointmentCancel,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/json",
        payload: {
          "access_token": accessToken,
          "ID": id,
          "SkipItemsForOtherAppointmentsInGroup": true,
          "ShowAppointmentIconFlags": false,
          "RequireCancellationReason": false,
          "IncludeFieldValuesInResults": true,
          "ChargeNow": false,
        },
        successFromJson: (json) => AppointmentCancel.fromJson(json),
      );

      debugPrint("API Response: $response");

      if (response.errorMessage == "invalid access token" && !isRetrying) {
        debugPrint("Access token expired. Refreshing and retrying...");

        if (context.mounted) {
          await loginUserToRefreshLoginAccessToken(context: context);
        }
        if (context.mounted) {
          await cancelAppointment(
              context: context,
              id: id,
              serviceName: serviceName,
              isRetrying: true);
        }

        // Safely close dialog if open
        if (Get.isDialogOpen ?? false) {
          Get.back();
        }

        return;
      }

      try {
        await OneSignal.Session.addOutcome("appointment_cancelled");
        await OneSignal.User.addTags({
          "appointment_status": "cancelled",
          "service_type": serviceName,
        });
        debugPrint("📲 OneSignal outcome & tags sent successfully (cancel)");
      } catch (e) {
        debugPrint("❌ OneSignal error: $e");
      }
      // Clear previous bookings and refresh observable list if necessary
      filteredBookings.clear();
      refresh(); // If filteredBookings is RxList

      final opStart = DateTime.now();
      debugPrint("Starting appointmentsCancelled and appointmentsBooked");

      final controller = Get.put(AppointmentCancelledScreenController());
      print("appointmentsCancelled Executing");
      await controller.appointmentsCancelled(context: context);
      // Here I kept Future.delayed for 1 milli seconds to avoid flickering issues Don't remove it

      Future.delayed(
        Duration(milliseconds: 1),
        () async {
          print("appointmentsBooked Executing");
          // Don't Use if(context.mounted) Condition to fix Don't use 'BuildContext's across async gaps. because flickering issue will remain.
          await appointmentsBooked(context: context);
        },
      );

      final opEnd = DateTime.now();
      debugPrint(
          "Operations took: ${opEnd.difference(opStart).inMilliseconds} ms");
    } catch (error) {
      debugPrint("Cancel Appointment Exception: $error");
    } finally {
      isLoading.value = false;

      update(); // Final UI update

      final totalTime = DateTime.now().difference(startTime).inMilliseconds;
      debugPrint("Total cancelAppointment time: ${totalTime} ms");
    }
  }

  // void showAppointmentCancelDialog(BuildContext context, int? id) {
  //   showDialog(
  //     barrierDismissible: false,
  //     context: context,
  //     builder: (BuildContext context) {
  //       return Dialog(
  //         elevation: 5,
  //         backgroundColor: AppColor.appBackgroundColor,
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(16),
  //         ),
  //         child: Container(
  //           width: 300, // square shape
  //           height: isIOS ? 300 : 300,
  //           decoration: BoxDecoration(
  //             color: AppColor.appBackgroundColor,
  //             borderRadius: BorderRadius.circular(16),
  //           ),
  //           child: Padding(
  //             padding: const EdgeInsets.symmetric(horizontal: 8.0),
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.center,
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 Image.asset(
  //                   AppImages.cancelAppointmentIcon,
  //                   fit: BoxFit.cover,
  //                   scale: 1.0,
  //                 ),
  //                 SizedBox(height: screenUtils.height(context: context) / 50),
  //                 appTextWidget(
  //                   context: context,
  //                   text: AppStrings.cancelAppointmentPopupTitle,
  //                   fontFamily: AppFonts.primaryFont,
  //                   fontWeight: FontWeight.bold,
  //                   textSize: 17.0,
  //                 ),
  //                 SizedBox(height: screenUtils.height(context: context) / 100),
  //                 Container(
  //                   color: Colors.yellow.shade50,
  //                   padding: EdgeInsets.symmetric(
  //                     horizontal: 8.0,
  //                     vertical: 4.0,
  //                   ),
  //                   margin: EdgeInsets.only(
  //                     left: screenUtils.width(context: context) / 20,
  //                     right: screenUtils.width(context: context) / 25,
  //                   ),
  //                   // color: Colors.green,
  //                   child: appTextWidget(
  //                     textAlign: TextAlign.center,
  //                     context: context,
  //                     text: AppStrings.cancelAppointmentPopupDescription,
  //                     fontFamily: AppFonts.primaryFont,
  //                     fontWeight: FontWeight.normal,
  //                     textColor: AppColor.secondaryTextColor,
  //                     textSize: 14.0,
  //                   ),
  //                 ),
  //                 SizedBox(height: screenUtils.height(context: context) / 65),
  //                 Row(
  //                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                   children: [
  //                     appOutlinedButtonWidget2(
  //                         context: context,
  //                         buttonName: AppStrings.no,
  //                         onPressed: () {
  //                           Get.back();
  //                         }),
  //                     appElevatedButtonWidget2(
  //                         borderRadius: 6,
  //                         context: context,
  //                         onPressed: () {
  //                           debugPrint("Cancel Appointment");
  //                           cancelAppointment(context: context, id: id, serviceName: serviceName);
  //                         },
  //                         buttonName: AppStrings.yes),
  //                   ],
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  void consentFormPendingContainerTapAction(int treatmentId, bool isPending) {
    debugPrint("Consent Form Pending Tapped");
    showConsentFormDialog(treatmentId, isPending);
  }

  void showConsentFormDialog(int? treatmentId, [bool? isPending]) {
    showDialog(
      barrierDismissible: false,
      context: Get.context!,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(
              horizontal: screenUtils.width(context: context) / 16),
          elevation: 5,
          backgroundColor: AppColor.appBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            width: 500, // square shape
            height: isIOS ? 270 : 270,
            decoration: BoxDecoration(
              color: AppColor.appBackgroundColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: screenUtils.height(context: context) / 30,
                ),
                Row(
                  children: [
                    Spacer(),
                    Image.asset(
                      AppImages.consentFormDialogImage,
                      scale: 4,
                    ),
                    Spacer(),
                  ],
                ),
                SizedBox(height: screenUtils.height(context: context) / 25),
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: screenUtils.width(context: context) / 8),
                  width: screenUtils.width(context: context),
                  // color: Colors.green,
                  child: appTextWidget(
                    context: context,
                    text: AppStrings.signConsentFormText,
                    fontFamily: AppFonts.primaryFont,
                    fontWeight: FontWeight.bold,
                    textSize: 18.0,
                  ),
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    appOutlinedButtonWidget3(
                      foregroundColor:
                          AppColor.primaryColor.withValues(alpha: 0.1),
                      borderRadius: 5,
                      textSize: 13,
                      horizontalPadding:
                          screenUtils.width(context: context) / 12,
                      context: context,
                      buttonName:
                          AppStrings.consentFormDialogOutlinedButtonText,
                      onPressed: () {
                        Get.back();
                      },
                    ),
                    SizedBox(width: screenUtils.width(context: context) / 20),
                    appElevatedButtonWidget2(
                      borderRadius: 5,
                      textSize: 13,
                      horizontalPadding:
                          screenUtils.width(context: context) / 12,
                      context: context,
                      buttonName:
                          AppStrings.consentFormDialogElevatedButtonText,
                      onPressed: () async {
                        Get.back();
                        final result = await Get.toNamed(
                            AppRoutes.consentFormScreen,
                            arguments: [treatmentId, isPending, "Booked"]);
                        // Get.toNamed(AppRoutes.consentFormScreen, arguments: [
                        //   treatmentId,
                        //   isPending,
                        // ]);
                        // Refresh data when returning from consent form
                        if (result == true || result == null) {
                          // Assuming the consent form was completed
                          await appointmentsBooked(context: Get.context!);
                        }
                        update();
                      },
                    ),
                  ],
                ),
                SizedBox(
                  height: screenUtils.height(context: context) / 30,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
