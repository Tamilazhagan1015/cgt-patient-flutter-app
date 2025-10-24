import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_modules/application/recommendations/recommended_products/controller/recommended_products_controller.dart';

class RecommendedProductsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RecommendedProductsScreenController>(() {
      return RecommendedProductsScreenController();
    });
  }
}
