import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_repositories/common/share_link_with_title_service/share_link_with_title_service.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_referral_model/customer_referral_model.dart';

class InvitePolicyScreenController extends GetxController {

    RxList<CustomerReferral> referrals = <CustomerReferral>[].obs;
     RxInt totalSuccessfulReferrals = 0.obs;

  var invitePolicyHowItWorksImagesList = [
    AppImages.invitePolicyScreenImage1,
    AppImages.invitePolicyScreenImage2,
    AppImages.invitePolicyScreenImage3,
    // AppImages.invitePolicyScreenImage4,
  ].obs;

  var invitePolicyHowItWorksTitlesList = [
    AppStrings.howItWorksTitle1Text,
    AppStrings.howItWorksTitle2Text,
    AppStrings.howItWorksTitle3Text,
    // AppStrings.howItWorksTitle4Text,
  ].obs;

  var invitePolicyHowItWorksSubTitlesList = [
    AppStrings.howItWorksSubTitle1Text,
    AppStrings.howItWorksSubTitle2Text,
    AppStrings.howItWorksSubTitle3Text,
    // AppStrings.howItWorksSubTitle4Text,
  ].obs;

  var referralCode;
  var rewardPoints;
  var rewardDollars;
  
  @override
  void onInit() async {
    super.onInit();
    // 119713227
    var customerID = appPreferences.getCustomerID();
    debugPrint("customerID: $customerID");
    var customerName = appPreferences.getCustomerFirstName();
    debugPrint("customerName: $customerName");
    referralCode = await appPreferences.getReferralCode();
    debugPrint("referralCode: $referralCode");
    rewardPoints = await appPreferences.getRewardPoints();
    rewardDollars = await appPreferences.getRewardDollars();
     await fetchReferralHistory(
        context: Get.context!, customerId: customerID.toString());
    update();
  }

  void backIconTapAction() {
    Get.back();
  }

