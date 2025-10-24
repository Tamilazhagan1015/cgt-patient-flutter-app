import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ForgotPasswordSuccessScreenController extends GetxController {

  var emailText = '';

  @override
  Future<void> onInit() async {
    super.onInit();
    emailText = Get.arguments[0];
  }

  void backToLoginButtonTapAction() {
    Get.offAllNamed(AppRoutes.loginScreen);
  }
}