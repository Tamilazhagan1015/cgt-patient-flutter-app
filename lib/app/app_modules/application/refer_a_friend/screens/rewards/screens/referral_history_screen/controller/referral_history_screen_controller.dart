import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_referral_model/customer_referral_model.dart';

class ReferralHistoryScreenController extends GetxController {
  RxList<CustomerReferral> referrals = <CustomerReferral>[].obs;

  @override
  void onInit() async {
    super.onInit();
    var customerID = appPreferences.getCustomerID();
    debugPrint("customerID: $customerID");
    // await fetchReferralHistory(
    //     context: Get.context!, customerId: customerID.toString());
    // setupScrollController();
  }

  Future<void> fetchReferralHistory({
    required BuildContext context,
    required String customerId,
  }) async {
    try {
      debugPrint("Fetching user data for customer ID: $customerId");
      final bool wasLoading = appLoadingController.isLoading.value;
      if (!wasLoading) {
        appLoadingController.showLoading();
      }
      update();

      final String url =
          "${ApiConstants.baseUrlCustom}${ApiConstants.customerGetReferralHistoryEndpoint}";
      final Map<String, dynamic> payload = {
        "pagination": {"page": 1, "size": 10000},
        "sort": [
          {"column": "modifiedAt", "sort": "desc"}
        ],
        "filter": {"customerId": customerId},
        "nextToken": "{{nextToken}}"
      };
      debugPrint("API Endpoint URL: $url");
      debugPrint("Payload: $payload");

      var response = await apiService.simplePostRequest(
        endpoint: url,
        payload: payload,
        successFromJson: (json) async {
          debugPrint("UserData API Response: ${json.toString()}");
          final response = CustomerReferral.fromJson(json);
          // Properly parse the response which has a "results" array
          if (json != null && json['results'] != null) {
            // Clear existing referrals
            referrals.clear();

            // Parse each result into a CustomerReferral object
            List<dynamic> resultsJson = json['results'];
            for (var referralJson in resultsJson) {
              CustomerReferral referral =
                  CustomerReferral.fromJson(referralJson);

              // You only need referralCustomerName and modifiedAt
              // Add to the list if at least one of these fields is not null
              if (referral.referralCustomerName != null ||
                  referral.modifiedAt != null) {
                referrals.add(referral);
              }
            }

            // Log the extracted referral names and modified dates
            for (var referral in referrals) {
              debugPrint(
                  "Referral Name: ${referral.referralCustomerName}, Modified At: ${referral.modifiedAt}");
            }
          }
          return json;
        },
      );
      debugPrint("Successfully fetched and stored user data");
    } catch (error) {
      debugPrint("User Data API Exception: $error");
    } finally {
      if (appLoadingController.isLoading.value) {
        appLoadingController.hideLoading();
      }
      update();
    }
  }

  //   List<String> getReferralNames() {
  //   return referrals
  //       .map((referral) => referral.referralCustomerName ?? "")
  //       .where((name) => name.isNotEmpty)
  //       .toList();
  // }
  
  // // Method to get referral names with their modified dates
  // List<Map<String, String>> getReferralsWithDates() {
  //   return referrals.map((referral) {
  //     return {
  //       'name': referral.referralCustomerName ?? "",
  //       'date': referral.modifiedAt ?? ""
  //     };
  //   }).toList();
  // }
}
