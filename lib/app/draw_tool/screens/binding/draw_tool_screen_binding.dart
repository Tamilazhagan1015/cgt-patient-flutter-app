import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/draw_tool/screens/controller/draw_tool_screen_controller.dart';

class DrawToolScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DrawToolScreenController>(() {
      return DrawToolScreenController();
    });
  }
}
