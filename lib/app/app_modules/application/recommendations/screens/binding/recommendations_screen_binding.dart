import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class RecommendationsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RecommendationsScreenController>(() {
      return RecommendationsScreenController();
    });
  }
}
