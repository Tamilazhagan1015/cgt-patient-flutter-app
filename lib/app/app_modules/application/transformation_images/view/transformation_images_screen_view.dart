import 'dart:ui';
import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_modules/application/transformation_images/controller/transformation_images_screen_controller.dart';

class TransformationImagesScreenView
    extends GetView<TransformationImagesScreenController> {
  const TransformationImagesScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TransformationImagesScreenController>(
      builder: (transformationImagesScreenController) {
        return Stack(
          children: [
            PopScope(
              canPop: false,
              child: Scaffold(
                backgroundColor: AppColor.appBackgroundColor.withAlpha(240),
                body: Column(
                  children: [
                    SizedBox(height: 32),
                    appAppbarWidget(
                      context: context,
                      onBackIconTapAction: () {
                        transformationImagesScreenController
                            .backIconTapAction();
                      },
                      screenTitle: AppStrings.transformationImagesText,
                    ),
                    Container(
                      color: AppColor.primaryColor,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 12.0, bottom: 16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            appTextWidget(
                                context: context,
                                text: "Before",
                                textSize: 16,
                                fontWeight: FontWeight.bold),
                            appTextWidget(
                                context: context,
                                text: "After",
                                textSize: 16,
                                fontWeight: FontWeight.bold)
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: (transformationImagesScreenController
                                  .patientGalleryList?.isEmpty ??
                              true)
                          ? Center(
                              child: appTextWidget(
                                  context: context, text: "No images found"))
                          : SingleChildScrollView(
                              padding: EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  ...controller.patientGalleryList
                                          ?.map((galleryItem) {
                                        final title = galleryItem.serviceName ??
                                            'No Title';
                                        final imageUrl =
                                            galleryItem.preSignedUrl;

                                        return imageUrl != null
                                            ? Column(
                                                children: [
                                                  buildBlurredImageCard(
                                                      context, title, imageUrl),
                                                  SizedBox(
                                                      height:
                                                          10), // 10px spacing between cards
                                                ],
                                              )
                                            : SizedBox(); // Skip if no image
                                      }).toList() ??
                                      [],
                                ],
                              ),
                            ),
                      // : SingleChildScrollView(
                      //     padding: EdgeInsets.all(16),
                      //     child: Column(
                      //       children: controller.patientGalleryList
                      //               ?.map((galleryItem) {
                      //             final title =
                      //                 galleryItem.serviceName ?? 'No Title';
                      //             final imageUrl = galleryItem.preSignedUrl;

                      //             return imageUrl != null
                      //                 ? buildBlurredImageCard(
                      //                     context, title, imageUrl)
                      //                 : SizedBox(); // Skip if no image
                      //           }).toList() ??
                      //           [],
                      //     ),
                      //   ),
                    ),
                  ],
                ),
              ),
            ),
            if (controller.isLoadingPatientGallery) appLoaderWidget()
          ],
        );
      },
    );
  }

  Widget buildBlurredImageCard(
      BuildContext context, String title, String imageUrl) {
    final width = screenUtils.width(context: context);
    return Container(
      decoration: BoxDecoration(
        color: AppColor.appBackgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 10),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: appTextWidget(
              context: context,
              text: title,
              textSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8),
          Container(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.symmetric(horizontal: width / 30),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
            ),
            width: width,
            child: Stack(
              children: [
                Positioned.fill(
                  child: appNetworkImageWidget(
                    fit: BoxFit.cover,
                    imageUrl: imageUrl,
                    context: context,
                  ),
                ),
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(color: Colors.black.withOpacity(0.1)),
                  ),
                ),
                Center(
                  child: appNetworkImageWidget(
                    fit: BoxFit.contain,
                    imageUrl: imageUrl,
                    context: context,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
        ],
      ),
    );
  }

  // Widget buildBlurredImageCard(BuildContext context, String title) {
  //   final width = screenUtils.width(context: context);
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Padding(
  //         padding: EdgeInsets.symmetric(horizontal: 20),
  //         child: appTextWidget(
  //           context: context,
  //           text: title,
  //           textSize: 18,
  //           fontWeight: FontWeight.w600,
  //         ),
  //       ),
  //       SizedBox(height: 8),
  //       Container(
  //         clipBehavior: Clip.antiAlias,
  //         margin: EdgeInsets.symmetric(horizontal: width / 30),
  //         decoration: BoxDecoration(
  //           borderRadius: BorderRadius.circular(16),
  //         ),
  //         width: width,
  //         child: Stack(
  //           children: [
  //             Positioned.fill(
  //               child: appNetworkImageWidget(
  //                 fit: BoxFit.cover,
  //                 imageUrl:
  //                     "https://drive.google.com/uc?export=view&id=1Cesv4SpaS3tHXIQf8m1meBAuTBNKpECV",
  //                 context: context,
  //               ),
  //             ),
  //             Positioned.fill(
  //               child: BackdropFilter(
  //                 filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
  //                 child: Container(color: Colors.black.withOpacity(0.1)),
  //               ),
  //             ),
  //             Center(
  //               child: appNetworkImageWidget(
  //                 fit: BoxFit.contain,
  //                 imageUrl:
  //                     "https://drive.google.com/uc?export=view&id=1Cesv4SpaS3tHXIQf8m1meBAuTBNKpECV",
  //                 context: context,
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //       SizedBox(height: 16),
  //     ],
  //   );
  // }

  // Widget buildBlurredImageCard(BuildContext context) {
  //   final width = screenUtils.width(context: context);
  //   return Container(
  //     clipBehavior: Clip.antiAlias,
  //     margin: EdgeInsets.symmetric(horizontal: width / 30, vertical: 10),
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(16),
  //     ),
  //     width: width,
  //     child: Stack(
  //       children: [
  //         Positioned.fill(
  //           child: appNetworkImageWidget(
  //             fit: BoxFit.cover,
  //             imageUrl:
  //                 "https://drive.google.com/uc?export=view&id=1Cesv4SpaS3tHXIQf8m1meBAuTBNKpECV",
  //             context: context,
  //           ),
  //         ),
  //         Positioned.fill(
  //           child: BackdropFilter(
  //             filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
  //             child: Container(color: Colors.black.withOpacity(0.1)),
  //           ),
  //         ),
  //         Center(
  //           child: appNetworkImageWidget(
  //             fit: BoxFit.contain,
  //             imageUrl:
  //                 "https://drive.google.com/uc?export=view&id=1Cesv4SpaS3tHXIQf8m1meBAuTBNKpECV",
  //             context: context,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
