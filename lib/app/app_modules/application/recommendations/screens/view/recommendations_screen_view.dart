import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_modules/application/recommendations/recommended_products/controller/recommended_products_controller.dart';
import 'package:cgt_aesthetics/app/app_modules/application/recommendations/recommended_products/view/recommended_products_screen_view.dart';
import 'package:cgt_aesthetics/app/app_modules/application/recommendations/recommended_treatment/controller/recommended_treatment_controller.dart';
import 'package:cgt_aesthetics/app/app_modules/application/recommendations/recommended_treatment/view/recommended_treatment_screen_view.dart';

class RecommendationsScreenView
    extends GetView<RecommendationsScreenController> {
  const RecommendationsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final recommendedTreatmentScreenController =
        Get.put(RecommendedTreatmentScreenController());
    final recommendedProductsScreenController =
        Get.put(RecommendedProductsScreenController());

    return GetBuilder<RecommendationsScreenController>(
      builder: (recommendationsScreenController) {
        return Stack(
          children: [
            DefaultTabController(
              length: 2,
              child: PopScope(
                canPop: false,
                child: Scaffold(
                  backgroundColor: AppColor.appBackgroundColor,
                  body: Column(
                    children: [
                      SizedBox(
                          height: screenUtils.height(context: context) / 20),
                      appAppbarWidget(
                        context: context,
                        onBackIconTapAction: () {
                          recommendationsScreenController.backIconTapAction();
                        },
                        screenTitle: AppStrings.recommendationsScreenTitleText,
                      ),
                      Container(
                        padding: EdgeInsets.all(4),
                        margin: EdgeInsets.only(
                            left: 15, right: 15, top: 15, bottom: 8),
                        decoration: BoxDecoration(
                          // color: Colors.green,
                          borderRadius: BorderRadius.circular(7),
                          border: Border.all(color: AppColor.primaryColor),
                        ),
                        height: 38,
                        child: TabBar(
                          // splashFactory: NoSplash.splashFactory, // <-- Add this
                          // overlayColor: WidgetStatePropertyAll(Colors.transparent),
                          splashBorderRadius: BorderRadius.circular(8),
                          overlayColor: WidgetStatePropertyAll(
                            AppColor.primaryColor.withValues(alpha: 0.2),
                          ),
                          onTap: (value) {
                            // debugPrint("Appointment History Selected Tab: $value");
                            // if (value == 1) {
                            //   controller.fetchAppointmentCompletedTabDataOnce();
                            // } else if (value == 2) {
                            //   controller.fetchAppointmentCancelledTabDataOnce();
                            // }
                          },
                          labelColor: AppColor.appBackgroundColor,
                          unselectedLabelColor: AppColor.secondaryTextColor,
                          dividerColor: Colors.transparent,
                          indicatorColor: AppColor.primaryColor,
                          indicatorSize: TabBarIndicatorSize.tab,
                          indicator: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: AppColor.primaryColor,
                          ),
                          labelStyle: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                            fontFamily: AppFonts.primaryFont,
                          ),
                          unselectedLabelStyle: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w100,
                            fontFamily: AppFonts.primaryFont,
                          ),
                          tabs: [
                            Tab(text: AppStrings.treatmentText),
                            Tab(text: AppStrings.productsText),
                          ],
                        ),
                      ),
                      // Tab View
                      Expanded(
                        child: TabBarView(
                          physics: NeverScrollableScrollPhysics(),
                          children: [
                            RecommendedTreatmentScreenView(),
                            RecommendedProductsScreenView(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Obx(() {
            //   return recommendedTreatmentScreenController.isLoading.value
            //       ? appLoaderWidget()
            //       : recommendedProductsScreenController.isLoading.value
            //           ? appLoaderWidget()
            //           : SizedBox.shrink();
            // }),
          ],
        );
      },
    );
  }
}
