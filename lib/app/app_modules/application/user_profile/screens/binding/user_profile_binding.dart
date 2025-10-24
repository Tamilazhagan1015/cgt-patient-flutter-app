import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class UserProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserProfileController>(() {
      return UserProfileController();
    });
  }
}

