import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import '../controller/products_screen_controller.dart';

class ProductsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductsScreenController>(() {
      return ProductsScreenController();
    });
  }
}