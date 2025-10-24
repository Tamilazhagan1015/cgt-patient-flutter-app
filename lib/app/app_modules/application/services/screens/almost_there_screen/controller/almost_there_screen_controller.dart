import 'dart:convert';

import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_appointment_booking_model/customer_appointment_booking_model.dart';
import 'package:intl/intl.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:timezone/timezone.dart' as tz;

class AlmostThereScreenController extends GetxController {
  var isSelected = false.obs;
  var charCount = 0.obs;
  var isLoading = false.obs;
  // late Timer _timer;
  Timer _timer = Timer(Duration.zero, () {});
  var selectedTreatment = ''.obs;
  var cancellationPolicyErrorMessage = ''.obs;
  var notesFieldController = TextEditingController();
  var notesFieldFocusNode = FocusNode();
  var remainingTime = 600.obs;
  var customerAppointmentBookingModel = CustomerAppointmentBookingModel().obs;
  var appointment = Appointment().obs;
  var appointmentTreatmentList = <AppointmentTreatments>[].obs;
  var treatmentName = "".obs;
  var treatmentID = 0.obs;
  var employeeID = 0.obs;
  var assignedStaffName = "".obs;
  var date = "".obs;
  var timeWithAMPM = "".obs;
  var time = "".obs;
  var selectedDateTimeWithPDT = "".obs;
  var bookingNumber = "".obs;
  var bookingScreenStaffName = "".obs;
  var bookingScreenTreatmentName = "".obs;
  var treatmentImage = "".obs;
  var isWithAnyAvailableStaffStateSwitchToggleD = true.obs;
  var treatmentDuration = 0.obs;
  final DeviceCalendarPlugin deviceCalendarPlugin = DeviceCalendarPlugin();
  List<Calendar> calendars = [];
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;

