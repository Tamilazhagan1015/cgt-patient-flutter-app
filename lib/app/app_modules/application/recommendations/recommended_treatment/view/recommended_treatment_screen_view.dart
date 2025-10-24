import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_modules/application/recommendations/recommended_treatment/controller/recommended_treatment_controller.dart';
import 'package:intl/intl.dart';

import '../../../../../app_repositories/network/models/success_models/customer_recommended_treatment/customer_recommended_treatment_model.dart';

String getDaySuffix(int day) {
  if (day >= 11 && day <= 13) {
    return "th";
  }
  switch (day % 10) {
    case 1:
      return "st";
    case 2:
      return "nd";
    case 3:
      return "rd";
    default:
      return "th";
  }
}

class RecommendedTreatmentScreenView
    extends GetView<RecommendedTreatmentScreenController> {
  const RecommendedTreatmentScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RecommendedTreatmentScreenController>(
        builder: (recommendedTreatmentScreenController) {
      final recommendedTreatments = controller.recommendedTreatments;

      return Obx(() {
        if (controller.isLoading.value && !controller.isLoadingMore.value) {
          return const Center(child: CircularProgressIndicator(
            color: AppColor.loaderWidgetColor,
          ));
        }

        return Stack(
          children: [
            recommendedTreatments.isEmpty
                ? Center(
                    child: appTextWidget(
                      textAlign: TextAlign.center,
                      context: context,
                      text: AppStrings.noRecommendationsFound,
                      textSize: 17,
                      fontWeight: FontWeight.bold,
                      textColor:
                          AppColor.secondaryTextColor.withValues(alpha: 0.6),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.only(
                        left: 8, right: 8, top: 8, bottom: 25),
                    controller: controller.scrollController,
                    itemCount: recommendedTreatments.length +
                        ((controller.isLoadingMore.value &&
                                controller.currentPage < controller.totalPages)
                            ? 1
                            : 0),
                    itemBuilder: (context, index) {
                      if (index >= recommendedTreatments.length) {
                        if (controller.isLoadingMore.value &&
                            controller.currentPage < controller.totalPages) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: CircularProgressIndicator(
                                color: AppColor.primaryColor,
                              ),
                            ),
                          );
                        } else {
                          return Container();
                        }
                      }

                      return _buildBookingItem(context, recommendedTreatments[index]);
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(
                        height: screenUtils.height(context: context) / 70,
                      );
                    },
                  ),
          ],
        );
      });
    });
  }

  Widget _buildBookingItem(BuildContext context, CustomerRecommendedTreatmentModel model) {
    final employeeName = model.staffName ?? "N/A";
    final serviceName = model.serviceName ?? "Service";
    final imageUrl = model.imageUrl ?? "";
    final treatmentId = int.parse(model.serviceId ?? "0");
    final treatmentDuration = int.parse(model.totalDuration ?? "0");
    final price = model.price ?? "0";

    // Parse and format date time
    final appointmentDate = model.createdAt ?? "Jul 27, 2025, 12:34:58 PM";
    // Parse the non-ISO8601 date string using DateFormat
    final inputFormat = DateFormat("MMM d, yyyy, hh:mm:ss a");
    final dateTime = inputFormat.parse(appointmentDate);

    final offsetDuration = const Duration(hours: 0);
    final localDateTime = dateTime.add(offsetDuration);

    // Get day suffix (if you want to include it)
    final daySuffix = getDaySuffix(localDateTime.day);

    // Format as "21 April 2025"
    final formattedDate = "${localDateTime.day} ${DateFormat('MMMM yyyy').format(localDateTime)}";

    final amount = model.price;

    return Container(
      padding: EdgeInsets.only(
        top: 8,
        bottom: 8,
        left: 16,
        right: 16,
      ),
      width: screenUtils.width(context: context),
      decoration: BoxDecoration(
        color: AppColor.appBackgroundColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: AppColor.appSecondaryBackgroundColor.withValues(alpha: 0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.appSecondaryBackgroundColor.withValues(alpha: 0.13),
            blurRadius: 7,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Service image and name
          Row(
            children: [
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: appNetworkImageWidget(
                  borderRadius: BorderRadius.circular(12),
                  imageUrl: imageUrl,
                  context: context,
                  imageHeight: screenUtils.height(context: context) / 12,
                  imageWidth: screenUtils.width(context: context) / 5.2,
                  errorWidgetContainerHeight:
                      screenUtils.height(context: context) / 12,
                  errorWidgetContainerWidth:
                      screenUtils.width(context: context) / 5.2,
                  errorImageScale: 2,
                ),
              ),
              SizedBox(width: screenUtils.width(context: context) / 25),
              SizedBox(
                width: screenUtils.width(context: context) / 1.65,
                child: appTextWidget(
                  textAlign: TextAlign.left,
                  context: context,
                  text: serviceName,
                  textSize: 16,
                  fontWeight: FontWeight.bold,
                  textColor: AppColor.primaryTextColor,
                ),
              ),
            ],
          ),

          SizedBox(height: 14),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // First Row - Date and Time
              Row(
                children: [
                  // Date Section
                  Flexible(
                    flex: 1,
                    child: Row(
                      children: [
                        Image.asset(
                          AppIcons.calendar2Icon,
                          scale: 3.8,
                        ),
                        SizedBox(width: 8),
                        Flexible(
                          child: appTextWidget(
                            context: context,
                            text: formattedDate,
                            textColor: AppColor.secondaryTextColor,
                            textSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 16), // Space between the two sections
                  // Doctor Section
                  Flexible(
                    flex: 1,
                    child: Row(
                      children: [
                        Image.asset(
                          AppIcons.stethoscopeIcon,
                          scale: 3.8,
                        ),
                        SizedBox(width: 8),
                        Flexible(
                          child: appTextWidget(
                            textAlign: TextAlign.left,
                            textOverflow: TextOverflow.ellipsis,
                            context: context,
                            text: "$employeeName",
                            textColor: AppColor.secondaryTextColor,
                            textSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 10),
          // Service description button
          appElevatedButtonWidget2(
            buttonWidth: screenUtils.width(context: context),
            borderRadius: 6,
            context: context,
            buttonName: AppStrings.serviceDescription,
            onPressed: () {
              Get.toNamed(
                AppRoutes.serviceDescriptionScreen,
                arguments: [
                  treatmentId,
                  serviceName,
                  imageUrl,
                  treatmentDuration,
                  "Recommendations",
                  price,
                  3,
                  ""
                ],
              );
            },
            textSize: 13,
          ),
        ],
      ),
    );
  }
}