  void showCodeButtonTapAction({required BuildContext context}) {
    copyCodePopUp(context: context);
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
        
        // Parse the full response into CustomerReferralResponse
        final responseData = CustomerReferralResponse.fromJson(json);
                totalSuccessfulReferrals.value = responseData.totalElements;

        // Clear existing referrals
        referrals.clear();
        
        // Add the parsed results to the referrals list
        referrals.addAll(responseData.results);
        
        // Log the totalElements
        debugPrint("Total Elements: ${responseData.totalElements}");
        
        // You can store totalElements in a class variable if needed
        // For example, add this variable to your controller:
        // RxInt totalReferrals = 0.obs;
        // And then update it here:
        // totalReferrals.value = responseData.totalElements;
        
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

  //  Future<void> fetchReferralHistory({
  //   required BuildContext context,
  //   required String customerId,
  // }) async {
  //   try {
  //     debugPrint("Fetching user data for customer ID: $customerId");
  //     final bool wasLoading = appLoadingController.isLoading.value;
  //     if (!wasLoading) {
  //       appLoadingController.showLoading();
  //     }
  //     update();
  //     final String url =
  //         "${ApiConstants.baseUrlCustom}${ApiConstants.customerGetReferralHistoryEndpoint}";
  //     final Map<String, dynamic> payload = {
  //       "pagination": {"page": 1, "size": 10000},
  //       "sort": [
  //         {"column": "modifiedAt", "sort": "desc"}
  //       ],
  //       "filter": {"customerId": customerId},
  //       "nextToken": "{{nextToken}}"
  //     };
  //     debugPrint("API Endpoint URL: $url");
  //     debugPrint("Payload: $payload");
  //     var response = await apiService.simplePostRequest(
  //       endpoint: url,
  //       payload: payload,
  //       successFromJson: (json) async {
  //         debugPrint("UserData API Response: ${json.toString()}");
  //         final response = CustomerReferral.fromJson(json);
  //         // Properly parse the response which has a "results" array
  //         if (json != null && json['results'] != null) {
  //           // Clear existing referrals
  //           referrals.clear();
  //           // Parse each result into a CustomerReferral object
  //           List<dynamic> resultsJson = json['results'];
  //           for (var referralJson in resultsJson) {
  //             CustomerReferral referral =
  //                 CustomerReferral.fromJson(referralJson);
  //             // You only need referralCustomerName and modifiedAt
  //             // Add to the list if at least one of these fields is not null
  //             if (referral.referralCustomerName != null ||
  //                 referral.modifiedAt != null) {
  //               referrals.add(referral);
  //             }
  //           }
  //           // Log the extracted referral names and modified dates
  //           for (var referral in referrals) {
  //             debugPrint(
  //                 "Referral Name: ${referral.referralCustomerName}, Modified At: ${referral.modifiedAt}");
  //           }
  //         }
  //         return json;
  //       },
  //     );
  //     debugPrint("Successfully fetched and stored user data");
  //   } catch (error) {
  //     debugPrint("User Data API Exception: $error");
  //   } finally {
  //     if (appLoadingController.isLoading.value) {
  //       appLoadingController.hideLoading();
  //     }
  //     update();
  //   }
  // }

  void copyCodePopUp({required BuildContext context}) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        var code = referralCode;
        var buttonName = AppStrings.invitePolicyScreenCopyCodeText.obs;
        return Dialog(
          insetPadding: EdgeInsets.symmetric(
              horizontal: screenUtils.width(context: context) / 16),
          elevation: 5,
          backgroundColor: AppColor.appBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: screenUtils.width(context: context) / 20),
            width: 500,
            // square shape
            height: isIOS ? 270 : 270,
            decoration: BoxDecoration(
              color: AppColor.appBackgroundColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: screenUtils.height(context: context) / 35,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    appTextWidget(
                      context: context,
                      text: AppStrings.invitePolicyScreenCodeIsHereText,
                      fontWeight: FontWeight.bold,
                      textSize: 18.5,
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        padding: EdgeInsets.only(bottom: 15),
                        // color: Colors.green,
                        child: Image.asset(
                          AppIcons.cancelIcon,
                          scale: 4,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: screenUtils.height(context: context) / 80,
                ),
                appTextWidget(
                  textAlign: TextAlign.start,
                  context: context,
                  text: AppStrings.invitePolicyScreenCodeIsHereDescriptionText,
                  fontWeight: FontWeight.normal,
                  textSize: 12.5,
                  textColor: AppColor.secondaryTextColor,
                ),
                SizedBox(
                  height: screenUtils.height(context: context) / 40,
                ),
                appTextWidget(
                  textAlign: TextAlign.start,
                  context: context,
                  text: AppStrings.invitePolicyScreenReferralCodeText,
                  fontWeight: FontWeight.w600,
                  textSize: 13.2,
                  textColor: AppColor.primaryTextColor.withValues(alpha: 0.65),
                ),
                SizedBox(
                  height: screenUtils.height(context: context) / 35,
                ),
                Container(
                  alignment: Alignment.center,
                  width: screenUtils.width(context: context),
                  // color: Colors.green,
                  child: appTextWidget(
                    letterSpacing: 30,
                    textAlign: TextAlign.start,
                    context: context,
                    text: code,
                    fontWeight: FontWeight.w600,
                    textSize: 25,
                  ),
                ),
                Spacer(),
                Obx(
                  () {
                    return appElevatedButtonWidget2(
                      borderRadius: 5,
                      buttonWidth: screenUtils.width(context: context),
                      context: context,
                      buttonName: buttonName.value,
                      onPressed: () {
                        Clipboard.setData(
                          ClipboardData(
                            text: code,
                          ),
                        );
                        buttonName.value =
                            AppStrings.invitePolicyScreenCopiedToClipboardText;
                        update();
                      },
                    );
                  },
                ),
                SizedBox(height: screenUtils.height(context: context) / 50),
              ],
            ),
          ),
        );
      },
    );
  }

  void shareLinkButtonTapAction() {
    ShareLinkWithTitleService.shared.shareLinkWithTitle(
      title: "CGT Referrals",
      subTitle:
          "Hi there!\nDownload the CGT Aesthetics app using this link: https://cgtaesthetics.com/\nDon’t forget to use my referral code: $referralCode",
    );
  }

  void myRewardsHyperLintTapAction() {
    Get.toNamed(AppRoutes.rewardsScreen);
  }
}
