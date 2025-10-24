import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class SpecialRewardsScreenView extends GetView<SpecialRewardsScreenController> {
  const SpecialRewardsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SpecialRewardsScreenController>(
      init: SpecialRewardsScreenController(),
      builder: (specialRewardsScreenController) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: AppColor.appBackgroundColor,
              body: Column(
                children: [
                  SizedBox(height: screenUtils.height(context: context) / 10),
                  Center(
                    child: Image.asset(
                      AppImages.specialRewardsEmptyImage,
                      scale: 4.2,
                    ),
                  ),
                  SizedBox(height: screenUtils.height(context: context) / 30),
                  appTextWidget(
                    letterSpacing: 0.5,
                    context: context,
                    text: "No Special Rewards Yet!",
                    fontWeight: FontWeight.bold,
                    textSize: 16,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
