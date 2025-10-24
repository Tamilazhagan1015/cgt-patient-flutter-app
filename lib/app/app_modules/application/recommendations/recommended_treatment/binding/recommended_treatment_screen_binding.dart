import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_modules/application/recommendations/recommended_treatment/controller/recommended_treatment_controller.dart';

class RecommendedTreatmentScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RecommendedTreatmentScreenController>(() {
      return RecommendedTreatmentScreenController();
    });
  }
}