  RxList<Map<String, dynamic>> selectedAddOns = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      treatmentName.value = Get.arguments[0];
      assignedStaffName.value = Get.arguments[1];
      date.value = Get.arguments[2];
      timeWithAMPM.value = Get.arguments[3];
      treatmentImage.value = Get.arguments[4];
      treatmentID.value = Get.arguments[5];
      employeeID.value = Get.arguments[6];
      time.value = Get.arguments[7];
      selectedDateTimeWithPDT.value = Get.arguments[8];
      isWithAnyAvailableStaffStateSwitchToggleD.value = Get.arguments[9];
      treatmentDuration.value = Get.arguments[10];
      debugPrint("Almost there screen date: ${date.value}");
      debugPrint("Almost there screen time: ${timeWithAMPM.value}");
      selectedAddOns.assignAll(
          List<Map<String, dynamic>>.from(Get.arguments[11] as List));
      debugPrint("selectedAddOns:::::://///${selectedAddOns}");
    } else {
      debugPrint("Invalid or missing arguments");
    }
    startTimer(context: Get.context!);
    notesFieldController.addListener(() {
      charCount.value = notesFieldController.text.length;
    });
    // _setupNetworkConnectivity();
  }

  void _setupNetworkConnectivity() async {
    await networkUtils.initializeNetworkConnectivity();
    _connectivitySubscription = networkUtils.connectionStream.listen((status) {
      if (status == ConnectivityResult.none) {
        if (Get.currentRoute != AppRoutes.noInternetScreen) {
          Get.toNamed(AppRoutes.noInternetScreen);
        }
      } else {
        if (Get.currentRoute == AppRoutes.noInternetScreen) {
          Get.back();
        }
      }
    });
  }

  @override
  void onClose() {
    if (_timer.isActive) {
      _timer.cancel();
    }
    notesFieldController.dispose();
    notesFieldFocusNode.dispose();
    notesFieldFocusNode.unfocus();
    super.onClose();
  }

  void startTimer({required BuildContext context}) {
    if (_timer.isActive) {
      _timer.cancel();
    }
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingTime.value > 0) {
        remainingTime.value--;
      } else {
        // Handle timeout (e.g., navigate away or disable booking)
        if (Get.isRegistered<AlmostThereScreenController>()) {
          appToastMessageWidget(
            context: context,
            message: AppStrings.userTimedOut,
          );
          timer.cancel();
          Get.offAllNamed(AppRoutes.botNavBar);
        }
      }
    });
  }

  String get formattedTime {
    int minutes = remainingTime.value ~/ 60;
    int seconds = remainingTime.value % 60;
    return "$minutes:${seconds.toString().padLeft(2, '0')}";
  }

  // void backIconTapAction() {
  //   final appState = Get.put(LoginScreenController());
  //   if (appState.isFromLogin.value) {
  //     appState.isFromLogin.value = false;
  //     Get.offAllNamed(AppRoutes.botNavBar);
  //   } else {
  //     Get.back();
  //   }
  // }

  void backIconTapAction() {
    Get.back();
  }

  void acceptBtnAction() {
    isSelected.value = true;
    cancellationPolicyErrorMessage.value = "";
    update();
    Get.back();
  }

  void almostThereButtonTapAction({required BuildContext context}) async {
    print("Continue tap action");
    var accessToken = appPreferences.getUserLoggedInStatus();
    debugPrint("Access Token: $accessToken");
    if (accessToken == null || accessToken == false) {
      appLogoutConfirmationDialogWidget(
        context: context,
        content: AppStrings.loginToContinue,
        showDismissIcon: true,
        yesBtnName: AppStrings.login,
        noBtnName: AppStrings.signUpScreenTitleText,
        yesButtonTapAction: () {
          // Save the current arguments
          final currentArgs = Get.arguments;
          Get.back();
          // Go to login screen and wait for result
          Get.toNamed(AppRoutes.loginScreen,
              arguments: ["From Almost There Screen"])?.then((result) {
            if (result == true) {
              // After successful login, navigate back with the same arguments
              Get.offNamed(AppRoutes.almostThereScreen, arguments: currentArgs);
              Future.delayed(Duration(milliseconds: 300), () {
                if (Get.isRegistered<AlmostThereScreenController>()) {
                  final controller = Get.find<AlmostThereScreenController>();
                  controller.remainingTime.value = 600; // Reset the countdown
                  controller.startTimer(context: Get.context!);
                }
              });
            }
          });
        },
        noButtonTapAction: () {
          final currentArgs = Get.arguments;
          Get.back();
          // Go to login screen and wait for result
          Get.toNamed(AppRoutes.signUpScreen)?.then((result) {
            if (result == true) {
              // After successful login, navigate back with the same arguments
              Get.offNamed(AppRoutes.almostThereScreen, arguments: currentArgs);
              Future.delayed(Duration(milliseconds: 300), () {
                if (Get.isRegistered<AlmostThereScreenController>()) {
                  final controller = Get.find<AlmostThereScreenController>();
                  controller.remainingTime.value = 600; // Reset the countdown
                  controller.startTimer(context: Get.context!);
                }
              });
            }
          });
        },
      );
    } else if (!isSelected.value) {
      cancellationPolicyErrorMessage.value =
          AppStrings.cancellationPolicyErrorTextMessage;
      update();
    } else {
      await appointmentBooking(context: context);
    }
  }

  Future<void> appointmentBooking(
      {required BuildContext context, bool isRetrying = false}) async {
    try {
      isLoading.value = true;
      // appLoadingController.showLoading();
      update();

      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getAccessToken() ?? "No Access token";
      debugPrint(accessToken);
      var firstName = appPreferences.getCustomerFirstName() ??
          "No First Name Stored In App Preference";
      var lastName = appPreferences.getCustomerLastName() ??
          "No Last Name Stored In App Preference";
      var email = appPreferences.getCustomerEmail() ??
          "No Email Stored In App Preference";
      var phoneNumber = appPreferences.getCustomerPhoneNumber() ??
          "No Phone Number Stored In App Preference";
      var employeeId = employeeID.value;
      var serviceId = treatmentID.value;
      var notes = notesFieldController.text.trim();
      var startDateTimeOffset = selectedDateTimeWithPDT.value;
      var isWithAnyAvailableStaffStateSwitchToggled =
          isWithAnyAvailableStaffStateSwitchToggleD.value;

      debugPrint("Calling appointmentBooking API...");

      DateTime baseStartDateTime = DateTime.parse(startDateTimeOffset);
      int mainTreatmentDuration =
          int.tryParse(treatmentDuration.value.toString()) ?? 0;

      List<Map<String, dynamic>> treatmentTimeSlots = [
        {
          "StartDateTimeOffset": startDateTimeOffset,
          "TreatmentID": serviceId,
          if (!isWithAnyAvailableStaffStateSwitchToggled)
            "EmployeeID": employeeId,
        },
        ...selectedAddOns.map((addOn) => {
              "StartDateTimeOffset":
                  addOn['startDateTime'], // or calculate offset if needed
              "TreatmentID": addOn["id"],
              if (!isWithAnyAvailableStaffStateSwitchToggled)
                "EmployeeID":
                    employeeId, // or use addOn["EmployeeID"] if it varies
            }),
      ];

      final requestBody = {
        "LocationID": locationId,
        "Customer": {
          "FirstName": firstName,
          "LastName": lastName,
          "Email": email,
          "MobilePhone": phoneNumber,
          "SendEmail": true,
        },
        "ItineraryTimeSlotList": [
          {"TreatmentTimeSlots": treatmentTimeSlots}
        ],
        "Notes": notes,
        "access_token": accessToken,
      };

      debugPrint("📦 Request Body: ${jsonEncode(requestBody)}");

      var response = await apiService.performPostRequest(
        context: context,
        endpoint: ApiConstants.customerAppointmentBookingEndpoint,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/json",
        payload: requestBody,
        successFromJson: (json) =>
            CustomerAppointmentBookingModel.fromJson(json),
      );

      // Handle error
      if (response.errorMessage != null) {
        debugPrint("API Error: ${response.errorMessage}");

        // Handle invalid token and retry once
        if (response.errorMessage == "invalid access token" && !isRetrying) {
          debugPrint(
              "Access token expired. Refreshing and retrying in Almost there screen...");
          if (context.mounted) {
            await loginUserToRefreshLoginAccessToken(context: context);
          }
          if (context.mounted) {
            await appointmentBooking(context: context, isRetrying: true);
          }
          return;
        }

        // Handle argumentErrors
        String errorMsg = response.errorMessage ?? "";
        if (response.argumentErrors is List) {
          var errors = response.argumentErrors as List;
          if (errors.isNotEmpty && errors.first is Map) {
            errorMsg = errors.first["ErrorMessage"] ?? errorMsg;
            debugPrint("API Argument Error: $errorMsg");
          }
        }
        if (context.mounted) {
          appCommonDialogWidget(
            context: context,
            content: errorMsg.toString(),
            gotItBtnName: AppStrings.ok,
          );
        }
      } else {
        debugPrint("Customer Appointment Booking API Called Successfully");
        customerAppointmentBookingModel.value = response;

        // Store booking number
        if (response.appointment?.bookingNumber != null) {
          bookingNumber.value = response.appointment!.bookingNumber!;
          debugPrint("Booking Number: ${bookingNumber.value}");
        }

        // Extract staff name
        bookingScreenStaffName.value = '';
        final treatments = response.appointment?.appointmentTreatments;
        if (treatments != null && treatments.isNotEmpty) {
          for (var treatment in treatments) {
            final staff = treatment.employee?.displayName;
            if (staff != null && staff.isNotEmpty) {
              bookingScreenStaffName.value = staff;
              break;
            }
          }
        }

        // Extract treatment name
        bookingScreenTreatmentName.value = '';
        if (treatments != null && treatments.isNotEmpty) {
          for (var treatment in treatments) {
            final treatName = treatment.treatment?.name;
            if (treatName != null && treatName.isNotEmpty) {
              bookingScreenTreatmentName.value = treatName;
              break;
            }
          }
        }
        try {
          await OneSignal.Session.addOutcome("appointment_booked");
          await OneSignal.User.addTags({
            "appointment_status": "booked",
            "service_type": bookingScreenTreatmentName.value,
          });
          debugPrint("📲 OneSignal outcome & tags sent successfully");
        } catch (e) {
          debugPrint("❌ OneSignal error: $e");
        }

        if (context.mounted) {
          showAddToCalenderConfirmationDialog(context);
        }

        // Navigate to success screen
        /*Future.delayed(Duration(milliseconds: 100), () {
          Get.offAllNamed(
            AppRoutes.bookingSuccessScreen,
            arguments: [
              bookingNumber.value,
              bookingScreenStaffName.value,
              bookingScreenTreatmentName.value,
              timeWithAMPM.value,
              date.value,
              treatmentImage.value,
              time.value,
              treatmentDuration.value,
            ],
          );
        });*/
      }
    } catch (error) {
      debugPrint("Exception in appointmentBooking: $error");
    } finally {
      // appLoadingController.hideLoading();
      isLoading.value = false;
      update();
    }
  }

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

  void showAddToCalenderConfirmationDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          elevation: 5,
          backgroundColor: AppColor.appBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            width: 300, // square shape
            // height: isIOS ? 245 : 250,
            // height: 245,
            decoration: BoxDecoration(
              color: AppColor.appBackgroundColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        margin: EdgeInsets.only(
                          top: screenUtils.height(context: context) / 50,
                        ),
                        // color: Colors.yellow,
                        child: Image.asset(
                          AppImages.scheduledAppointmentPopUpImage,
                          fit: BoxFit.cover,
                          scale: 3.8,
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          Get.back();
                          Future.delayed(Duration(milliseconds: 100), () {
                            Get.toNamed(
                              AppRoutes.bookingSuccessScreen,
                              arguments: [
                                bookingNumber.value,
                                bookingScreenStaffName.value,
                                bookingScreenTreatmentName.value,
                                timeWithAMPM.value,
                                date.value,
                                treatmentImage.value,
                                time.value,
                                treatmentDuration.value,
                                treatmentID.value,
                                selectedAddOns.toList(),
                              ],
                            );
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.only(
                            bottom: screenUtils.height(context: context) / 90,
                          ),
                          // color: Colors.green,
                          child: Image.asset(
                            AppIcons.cancelIcon,
                            fit: BoxFit.cover,
                            scale: 3.9,
                          ),
                        ),
                      ),
                    ],
                  ).marginOnly(
                    left: screenUtils.width(context: context) / 30,
                    right: screenUtils.width(context: context) / 15,
                  ),
                  SizedBox(height: 20),
                  Container(
                    margin: EdgeInsets.only(
                        left: screenUtils.width(context: context) / 20),
                    // color: Colors.green,
                    child: appTextWidget(
                      context: context,
                      text: AppStrings.addToCalendarDialogTitleText,
                      fontFamily: AppFonts.primaryFont,
                      fontWeight: FontWeight.bold,
                      textSize: 17.0,
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    margin: EdgeInsets.only(
                      left: screenUtils.width(context: context) / 20,
                      right: screenUtils.width(context: context) / 25,
                    ),
                    // color: Colors.green,
                    child: appTextWidget(
                      textAlign: TextAlign.start,
                      context: context,
                      text: AppStrings.addToCalendarDialogDescriptionText,
                      fontFamily: AppFonts.primaryFont,
                      fontWeight: FontWeight.normal,
                      textColor: AppColor.secondaryTextColor,
                      textSize: 14.0,
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: appElevatedButtonWidget(
                      borderRadius: 6,
                      context: context,
                      onPressed: () async {
                        Navigator.of(context, rootNavigator: true).pop();
                        var combined = "${date.value} ${time.value}";
                        var parsedStartTime =
                        DateFormat("yyyy-MM-dd HH:mm:ss").parse(combined);
                        var parsedEndTime = parsedStartTime.add(
                          Duration(minutes: treatmentDuration.value),
                        );
                        debugPrint("Start Date & Time: $parsedStartTime");
                        debugPrint(
                            "Treatment Duration: ${treatmentDuration.value}");
                        debugPrint("End Date & Time: $parsedEndTime");
                        await scheduleAppointment(
                          title:
                          '${treatmentName.value} Appointment with CGT Aesthetics',
                          description:
                          '\nAddress: 9760 S Kedzie Ave, Evergreen Park, IL 60805, USA \nPhone: +17083442366',
                          startTime: parsedStartTime,
                          endTime: parsedEndTime,
                        );
                        debugPrint(
                            "Going to Success screen-----$selectedAddOns");
                        Get.toNamed(
                          AppRoutes.bookingSuccessScreen,
                          arguments: [
                            bookingNumber.value,
                            bookingScreenStaffName.value,
                            bookingScreenTreatmentName.value,
                            timeWithAMPM.value,
                            date.value,
                            treatmentImage.value,
                            time.value,
                            treatmentDuration.value,
                            treatmentID.value,
                            selectedAddOns.toList(),
                          ],
                        );
                      },
                      children: [
                        appTextWidget(
                          context: context,
                          text: AppStrings.confirmText,
                          fontFamily: AppFonts.primaryFont,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> scheduleAppointment({
    required String title,
    required String description,
    required DateTime startTime,
    required DateTime endTime,
  }) async {
    // Ensure calendars are loaded
    if (calendars.isEmpty) {
      await _retrieveCalendars();
    }

    // Choose default or first calendar
    Calendar selectedCalendar = calendars.firstWhere(
      (calendar) => calendar.isDefault ?? false,
      orElse: () => calendars.first,
    );

    final calendarId = selectedCalendar.id!;
    debugPrint('Using Calendar ID: $calendarId');
    debugPrint(
        "Start Date & Time Based on Time Zone: ${tz.TZDateTime.from(startTime, tz.local)}");
    debugPrint(
        "End Date & Time  Based on Time Zone: ${tz.TZDateTime.from(endTime, tz.local)}");
    debugPrint("Scheduled Calender Title: $title");
    debugPrint("Scheduled Calender Description: $description");

    final event = Event(
      calendarId,
      title: title,
      description: description,
      start: tz.TZDateTime.from(startTime, tz.local),
      end: tz.TZDateTime.from(endTime, tz.local),
      location:
          "9760 S Kedzie Ave Unit 6 Evergreen Park, IL-60805, United States",
      url: Uri.parse(
         "https://maps.apple.com/place?address=9760%20S%20Kedzie%20Ave,%20Unit%206,%20Evergreen%20Park,%20IL%2060805,%20United%20States&coordinate=41.715639,-87.701995&name=CGT%20Aesthetics&place-id=I618AD52DFA3CE1C6&map=explore"),
          // "https://maps.apple.com/?address=9760%20S%20Kedzie%20Ave,%20Unit%206,%20Evergreen%20Park,%20IL%2060805,%20United%20States&auid=7028664561913618886&ll=41.715639,-87.701995&lsp=9902&q=CGT%20Aesthetics&t=m"),
      reminders: [
        Reminder(minutes: 60),
      ],
    );

    final result = await deviceCalendarPlugin.createOrUpdateEvent(event);

    if (result?.isSuccess == true && (result?.data?.isNotEmpty ?? false)) {
      debugPrint('Event added successfully with ID: ${result?.data}');
    } else {
      debugPrint('Failed to add event: ${result?.errors}');
    }
  }

  Future<void> _retrieveCalendars() async {
    final status = await deviceCalendarPlugin.requestPermissions();
    debugPrint(
        "Permission Status - isSuccess: ${status.isSuccess}, data: ${status.data}");

    if (status.isSuccess && status.data == true) {
      final calendarsResult = await deviceCalendarPlugin.retrieveCalendars();
      calendars = calendarsResult.data ?? [];

      // Print calendars for debugging
      for (final calendar in calendars) {
        debugPrint('Calendar: ${calendar.name}, ID: ${calendar.id}');
      }
    } else {
      debugPrint("Calendar permission not granted.");
    }
  }

// Creating calendar events based on registerd mail in app
/*  Future<void> _retrieveCalendars() async {
    final status = await deviceCalendarPlugin.requestPermissions();
    debugPrint("Status: $status");

    if (status.isSuccess && status.data == true) {
      final calendarsResult = await deviceCalendarPlugin.retrieveCalendars();
      calendars = calendarsResult.data ?? [];

      // Debug debugPrint all calendars
      for (final calendar in calendars) {
        debugPrint('Calendar found: ${calendar.name}, ID: ${calendar.id}');
      }
    } else {
      debugPrint("Calendar permission not granted.");
    }
  }
  Future<void> scheduleAppointment({
    required String title,
    required String description,
    required DateTime start,
    required DateTime end,
  }) async {
    if (calendars.isEmpty) {
      await _retrieveCalendars(); // Fetch calendars
    }

    final targetEmail = 'charanScode@gmail.com';
    Calendar? matchingCalendar;

    try {
      // Try matching by name or email
      matchingCalendar = calendars.firstWhere(
            (calendar) =>
        calendar.name?.toLowerCase().contains(targetEmail.toLowerCase()) ??
            false,
        orElse: () {
          debugPrint('No match by email, trying default calendar...');
          return calendars.firstWhere(
                (c) => c.isDefault ?? false,
            orElse: () {
              debugPrint('No default calendar found, using first calendar');
              return calendars.first;
            },
          );
        },
      );
    } catch (e) {
      debugPrint('Error while finding calendar: $e');
      return;
    }

    if (matchingCalendar == null) {
      debugPrint('No calendar found for $targetEmail');
      return;
    }

    final calendarId = matchingCalendar.id!;
    debugPrint('Selected Calendar ID: $calendarId');

    final event = Event(
      calendarId,
      title: title,
      description: description,
      start: tz.TZDateTime.from(start, tz.local),
      end: tz.TZDateTime.from(end, tz.local),
      reminders: [
        Reminder(minutes: 1),
      ],
    );

    final result = await deviceCalendarPlugin.createOrUpdateEvent(event);

    if (result!.isSuccess && (result.data?.isNotEmpty ?? false)) {
      debugPrint('Event added successfully with ID: ${result.data}');
    } else {
      debugPrint('Failed to add event: ${result.errors}');
    }
  }*/
}
