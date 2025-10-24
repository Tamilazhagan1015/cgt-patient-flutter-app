import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_modules/application/recommendations/recommended_products/controller/recommended_products_controller.dart';
import 'package:cgt_aesthetics/app/app_modules/application/recommendations/recommended_treatment/controller/recommended_treatment_controller.dart';
import 'package:intl/intl.dart';

import '../../../../../app_repositories/network/models/success_models/customer_recommended_product/customer_recommended_product_model.dart';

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

class RecommendedProductsScreenView
    extends GetView<RecommendedProductsScreenController> {
  RecommendedProductsScreenView({super.key});

  String descriptionText =
      "This is a brief summary of the booking, treatment details, or notes that might be too long to show at once. It could contain more info about the treatment plan or doctor notes.";
  @override
  Widget build(BuildContext context) {
    return GetBuilder<RecommendedTreatmentScreenController>(
        builder: (recommendedTreatmentScreenController) {
      final recommendedProducts = controller.recommendedProducts;

      return Obx(() {
        if (controller.isLoading.value && !controller.isLoadingMore.value) {
          return const Center(child: CircularProgressIndicator(
            color: AppColor.loaderWidgetColor,
          ));
        }

        return Stack(
          children: [
            recommendedProducts.isEmpty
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
                    itemCount: recommendedProducts.length +
                        ((controller.isLoadingMore.value &&
                                controller.currentPage < controller.totalPages)
                            ? 1
                            : 0),
                    itemBuilder: (context, index) {
                      if (index >= recommendedProducts.length) {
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

                      return _buildBookingItem(context, recommendedProducts[index]);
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

  Widget _buildBookingItem(BuildContext context, CustomerRecommendedProductModel model) {
    final employeeName = model.staffName ?? "N/A";
    final serviceName = model.productName ?? "Service";
    final imageUrl = model.imageUrl ?? "";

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

    return Container(
      padding: EdgeInsets.only(
        top: screenUtils.height(context: context) / 50,
        bottom: screenUtils.height(context: context) / 35,
        left: screenUtils.width(context: context) / 20,
        right: screenUtils.width(context: context) / 20,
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
          SizedBox(height: 10),
          //View more text
          ExpandableTextWidget(
            text: descriptionText,
            style: TextStyle(
              color: AppColor.secondaryTextColor,
              fontSize: 14,
            ),
          ),
          SizedBox(height: screenUtils.height(context: context) / 40),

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
                        //View more text
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ExpandableTextWidget extends StatefulWidget {
  final String text;
  final TextStyle? style;

  const ExpandableTextWidget({
    Key? key,
    required this.text,
    this.style,
  }) : super(key: key);

  @override
  _ExpandableTextWidgetState createState() => _ExpandableTextWidgetState();
}

class _ExpandableTextWidgetState extends State<ExpandableTextWidget> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          maxLines: _expanded ? null : 2,
          overflow: _expanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: widget.style ?? textTheme.bodyMedium,
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              _expanded = !_expanded;
            });
          },
          child: Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(
              _expanded ? 'View less' : 'View more',
              style: TextStyle(
                color: AppColor.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        )
      ],
    );
  }
}
