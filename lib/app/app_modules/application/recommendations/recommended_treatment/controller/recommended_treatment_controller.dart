import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_completed_history_model/customer_completed_history_model.dart';
import 'package:intl/intl.dart';

import '../../../../../app_repositories/network/models/success_models/customer_recommended_treatment/customer_recommended_treatment_model.dart';

class RecommendedTreatmentScreenController extends GetxController {
  var isSelected = false.obs;
  var isLoading = false.obs;
  List<Completed> filteredBookings = [];
  List<CustomerRecommendedTreatmentModel> recommendedTreatments = [];
// Format current date as "2025-04-16T00:00:00-0000"
  final formattedDate =
      DateFormat("yyyy-MM-dd").format(DateTime.now()) + "T23:59:00-0000";

  var currentPage = 1;
  var totalPages = 1;
  var customerID;
  var isLoadingMore = false.obs;
  final ScrollController scrollController = ScrollController();

  void backIconTapAction() {
    Get.back();
  }

  void serviceDescriptionTapAction() {
    Get.toNamed(AppRoutes.serviceDescriptionScreen);
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    customerID = appPreferences.getCustomerID();
    debugPrint("customerID: $customerID");
    await fetchRecommendedTreatment(false);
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
      fetchRecommendedTreatment(true);
    }
  }

  Future<void> fetchRecommendedTreatment(bool isFromMore) async {
    try {
      isLoading.value = true;
      update();
      var response = await apiService.simpleGetRequest(
          endpoint:
              "${ApiConstants.baseUrlCustom}${ApiConstants.customerRecommendedTreatment}$customerID", //119713975
          successFromJson: (json) => (json as List)
              .map((x) => CustomerRecommendedTreatmentModel.fromJson(x))
              .toList());
      recommendedTreatments = response;
    } catch (error) {
      debugPrint("Recommended Treatment API Exception: ${error.toString()}");
    } finally {
      isLoading.value = false;
      update();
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
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: appNetworkImageWidget(
                                  fit: BoxFit.cover,
                                  imageUrl: image,
                                  context: context,
                                  imageHeight:
                                      screenUtils.height(context: context) / 18,
                                  imageWidth:
                                      screenUtils.width(context: context) / 8,
                                  errorWidgetContainerHeight:
                                      screenUtils.height(context: context) / 18,
                                  errorWidgetContainerWidth:
                                      screenUtils.width(context: context) / 8,
                                  errorImageScale: 3,
                                ),
                              ),
                              SizedBox(
                                  width:
                                      screenUtils.width(context: context) / 35),
                              Container(
                                width:
                                    screenUtils.width(context: context) / 2.5,
                                alignment: Alignment.centerLeft,
                                child: appTextWidget(
                                  textOverflow: TextOverflow.ellipsis,
                                  context: context,
                                  text: name,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Spacer(),
                              appTextWidget(
                                context: context,
                                text: "\$$price",
                                textColor:
                                    AppColor.primaryTextColor.withAlpha(115),
                                fontWeight: FontWeight.bold,
                                textSize: 14,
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
}
