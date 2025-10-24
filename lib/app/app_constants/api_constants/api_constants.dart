class ApiConstants {
  // Base URL
  // static const String baseUrl = "https://api-staging.booker.com/";
  static const String baseUrl = "https://api.booker.com/";
  static const String customBookedHistory =
      "appointments/booked";
  static const String customCompletedHistory =
      "appointments/completed";
  static const String customCancelledHistory =
      "appointments/cancelled";
  static String _activeBaseUrlCustom =
      "https://qw072pldq7.execute-api.us-west-2.amazonaws.com/prod/";
  static String get baseUrlCustom => _activeBaseUrlCustom;
  // "https://1uev08sug1.execute-api.us-west-2.amazonaws.com/dev/";

  //  static const String baseUrlCustom1 =
  // "https://1uev08sug1.execute-api.us-west-2.amazonaws.com/dev/";

  
    static void setBaseUrlCustom(int index) {
    _activeBaseUrlCustom =
        "https://qw072pldq7.execute-api.us-west-2.amazonaws.com/prod/";
  }

  // static void setBaseUrlCustom(int index) {
  //   if (index == 0) {
  //     _activeBaseUrlCustom =
  //         "https://1uev08sug1.execute-api.us-west-2.amazonaws.com/dev/";
  //     print(_activeBaseUrlCustom);
  //     print(index);
  //   } else {
  //     _activeBaseUrlCustom = "https://fs7t03ot74.execute-api.us-west-2.amazonaws.com/stage/";
  //     print(_activeBaseUrlCustom);
  //     print(index);
  //   }
  // }

  // Version
  // static const String version = "v4.1/";

  // Endpoints

  // v4.1 Endpoints
  static const String customerLoginEndpoint = "v4.1/customer/customer/login";
  static const String customerSignUpEndpoint = "v4.1/customer/customer/account";
  static const String customerTreatmentsEndpoint = "v4.1/customer/treatments";
  static const String customerEmployeesEndpoint = "v4.1/customer/employees";
  static const String customerLogoutEndpoint = "v4.1/customer/logout";
  static const String customerAppointmentBookingEndpoint =
      "v4.1/customer/appointment/create";
  static const String forgotPassword = "v4.1/customer/forgot_password/custom";

  // static const String customerAppointmentsHistory =
  //     "v4.1/customer/appointments";

  static const String customerAppointmentCancel =
      "v4.1/customer/appointment/cancel";

  static const String customerGetUserProfile = "v4.1/customer/customer";

  static const String addOns = "v4.1/customer/treatment";
  
  // v5 Endpoints
  static const String customerGenerateAuthTokenForUnSignedUserEndpoint =
      "v5/auth/connect/token";
  static const String staffAvailableDatesEndpoint =
      "v5/realtime_availability/ItineraryDates";
  // static const String staffAvailableDatesEndpoint =
  //     "v5/realtime_availability/AvailableDates";

  // static const String staffAvailableTimesEndpoint =
  //     "v5/realtime_availability/availability/1day/";
  static const String staffAvailableTimesEndpoint =
      "v5/realtime_availability/itinerary/1day/";

  //Custom API Endpoints

  static const String customerAppointmentsHistory = "appointments";
  static const String customerGetHomescreenEndpoint = "home-screen";
  static const String customerTransformationImagesEndpoint =
      "patient-juxtapose-image-details/list";
  static const String customerRecommendedTreatment = "recommended-treatment/customerId/";
  static const String customerRecommendedProduct = "recommended-product/customerId/";
  static const String customerGetServiceDescriptionEndpoint =
      "service-description";

  static const String customerGetSignatureEndpoint = "user-data";

    static const String customerGetReferralHistoryEndpoint = "user-referrals/list";

  static const String customerGetNonBookableTreatmentEndpoint =
      "pretreatment-screening/service";

  static const String customerTemplateConsentEndpoint = "template-consent-form";

  static const String customerSubmitConsentFormEndpoint = "user-consent-form";

  static const String customerViewConsentFormEndpoint = "user-consent-form";
  // static const String customerGetServiceDescriptionEndpoint = "https://1uev08sug1.execute-api.us-west-2.amazonaws.com/dev/service-description/SkinMedica-%20Illuminize%20Peel";
}
