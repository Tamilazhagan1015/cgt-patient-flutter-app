import 'dart:ffi';

import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_get_profile/customer_get_profile.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_profile_update/customer_profile_update.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

class UserProfileController extends GetxController {
  var firstnameFieldTextEditingController = TextEditingController().obs;
  var lastnameFieldTextEditingController = TextEditingController().obs;
  var genderFieldTextEditingController = TextEditingController().obs;
  var dobFieldTextEditingController = TextEditingController().obs;
  var phoneNumberFieldTextEditingController = TextEditingController().obs;
  var emailFieldTextEditingController = TextEditingController().obs;
  var streetName1FieldTextEditingController = TextEditingController().obs;
  var streetName2FieldTextEditingController = TextEditingController().obs;
  var cityFieldTextEditingController = TextEditingController().obs;
  var stateFieldTextEditingController = TextEditingController().obs;
  var countryFieldTextEditingController = TextEditingController().obs;
  var zipcodeFieldTextEditingController = TextEditingController().obs;

  var firstnameFieldFocusNode = FocusNode().obs;
  var lastnameFieldFocusNode = FocusNode().obs;
  var genderFieldFocusNode = FocusNode().obs;
  var dobFieldFocusNode = FocusNode().obs;
  var phoneNumberFieldFocusNode = FocusNode().obs;
  var emailFieldFocusNode = FocusNode().obs;
  var streetName1FieldFocusNode = FocusNode().obs;
  var streetName2FieldFocusNode = FocusNode().obs;
  var cityFieldFocusNode = FocusNode().obs;
  var stateFieldFocusNode = FocusNode().obs;
  var countryFieldFocusNode = FocusNode().obs;
  var zipcodeFieldFocusNode = FocusNode().obs;

  var firstnameErrorMessage = "".obs;
  var lastnameErrorMessage = "".obs;
  var phoneNumberErrorMessage = "".obs;
  var emailErrorMessage = "".obs;
  var genderErrorMessage = "".obs;
  var dobErrorMessage = "".obs;
  var streetName1ErrorMessage = "".obs;
  var streetName2ErrorMessage = "".obs;
  var cityErrorMessage = "".obs;
  var stateErrorMessage = "".obs;
  var countryErrorMessage = "".obs;
  var zipcodeErrorMessage = "".obs;

  var firstnameFieldKey = GlobalKey().obs;
  var lastnameFieldKey = GlobalKey().obs;
  var genderFieldKey = GlobalKey().obs;
  var dobFieldKey = GlobalKey().obs;
  var phoneNumberFieldKey = GlobalKey().obs;
  var emailFieldKey = GlobalKey().obs;
  var streetName1FieldKey = GlobalKey().obs;
  var streetName2FieldKey = GlobalKey().obs;
  var cityFieldKey = GlobalKey().obs;
  var stateFieldKey = GlobalKey().obs;
  var countryFieldKey = GlobalKey().obs;
  var zipcodeFieldKey = GlobalKey().obs;

  var userProfileScrollController = ScrollController().obs;
  var selectedGenderIndex = 0.obs;
  var customerId = 0.obs;
  String dobUtcFormattedValue = "";

  @override
  Future<void> onInit() async {
    super.onInit();
    customerId.value = await appPreferences.getCustomerID() ?? 0;
    debugPrint("customerId: $customerId");
    fetchUserDetails();
  }

  @override
  void onClose() {
    super.onClose();
    disposingMethod();
  }

