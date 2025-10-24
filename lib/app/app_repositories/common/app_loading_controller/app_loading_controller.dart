import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

var appLoadingController = AppLoadingController.appLoadingController;

class AppLoadingController {
  AppLoadingController._();

  static final AppLoadingController appLoadingController = AppLoadingController._();

  var isLoading = false.obs;

  var isLoading2 = false.obs;

  void showLoading() {
    isLoading.value = true;
  }

  void hideLoading() {
    isLoading.value = false;
  }

  void showLoading2() {
    isLoading2.value = true;
  }

  void hideLoading2() {
    isLoading2.value = false;
  }
}
