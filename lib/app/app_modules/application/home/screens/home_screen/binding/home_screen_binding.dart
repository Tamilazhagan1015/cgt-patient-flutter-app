import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class HomeScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<HomeScreenController>(
      HomeScreenController(),
      permanent: true,
    );
    // Get.lazyPut<HomeScreenController>(() {
    //   return HomeScreenController();
    // });
    
  }
}

