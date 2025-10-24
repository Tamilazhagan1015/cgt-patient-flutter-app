import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class YoutubeVideoForOnlyAndroidBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<YoutubeVideoForOnlyAndroidController>(() {
      return YoutubeVideoForOnlyAndroidController();
    });
  }
}

