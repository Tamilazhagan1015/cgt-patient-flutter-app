import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class YoutubeVideoForOnlyAndroidView
    extends GetView<YoutubeVideoForOnlyAndroidController> {
  const YoutubeVideoForOnlyAndroidView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<YoutubeVideoForOnlyAndroidController>(
      builder: (youtubeVideoForOnlyAndroidController) {
        return Scaffold(
          backgroundColor: AppColor.appSecondaryBackgroundColor,
          body: Stack(
            children: [
              Container(
                height: screenUtils.height(context: context),
                width: screenUtils.width(context: context),
                color: AppColor.appSecondaryBackgroundColor,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: orientation.isPortrait(context)
                            ? screenUtils.height(context: context) / 20
                            : screenUtils.height(context: context) / 40,
                      ),
                      SizedBox(height: orientation.isPortrait(context) ? screenUtils.height(context: context) / 3.2 : 0,),                      SizedBox(
                        height: orientation.isPortrait(context)
                            ? screenUtils.height(context: context) / 3.8
                            : 350,
                        width: orientation.isPortrait(context)
                            ? null
                            : screenUtils.width(context: context) / 1.2,
                        child: YoutubePlayer(
                          bottomActions: const [
                            CurrentPosition(),
                            ProgressBar(isExpanded: true),
                            RemainingDuration(),
                            FullScreenButton(),
                          ],
                          controller:
                          youtubeVideoForOnlyAndroidController.youtubePlayerController!,
                          showVideoProgressIndicator: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: orientation.isPortrait(context) ? screenUtils.height(context: context) / 18 : screenUtils.height(context: context) / 10,
                right: orientation.isPortrait(context) ? screenUtils.width(context: context) / 15 : screenUtils.width(context: context) / 25,
                child: GestureDetector(
                  onTap: () {
                    youtubeVideoForOnlyAndroidController.youtubePlayerController?.dispose();
                    Get.back();
                  },
                  child: Image.asset(
                    AppIcons.cancelIcon,
                    scale: 3.5,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

}
