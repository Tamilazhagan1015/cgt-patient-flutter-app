import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class YoutubeVideoForOnlyAndroidController extends GetxController {
  var videoId = "".obs;
  YoutubePlayerController? youtubePlayerController;

  @override
  void onInit() {
    super.onInit();
    print("Video ID: ${videoId.value}");
    Future.microtask(
      () async {
        await SystemChrome.setPreferredOrientations([
          DeviceOrientation.landscapeLeft,
        ]);
        youtubePlayerController = YoutubePlayerController(
          initialVideoId: videoId.value,
          flags: YoutubePlayerFlags(
            disableDragSeek: true,
            showLiveFullscreenButton: true,
            hideControls: false,
            controlsVisibleAtStart: false,
            forceHD: true,
            autoPlay: true,
            mute: false,
            enableCaption: false,
          ),
        );
      },
    );

    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      videoId.value = Get.arguments[0];
      debugPrint("Video ID: ${videoId.value}");
    } else {
      debugPrint("Invalid or missing arguments");
    }
  }

  @override
  void onClose() async {
    super.onClose();
    await SystemChrome.setPreferredOrientations(
      [
        DeviceOrientation.portraitUp,
      ],
    );
    youtubePlayerController?.dispose();
  }
}
