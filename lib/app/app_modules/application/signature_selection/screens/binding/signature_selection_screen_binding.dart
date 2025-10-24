import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class SignatureSelectionScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignatureSelectionScreenController>(() {
      return SignatureSelectionScreenController();
    });
  }
}