  void disposingMethod() {
    // Text Editing Controller Disposal
    firstnameFieldTextEditingController.value.dispose();
    lastnameFieldTextEditingController.value.dispose();
    genderFieldTextEditingController.value.dispose();
    dobFieldTextEditingController.value.dispose();
    emailFieldTextEditingController.value.dispose();
    phoneNumberFieldTextEditingController.value.dispose();
    streetName1FieldTextEditingController.value.dispose();
    streetName2FieldTextEditingController.value.dispose();
    cityFieldTextEditingController.value.dispose();
    stateFieldTextEditingController.value.dispose();
    countryFieldTextEditingController.value.dispose();
    zipcodeFieldTextEditingController.value.dispose();

    // Focus Node Disposal
    firstnameFieldFocusNode.value.dispose();
    lastnameFieldFocusNode.value.dispose();
    genderFieldFocusNode.value.dispose();
    dobFieldFocusNode.value.dispose();
    emailFieldFocusNode.value.dispose();
    phoneNumberFieldFocusNode.value.dispose();
    streetName1FieldFocusNode.value.dispose();
    streetName2FieldFocusNode.value.dispose();
    cityFieldFocusNode.value.dispose();
    stateFieldFocusNode.value.dispose();
    countryFieldFocusNode.value.dispose();
    zipcodeFieldFocusNode.value.dispose();

    // Scroll Controller Disposal
    userProfileScrollController.value.dispose();
  }

