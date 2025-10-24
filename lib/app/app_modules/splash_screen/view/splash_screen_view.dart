import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashScreenController>(
      id: AppStrings.splashScreenId,
      builder: (splashScreenController) {
        return Scaffold(
          backgroundColor: AppColor.appBackgroundColor,
          body: Center(
            child: Image.asset(
              AppLogo.appLogo,
              scale: 22,
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }
}