  void scrollToErrorShowingField(GlobalKey key, FocusNode focusNode) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      focusNode.requestFocus();
    }
  }

  void validateAndScrollToErrorShowingField() {
    if (firstnameErrorMessage.value.isNotEmpty) {
      scrollToErrorShowingField(
          firstnameFieldKey.value, firstnameFieldFocusNode.value);
    } else if (lastnameErrorMessage.value.isNotEmpty) {
      scrollToErrorShowingField(
          lastnameFieldKey.value, lastnameFieldFocusNode.value);
    } else if (genderErrorMessage.value.isNotEmpty) {
      scrollToErrorShowingField(
          genderFieldKey.value, genderFieldFocusNode.value);
    } else if (dobErrorMessage.value.isNotEmpty) {
      scrollToErrorShowingField(dobFieldKey.value, dobFieldFocusNode.value);
    } else if (emailErrorMessage.value.isNotEmpty) {
      scrollToErrorShowingField(emailFieldKey.value, emailFieldFocusNode.value);
    } else if (phoneNumberErrorMessage.value.isNotEmpty) {
      scrollToErrorShowingField(
          phoneNumberFieldKey.value, phoneNumberFieldFocusNode.value);
    } else if (streetName1ErrorMessage.value.isNotEmpty) {
      scrollToErrorShowingField(
          streetName1FieldKey.value, streetName1FieldFocusNode.value);
    } else if (streetName2ErrorMessage.value.isNotEmpty) {
      scrollToErrorShowingField(
          streetName2FieldKey.value, streetName2FieldFocusNode.value);
    } else if (cityErrorMessage.value.isNotEmpty) {
      scrollToErrorShowingField(cityFieldKey.value, cityFieldFocusNode.value);
    } else if (stateErrorMessage.value.isNotEmpty) {
      scrollToErrorShowingField(stateFieldKey.value, stateFieldFocusNode.value);
    } else if (countryErrorMessage.value.isNotEmpty) {
      scrollToErrorShowingField(
          countryFieldKey.value, countryFieldFocusNode.value);
    } else if (zipcodeErrorMessage.value.isNotEmpty) {
      scrollToErrorShowingField(
          zipcodeFieldKey.value, zipcodeFieldFocusNode.value);
    }
  }

  Future<void> backIconTapAction() async {
    Get.put(HomeScreenController()).status =
        await appPreferences.getUserMembershipStatus() ?? false;
    Get.put(HomeScreenController()).isPremiumMember.value =
        Get.put(HomeScreenController()).status!;
    final fetchedName = await appPreferences.getCustomerFirstName();
    final fetchedLastName = await appPreferences.getCustomerLastName();
    debugPrint("Fetched Name: $fetchedName");
    Get.put(HomeScreenController()).name.value = fetchedName ?? '';
    debugPrint("Fetched Name: $fetchedName");
    Get.put(BotNavBarController()).name.value = fetchedName ?? '';
    Get.put(BotNavBarController()).lastName.value = fetchedLastName ?? '';
    Get.back();
  }

  String formatDate(String apiDate) {
    try {
      // Parse the API date (assuming it's in "YYYY-MM-DD" format)
      final DateTime parsedDate = DateTime.parse(apiDate);

      // Format the date to "DD-MM-YYYY"
      final DateFormat dateFormat = DateFormat('MM/dd/yyyy');
      return dateFormat.format(parsedDate);
    } catch (e) {
      debugPrint("Error formatting date: $e");
      return "";
    }
  }

  Future<void> fetchUserDetails({bool isRetrying = false}) async {
    try {
      appLoadingController.showLoading();
      update();

      var locationId = BookerApiConfig.cgtAestheticsLocationID.toString();
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getAccessToken();
      var customerID = appPreferences.getCustomerID();

      debugPrint("Location ID: $locationId");
      debugPrint("Subscription Key: $subscriptionKey");
      debugPrint("Login Access Token: $accessToken");
      debugPrint("Customer ID: $customerID");

      var response = await apiService.performGetRequest(
        context: Get.context!,
        queryParams: {
          "access_token": accessToken,
        },
        endpoint: "${ApiConstants.customerGetUserProfile}/$customerID",
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        successFromJson: (json) {
          debugPrint("API Raw Response: ${json.toString()}");

          if (json is List) {
            return json.isNotEmpty
                ? CustomerGetProfile.fromJson(json.first)
                : CustomerGetProfile();
          } else if (json is Map<String, dynamic>) {
            return CustomerGetProfile.fromJson(json);
          } else {
            throw Exception("Unexpected API response format");
          }
        },
      );
      if (response.customer?.customer != null) {
        final customer = response.customer!.customer!;

        // Personal Information
        firstnameFieldTextEditingController.value.text =
            customer.firstName ?? '';
        lastnameFieldTextEditingController.value.text = customer.lastName ?? '';
        phoneNumberFieldTextEditingController.value.text =
            customer.cellPhone ?? '';
        emailFieldTextEditingController.value.text = customer.email ?? '';
        genderFieldTextEditingController.value.text = customer.gender?.id == 1
            ? AppStrings.maleText
            : customer.gender?.id == 2
                ? AppStrings.femaleText
                : "";
        // Address Information
        if (customer.address != null) {
          final address = customer.address!;
          streetName1FieldTextEditingController.value.text =
              address.street1 ?? '';
          streetName2FieldTextEditingController.value.text =
              address.street2 ?? '';
          cityFieldTextEditingController.value.text = address.city ?? '';
          stateFieldTextEditingController.value.text =
              address.state?.toUpperCase() ?? '';
          countryFieldTextEditingController.value.text =
              address.country?.name ?? '';
          zipcodeFieldTextEditingController.value.text = address.zip ?? '';
        }
        if (customer.dateOfBirthOffset != null) {
          // Format to show in text field (e.g., 27-08-2025)
          final formattedDOB = formatDate(customer.dateOfBirthOffset!);
          dobFieldTextEditingController.value.text = formattedDOB;

          // Store UTC format for update API (e.g., 2025-08-27T00:00:00+00:00)
          dobUtcFormattedValue = DateFormat("yyyy-MM-dd'T'00:00:00+00:00")
              .format(DateTime.parse(customer.dateOfBirthOffset!));
        } else {
          dobFieldTextEditingController.value.text = "";
          dobUtcFormattedValue = "";
        }
        // if (customer.dateOfBirthOffset != null) {
        //   final formattedDOB = formatDate(customer.dateOfBirthOffset!);
        //   dobFieldTextEditingController.value.text = formattedDOB;
        // }
      } else if (response.errorCode == 1000 &&
          response.errorMessage == "invalid access token" &&
          !isRetrying) {
        debugPrint("Token Refreshing in user profile controller GET API....");
        await Get.put(AlmostThereScreenController())
            .loginUserToRefreshLoginAccessToken(context: Get.context!);
        Future.delayed(
          const Duration(seconds: 1),
          () async {
            await fetchUserDetails(isRetrying: true);
          },
        );
        // await fetchUserDetails(isRetrying: true);
      }
      debugPrint("API Response: ${response.toString()}");
      debugPrint("Cell Phone: ${response.customer?.customer?.cellPhone}");
      debugPrint("Email: ${response.customer?.customer?.email}");
      debugPrint("First Name: ${response.customer?.customer?.firstName}");
      debugPrint("Last Name: ${response.customer?.customer?.lastName}");
      debugPrint("Gender: ${response.customer?.customer?.gender?.id}");
      debugPrint("DOB: ${response.customer?.customer?.dateOfBirthOffset}");
      selectedGenderIndex.value = response.customer?.customer?.gender?.id ?? 0;
      // dobFieldTextEditingController.value.text = response.customer?.customer?.dateOfBirthOffset ?? "";
      debugPrint(
          "Country: ${response.customer?.customer?.address?.country?.name}");
    } catch (error) {
      debugPrint("Staff Available Dates API Exception: ${error.toString()}");
    } finally {
      appLoadingController.hideLoading();
      update();
    }
  }

  void updateProfileButtonTapAction() {
    validateFirstname();
    validateLastname();
    // validateGenderField();
    // validateDOBField();
    validateEmail();
    validatePhoneNumber();
    // validateStreetName1Field();
    // validateCityField();
    // validateStateField();
    validateCountryField();
    // validateZipcode();
    validateAndScrollToErrorShowingField();
    if (firstnameErrorMessage.value.isEmpty &&
        lastnameErrorMessage.value.isEmpty &&
        genderErrorMessage.value.isEmpty &&
        dobErrorMessage.value.isEmpty &&
        emailErrorMessage.value.isEmpty &&
        phoneNumberErrorMessage.value.isEmpty &&
        streetName1ErrorMessage.value.isEmpty &&
        cityErrorMessage.value.isEmpty &&
        stateErrorMessage.value.isEmpty &&
        countryErrorMessage.value.isEmpty &&
        zipcodeErrorMessage.value.isEmpty) {
      // DO Update API Call here

      updateUserProfile(
        context: Get.context!,
      );
    }
  }

  Future<void> updateUserProfile({
    required BuildContext context,
    bool isRetrying = false,
  }) async {
    debugPrint("customerId: $customerId");

    try {
      debugPrint("Gender Id: ${selectedGenderIndex.value.toInt()}");
      appLoadingController.showLoading();
      update();

      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getAccessToken();
      debugPrint(
          "User Profile Screen Update Button API's Access Token: $accessToken");

      var response = await apiService.performPutRequest(
        context: Get.context!,
        endpoint: "${ApiConstants.customerGetUserProfile}/$customerId",
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/json",
        payload: {
          "LocationID": BookerApiConfig.cgtAestheticsLocationID,
          "FirstName": firstnameFieldTextEditingController.value.text,
          "LastName": lastnameFieldTextEditingController.value.text,
          "CellPhone": phoneNumberFieldTextEditingController.value.text,
          "Email": emailFieldTextEditingController.value.text,
          "Address": {
            "Street1": streetName1FieldTextEditingController.value.text,
            "Street2": streetName2FieldTextEditingController.value.text,
            "City": cityFieldTextEditingController.value.text,
            "State": stateFieldTextEditingController.value.text,
            "Zip": zipcodeFieldTextEditingController.value.text,
            "Country": {
              "Name": countryFieldTextEditingController.value.text,
              "ID": 1,
            }
          },
          "AllowReceiveEmails": true,
          "AllowReceivePromotionalEmails": true,
          "AllowReceiveSMS": true,
          "RequireCustomerPhone": true,
          if (genderFieldTextEditingController.value.text.isNotEmpty)
            "GenderID": selectedGenderIndex.value.toInt(),
          "RequireCustomerAddress": true,
          // "DateOfBirthOffset": dobUtcFormattedValue,
          if (dobUtcFormattedValue.isNotEmpty)
            "DateOfBirthOffset": dobUtcFormattedValue,
          "AlsoUpdateUserLogin": true,
          "access_token": accessToken,
        },
        successFromJson: (json) => CustomerUpdateProfile.fromJson(json),
      );

      debugPrint("API Response: $response");

      if (response.errorMessage == "invalid access token" && !isRetrying) {
        debugPrint("Access token expired. Refreshing and retrying...");

        if (context.mounted) {
          await Get.put(AlmostThereScreenController())
              .loginUserToRefreshLoginAccessToken(context: context);
        }

        if (context.mounted) {
          await updateUserProfile(context: context, isRetrying: true);
        }

        Get.back();
        return;
      } else {
        firstnameFieldFocusNode.value.unfocus();
        lastnameFieldFocusNode.value.unfocus();
        emailFieldFocusNode.value.unfocus();
        phoneNumberFieldFocusNode.value.unfocus();
        streetName1FieldFocusNode.value.unfocus();
        streetName2FieldFocusNode.value.unfocus();
        cityFieldFocusNode.value.unfocus();
        stateFieldFocusNode.value.unfocus();
        countryFieldFocusNode.value.unfocus();
        zipcodeFieldFocusNode.value.unfocus();
        await appPreferences.setCustomerFirstName(
            customerFirstName: firstnameFieldTextEditingController.value.text);
        await appPreferences.setCustomerLastName(
            customerLastName: lastnameFieldTextEditingController.value.text);
        await appPreferences.setCustomerEmail(
            customerEmail: emailFieldTextEditingController.value.text);
        await appPreferences.setCustomerPhoneNumber(
            customerPhoneNumber:
                phoneNumberFieldTextEditingController.value.text);

        String errorMsg = response.errorMessage ?? "";
        String title = "";

        if (response.argumentErrors is List &&
            response.argumentErrors.isNotEmpty) {
          var errors = response.argumentErrors as List;
          final argError = errors.first;
          final argName = argError["ArgumentName"] ?? "";
          final rawMessage = argError["ErrorMessage"] ?? "";
          final cleanMessage =
              rawMessage.toString().replaceAll(RegExp(r'[\r\n]+'), ' ').trim();

          if (argName == "Address.State") {
            errorMsg = "Please enter a valid state.";
            title = AppStrings.oops;
          } else {
            errorMsg = cleanMessage.isNotEmpty ? cleanMessage : errorMsg;
            title = AppStrings.oops;
          }
          debugPrint("API Argument Error: $errorMsg");
        } else if (response.errorMessage == null) {
          errorMsg = AppStrings.profileUpdateSuccessText;
          title = AppStrings.successText;
        } else if (response.errorMessage ==
            "This email is associated with another account, please use a different email.") {
          title = AppStrings.oops;
        } else {
          appCommonDialogWidget(
            context: context,
            content: errorMsg,
            title: title,
          );
        }

        if (context.mounted) {
          appCommonDialogWidget(
            onActionTap: () {
              Get.back();
              if (response.errorMessage ==
                  "This email is associated with another account, please use a different email.") {
                scrollToErrorShowingField(
                    emailFieldKey.value, emailFieldFocusNode.value);
              } else if (errorMsg == "Please enter a valid state.") {
                scrollToErrorShowingField(
                    stateFieldKey.value, stateFieldFocusNode.value);
              }
            },
            context: context,
            content: errorMsg,
            title: title,
          );
        }
      }
    } catch (error) {
      debugPrint("Update Profile Exception: $error");
    } finally {
      appLoadingController.hideLoading();
      update();
    }
  }

  void openDobPicker(BuildContext context) {
    DateTime initialDate = getInitialDobDate();
    showDatePicker(
      context,
      initialDate,
      initialDate,
    );
  }

  Future<dynamic> showDatePicker(
    BuildContext context,
    DateTime selectedDate,
    DateTime initialDate,
  ) {
    return showCupertinoModalPopup(
      context: context,
      builder: (_) => Container(
        margin: EdgeInsets.only(
          bottom: screenUtils.height(context: context) / 25,
        ),
        height: screenUtils.height(context: context) / 3.2,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColor.appBackgroundColor,
        ),
        child: Column(
          children: [
            // Done Button
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: appTextButtonWidget(
                context: context,
                buttonName: AppStrings.done,
                textColor: AppColor.primaryColor,
                onPressed: () {
                  Navigator.of(context).pop();

                  // Set display format
                  dobFieldTextEditingController.value.text =
                      DateFormat('MM/dd/yyyy').format(selectedDate);

                  // Set API format (required format)
                  dobUtcFormattedValue =
                      DateFormat("yyyy-MM-dd'T'00:00:00+00:00")
                          .format(selectedDate);

                  debugPrint(
                      "Final Selected DOB: ${dobFieldTextEditingController.value.text}");
                  debugPrint("DOB for API: $dobUtcFormattedValue");
                },
              ),
            ),

            // Cupertino Date Picker
            Expanded(
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                initialDateTime: initialDate,
                minimumDate: DateTime(1000),
                maximumDate: DateTime.now(),
                onDateTimeChanged: (DateTime newDate) {
                  selectedDate = newDate;
                  debugPrint("Picker Changed Date: $selectedDate");
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  DateTime getInitialDobDate() {
    final text = dobFieldTextEditingController.value.text;
    if (text.isNotEmpty) {
      try {
        return DateFormat('MM/dd/yyyy').parse(text);
      } catch (e) {
        debugPrint("Date parse error: $e");
      }
    }
    return DateTime.now();
  }

  void validateFirstname() {
    String firstname = firstnameFieldTextEditingController.value.text.trim();

    if (firstname.isEmpty) {
      firstnameErrorMessage.value =
          AppStrings.signUpScreenEmptyFirstnameFieldErrorMessageText;
      update();
      return;
    }

    var isValidUsername =
        appValidations.validateNormalText(normalText: firstname);

    if (!isValidUsername) {
      firstnameErrorMessage.value =
          AppStrings.signUpScreenWrongFirstnameErrorMessageText;
      update();
    } else {
      firstnameErrorMessage.value = "";
      firstnameFieldFocusNode.value.unfocus();
      update();
    }
  }

  void validateLastname() {
    String lastname = lastnameFieldTextEditingController.value.text.trim();

    if (lastname.isEmpty) {
      lastnameErrorMessage.value =
          AppStrings.signUpScreenEmptyLastnameFieldErrorMessageText;
      update();
      return;
    }

    var isValidUsername =
        appValidations.validateNormalText(normalText: lastname);

    if (!isValidUsername) {
      lastnameErrorMessage.value =
          AppStrings.signUpScreenWrongLastnameErrorMessageText;
      update();
    } else {
      lastnameErrorMessage.value = "";
      lastnameFieldFocusNode.value.unfocus();
      update();
    }
  }

  void validateGenderField() {
    String gender = genderFieldTextEditingController.value.text.trim();

    if (gender.isEmpty) {
      genderErrorMessage.value =
          AppStrings.userprofileScreenEmptyGenderFieldErrorMessageText;
      update();
      return;
    } else {
      genderErrorMessage.value = "";
      genderFieldFocusNode.value.unfocus();
      update();
    }
  }

  void validateDOBField() {
    String dob = dobFieldTextEditingController.value.text.trim();

    if (dob.isEmpty) {
      dobErrorMessage.value =
          AppStrings.userprofileScreenEmptyDOBFieldErrorMessageText;
      update();
      return;
    } else {
      dobErrorMessage.value = "";
      dobFieldFocusNode.value.unfocus();
      update();
    }
  }

  void validateStreetName1Field() {
    String streetName1 =
        streetName1FieldTextEditingController.value.text.trim();

    if (streetName1.isEmpty) {
      streetName1ErrorMessage.value =
          AppStrings.userprofileScreenEmptyStreetName1FieldErrorMessageText;
      update();
      return;
    } else {
      streetName1ErrorMessage.value = "";
      streetName1FieldFocusNode.value.unfocus();
      update();
    }
  }

  void validateCityField() {
    String city = cityFieldTextEditingController.value.text.trim();

    if (city.isEmpty) {
      cityErrorMessage.value =
          AppStrings.userprofileScreenEmptyCityFieldErrorMessageText;
      update();
      return;
    } else {
      cityErrorMessage.value = "";
      cityFieldFocusNode.value.unfocus();
      update();
    }
  }

  void validateStateField() {
    String state = stateFieldTextEditingController.value.text.trim();

    if (state.isEmpty) {
      stateErrorMessage.value =
          AppStrings.userprofileScreenEmptyStateFieldErrorMessageText;
      update();
      return;
    } else {
      stateErrorMessage.value = "";
      stateFieldFocusNode.value.unfocus();
      update();
    }
  }

  void validateCountryField() {
    String country = countryFieldTextEditingController.value.text.trim();

    if (country.isEmpty) {
      countryErrorMessage.value =
          AppStrings.userprofileScreenEmptyCountryFieldErrorMessageText;
      update();
      return;
    } else {
      countryErrorMessage.value = "";
      countryFieldFocusNode.value.unfocus();
      update();
    }
  }

  void validatePhoneNumber() {
    String phoneNumber =
        phoneNumberFieldTextEditingController.value.text.trim();

    if (phoneNumber.isEmpty) {
      phoneNumberErrorMessage.value =
          AppStrings.signUpScreenEmptyPhoneNumberFieldErrorMessageText;
      update();
      return;
    }

    var isValidPhoneNumber =
        appValidations.validatePhoneNumber(usaPhoneNumber: phoneNumber);

    if (!isValidPhoneNumber) {
      phoneNumberErrorMessage.value =
          AppStrings.signUpScreenWrongPhoneNumberErrorMessageText;
      update();
    } else {
      phoneNumberErrorMessage.value = "";
      phoneNumberFieldFocusNode.value.unfocus();
      update();
    }
  }

  void validateZipcode() {
    String zipcode = zipcodeFieldTextEditingController.value.text.trim();

    // Check if empty
    if (zipcode.isEmpty) {
      zipcodeErrorMessage.value =
          AppStrings.userprofileScreenEmptyZipcodeFieldErrorMessageText;
      update();
      return;
    }

    // Check if it's exactly 5 digits
    bool isValidZipcode = appValidations.validateZipcode(zipcode: zipcode);
    if (!isValidZipcode) {
      zipcodeErrorMessage.value =
          AppStrings.userprofileScreenEmptyZipcodeFieldWrongMessageText;
      update();
      return;
    }

    zipcodeErrorMessage.value = "";
    zipcodeFieldFocusNode.value.unfocus();
    update();
  }

  void validateEmail() {
    String email = emailFieldTextEditingController.value.text.trim();

    if (email.isEmpty) {
      emailErrorMessage.value =
          AppStrings.signUpScreenEmptyEmailFieldErrorMessageText;
      update();
      return;
    }

    var isValidEmail = appValidations.validateEmail(email: email);

    if (!isValidEmail) {
      emailErrorMessage.value =
          AppStrings.signUpScreenWrongEmailErrorMessageText;
      update();
    } else {
      emailErrorMessage.value = "";
      emailFieldFocusNode.value.unfocus();
      update();
    }
  }

  void genderDropDownFieldTapAction({required BuildContext context}) {
    debugPrint("Gender Field Tapped");
    showGenderPicker(context: context);
  }

  void showGenderPicker({required BuildContext context}) {
    final genderOptions = [AppStrings.maleText, AppStrings.femaleText];

    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return CupertinoActionSheet(
          title: appTextWidget(
            context: context,
            text: AppStrings.selectGenderText,
            fontWeight: FontWeight.bold,
            textSize: 16,
          ),
          actions: genderOptions.asMap().entries.map((entry) {
            final index = entry.key;
            final gender = entry.value;
            final isSelected =
                genderFieldTextEditingController.value.text == gender;

            return CupertinoActionSheetAction(
              onPressed: () {
                selectedGenderIndex.value = index + 1;
                debugPrint(
                    'Selected gender index: ${selectedGenderIndex.value}');
                genderFieldTextEditingController.value.text = gender;
                Navigator.pop(context);
              },
              child: appTextWidget(
                context: context,
                text: gender,
                textColor: isSelected
                    ? AppColor.primaryTextColor
                    : AppColor.primaryTextColor,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            );
          }).toList(),
          cancelButton: CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(context);
            },
            child: appTextWidget(
              context: context,
              text: AppStrings.cancel,
              textColor: AppColor.errorColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      },
    );
  }

  void dobIconFieldTapAction({
    required BuildContext context,
  }) {
    debugPrint("DOB Field Tapped");

    DateTime initialDate = DateTime.now();
    DateTime selectedDate = initialDate;
    openDobPicker(context);
  }
}
