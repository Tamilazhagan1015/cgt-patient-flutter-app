import 'dart:ui';

import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ServiceDescriptionScreenView
    extends GetView<ServiceDescriptionScreenController> {
  const ServiceDescriptionScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ServiceDescriptionScreenController>(
      builder: (serviceDescriptionScreenController) {
        if (controller.serviceModel.value == null) {
          return Scaffold(
            // backgroundColor: AppColor.appBackgroundColor,
            body: Center(
              child: appLoaderWidget(),
            ),
          );
        }
        final model = controller.serviceModel.value;
        return Stack(
          children: [
            Scaffold(
                backgroundColor: AppColor.appBackgroundColor,
                body: SafeArea(
                  child: Column(
                    children: [
                      appAppbarWidget(
                        isLeadingIconVisible: true,
                        context: context,
                        onBackIconTapAction: () {
                          serviceDescriptionScreenController
                              .backIconTapAction();
                        },
                        screenTitle:
                            AppStrings.serviceDescriptionScreenTitleText,
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          physics: BouncingScrollPhysics(),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 20,
                              ),
                              appTextWidget(
                                context: context,
                                text: model?.serviceName ?? "",
                                fontWeight: FontWeight.bold,
                                textSize: 20,
                              ),
                              SizedBox(height: 20),
                              SizedBox(
                                height:
                                    screenUtils.height(context: context) / 3.3,
                                width: screenUtils.width(context: context),
                                child: appNetworkImageWidget(
                                    fit: BoxFit.cover,
                                    imageUrl: model?.primaryImage ?? "",
                                    context: context),
                              ),
                              SizedBox(height: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: screenUtils.width(
                                                context: context) /
                                            20),
                                    // color: Colors.yellow,
                                    width: screenUtils.width(context: context),
                                    child: appTextWidget(
                                      context: context,
                                      text:
                                          "What is ${model?.serviceName ?? ""}?",
                                      textAlign: TextAlign.start,
                                      fontWeight: FontWeight.bold,
                                      textSize: 16,
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: screenUtils.width(
                                                context: context) /
                                            20),
                                    // color: Colors.yellow,
                                    width: screenUtils.width(context: context),
                                    child: appTextWidget(
                                      textAlign: TextAlign.left,
                                      context: context,
                                      text: model?.description ?? "",
                                      fontWeight: FontWeight.normal,
                                      textSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                              model!.beforeAfterImage.isNotEmpty
                                  ? SizedBox(height: 25)
                                  : SizedBox.shrink(),
                              model!.beforeAfterImage.isNotEmpty
                                  ? Container(
                                      alignment: Alignment.centerLeft,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: screenUtils.width(
                                                  context: context) /
                                              20),
                                      // color: Colors.yellow,
                                      width:
                                          screenUtils.width(context: context),
                                      child: appTextWidget(
                                        context: context,
                                        text: "Images",
                                        fontWeight: FontWeight.bold,
                                        textSize: 16,
                                      ),
                                    )
                                  : SizedBox.shrink(),
                              model.beforeAfterImage.isNotEmpty
                                  ? SizedBox(height: 20)
                                  : SizedBox.shrink(),
                              model.beforeAfterImage.isNotEmpty
                                  ? Container(
                                      padding: EdgeInsets.only(
                                        top: screenUtils.height(
                                                context: context) /
                                            90,
                                        bottom: screenUtils.height(
                                                context: context) /
                                            90,
                                      ),
                                      // height: screenUtils.height(context: context) / 3.5,
                                      width:
                                          screenUtils.width(context: context) /
                                              1.11,
                                      decoration: BoxDecoration(
                                        color: AppColor.secondaryColor,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Column(
                                        children: [
                                          CarouselSlider.builder(
                                            itemCount:
                                                model.beforeAfterImage.length,
                                            itemBuilder:
                                                (context, index, realIndex) {
                                              return Container(
                                                clipBehavior: Clip.antiAlias,
                                                margin: EdgeInsets.symmetric(
                                                    horizontal:
                                                        screenUtils.width(
                                                                context:
                                                                    context) /
                                                            30),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                ),
                                                width: screenUtils.width(
                                                    context: context),
                                                child: Stack(
                                                  children: [
                                                    // Background image
                                                    Positioned.fill(
                                                      child:
                                                          appNetworkImageWidget(
                                                        fit: BoxFit
                                                            .cover, // Use cover to fill the entire container
                                                        imageUrl: model
                                                                .beforeAfterImage[
                                                            index],
                                                        context: context,
                                                      ),
                                                    ),
                                                    // Blur effect overlay
                                                    Positioned.fill(
                                                      child: BackdropFilter(
                                                        filter:
                                                            ImageFilter.blur(
                                                                sigmaX: 10,
                                                                sigmaY: 10),
                                                        child: Container(
                                                          color: Colors.black
                                                              .withOpacity(
                                                                  0.1),
                                                        ),
                                                      ),
                                                    ),
                                                    // Foreground image (original)
                                                    Center(
                                                      child:
                                                          appNetworkImageWidget(
                                                        fit: BoxFit.contain,
                                                        imageUrl: model
                                                                .beforeAfterImage[
                                                            index],
                                                        context: context,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                              // Container(
                                              //   clipBehavior: Clip.antiAlias,
                                              //   margin: EdgeInsets.symmetric(
                                              //       horizontal:
                                              //           screenUtils.width(
                                              //                   context:
                                              //                       context) /
                                              //               30),
                                              //   decoration: BoxDecoration(
                                              //     color: Colors.amber,
                                              //     borderRadius:
                                              //         BorderRadius.circular(16),
                                              //   ),
                                              //   width: screenUtils.width(
                                              //       context: context),
                                              //   child: appNetworkImageWidget(
                                              //       fit: BoxFit.contain,
                                              //       imageUrl:
                                              //           model.beforeAfterImage[
                                              //               index],
                                              //       context: context),
                                              // );
                                            },
                                            options: CarouselOptions(
                                              enableInfiniteScroll: false,
                                              viewportFraction: 1,
                                              scrollPhysics:
                                                  BouncingScrollPhysics(),
                                              onPageChanged: (index, reason) {
                                                serviceDescriptionScreenController
                                                    .currentBeforeAfterImage
                                                    .value = index;
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                            height: 15,
                                          ),
                                          SizedBox(
                                            width: screenUtils.width(
                                                context: context),
                                            // color: Colors.deepOrange,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                appTextWidget(
                                                  context: context,
                                                  text: "Before",
                                                  fontWeight: FontWeight.bold,
                                                  textSize: 15,
                                                ),
                                                SizedBox(
                                                    width: screenUtils.width(
                                                            context: context) /
                                                        3.3),
                                                appTextWidget(
                                                  context: context,
                                                  text: "After",
                                                  fontWeight: FontWeight.bold,
                                                  textSize: 15,
                                                ),
                                              ],
                                            ),
                                          ),
                                          model.beforeAfterImage.length > 1
                                              ? Obx(() =>
                                                  AnimatedSmoothIndicator(
                                                    activeIndex:
                                                        serviceDescriptionScreenController
                                                            .currentBeforeAfterImage
                                                            .value,
                                                    count: model
                                                        .beforeAfterImage
                                                        .length,
                                                    effect: ExpandingDotsEffect(
                                                      dotHeight: 8,
                                                      dotWidth: 8,
                                                      activeDotColor:
                                                          AppColor.primaryColor,
                                                      dotColor: AppColor
                                                          .appSecondaryBackgroundColor
                                                          .withValues(
                                                              alpha: 0.3),
                                                    ),
                                                  ))
                                              : const SizedBox.shrink(),
                                        ],
                                      ),
                                    )
                                  : SizedBox.shrink(),
                              model.benefits.isNotEmpty
                                  ? SizedBox(height: 25)
                                  : SizedBox.shrink(),
                              Column(
                                children: [
                                  model.benefits.isNotEmpty
                                      ? Container(
                                          alignment: Alignment.centerLeft,
                                          padding: EdgeInsets.symmetric(
                                              horizontal: screenUtils.width(
                                                      context: context) /
                                                  20),
                                          // color: Colors.yellow,
                                          width: screenUtils.width(
                                              context: context),
                                          child: appTextWidget(
                                            context: context,
                                            text: "Benefits",
                                            fontWeight: FontWeight.bold,
                                            textSize: 16,
                                          ),
                                        )
                                      : SizedBox(),
                                  SizedBox(height: 10),
                                  ListView.separated(
                                    physics: NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: model.benefits.length,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: screenUtils.width(
                                                    context: context) /
                                                15),
                                        alignment: Alignment.centerLeft,
                                        // color: Colors.green,
                                        child: appTextWidget(
                                          textAlign: TextAlign.start,
                                          context: context,
                                          text: "•  ${model.benefits[index]}",
                                          fontWeight: FontWeight.normal,
                                          textSize: 14,
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) {
                                      return SizedBox(
                                        height: screenUtils.height(
                                                context: context) /
                                            120,
                                      );
                                    },
                                  ),
                                ],
                              ),
                              model.pretreatmentRecommendation.isNotEmpty
                                  ? SizedBox(height: 20)
                                  : SizedBox.shrink(),
                              Column(
                                children: [
                                  model.pretreatmentRecommendation.isNotEmpty
                                      ? Container(
                                          alignment: Alignment.centerLeft,
                                          padding: EdgeInsets.symmetric(
                                              horizontal: screenUtils.width(
                                                      context: context) /
                                                  20),
                                          // color: Colors.yellow,
                                          width: screenUtils.width(
                                              context: context),
                                          child: appTextWidget(
                                            context: context,
                                            text:
                                                "Pre-Treatment Recommendations",
                                            fontWeight: FontWeight.bold,
                                            textSize: 16,
                                          ),
                                        )
                                      : SizedBox.shrink(),
                                  SizedBox(height: 10),
                                  ListView.separated(
                                    physics: NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount:
                                        model.pretreatmentRecommendation.length,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: screenUtils.width(
                                                    context: context) /
                                                15),
                                        alignment: Alignment.centerLeft,
                                        // color: Colors.green,
                                        child: appTextWidget(
                                          context: context,
                                          textAlign: TextAlign.start,
                                          text:
                                              "•  ${model.pretreatmentRecommendation[index]}",
                                          fontWeight: FontWeight.normal,
                                          textSize: 14,
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) {
                                      return SizedBox(
                                        height: 10,
                                      );
                                    },
                                  ),
                                ],
                              ),
                              model.afterCare.isNotEmpty
                                  ? SizedBox(height: 25)
                                  : SizedBox.shrink(),
                              Column(
                                children: [
                                  model.afterCare.isNotEmpty
                                      ? Container(
                                          alignment: Alignment.centerLeft,
                                          padding: EdgeInsets.symmetric(
                                              horizontal: screenUtils.width(
                                                      context: context) /
                                                  20),
                                          // color: Colors.yellow,
                                          width: screenUtils.width(
                                              context: context),
                                          child: appTextWidget(
                                            context: context,
                                            text: "After Care",
                                            fontWeight: FontWeight.bold,
                                            textSize: 16,
                                          ),
                                        )
                                      : SizedBox.shrink(),
                                  SizedBox(height: 10),
                                  ListView.separated(
                                    physics: NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: model.afterCare.length,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: screenUtils.width(
                                                    context: context) /
                                                15),
                                        alignment: Alignment.centerLeft,
                                        // color: Colors.green,
                                        child: appTextWidget(
                                          context: context,
                                          textAlign: TextAlign.start,
                                          text: "•  ${model.afterCare[index]}",
                                          fontWeight: FontWeight.normal,
                                          textSize: 14,
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) {
                                      return SizedBox(
                                        height: 10,
                                      );
                                    },
                                  ),
                                ],
                              ),
                              serviceDescriptionScreenController.serviceModel
                                      .value!.relatedVideos.isNotEmpty
                                  ? SizedBox(height: 25)
                                  : SizedBox.shrink(),
                              Column(
                                children: [
                                  serviceDescriptionScreenController
                                          .serviceModel
                                          .value!
                                          .relatedVideos
                                          .isNotEmpty
                                      ? Container(
                                          alignment: Alignment.centerLeft,
                                          padding: EdgeInsets.symmetric(
                                              horizontal: screenUtils.width(
                                                      context: context) /
                                                  20),
                                          // color: Colors.yellow,
                                          width: screenUtils.width(
                                              context: context),
                                          child: appTextWidget(
                                            context: context,
                                            text: "Related Videos",
                                            fontWeight: FontWeight.bold,
                                            textSize: 16,
                                          ),
                                        )
                                      : SizedBox.shrink(),
                                  serviceDescriptionScreenController
                                          .serviceModel
                                          .value!
                                          .relatedVideos
                                          .isNotEmpty
                                      ? SizedBox(height: 20)
                                      : SizedBox.shrink(),
                                  serviceDescriptionScreenController
                                          .serviceModel
                                          .value!
                                          .relatedVideos
                                          .isNotEmpty
                                      ? Container(
                                          padding: EdgeInsets.only(
                                            top: screenUtils.height(
                                                    context: context) /
                                                90,
                                            bottom: screenUtils.height(
                                                    context: context) /
                                                40,
                                          ),
                                          width: screenUtils.width(
                                                  context: context) /
                                              1.11,
                                          decoration: BoxDecoration(
                                            color: AppColor.appBackgroundColor,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            boxShadow: [
                                              BoxShadow(
                                                color: AppColor
                                                    .appSecondaryBackgroundColor
                                                    .withValues(alpha: 0.25),
                                                blurStyle: BlurStyle.normal,
                                                blurRadius: 5,
                                                offset: Offset(0, 3),
                                              ),
                                            ],
                                          ),
                                          child: Column(
                                            children: [
                                              CarouselSlider.builder(
                                                itemCount:
                                                    serviceDescriptionScreenController
                                                        .serviceModel
                                                        .value
                                                        ?.relatedVideos
                                                        .length,
                                                itemBuilder: (context, index,
                                                    realIndex) {
                                                  final videoUrl =
                                                      serviceDescriptionScreenController
                                                              .serviceModel
                                                              .value
                                                              ?.relatedVideos[
                                                          index];
                                                  final videoId = YoutubePlayer
                                                      .convertUrlToId(
                                                          videoUrl ?? '');
                                                  return Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              16),
                                                      // color: Colors.green,
                                                    ),
                                                    margin:
                                                        EdgeInsets.symmetric(
                                                      horizontal:
                                                          screenUtils.width(
                                                                  context:
                                                                      context) /
                                                              30,
                                                    ),
                                                    clipBehavior:
                                                        Clip.antiAlias,
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        serviceDescriptionScreenController
                                                            .youtubeVideoCardTapAction(
                                                          context: context,
                                                          index: index,
                                                          videoId: videoId,
                                                        );
                                                      },
                                                      child: Stack(
                                                        children: [
                                                          Positioned.fill(
                                                            child:
                                                                appNetworkImageWidget(
                                                              fit: BoxFit.cover,
                                                              imageUrl: videoId !=
                                                                      null
                                                                  ? YoutubePlayer
                                                                      .getThumbnail(
                                                                      videoId:
                                                                          videoId,
                                                                      quality:
                                                                          ThumbnailQuality
                                                                              .high,
                                                                    )
                                                                  : '',
                                                              context: context,
                                                            ),
                                                          ),
                                                          Container(
                                                            color: AppColor
                                                                .appSecondaryBackgroundColor
                                                                .withValues(
                                                                    alpha: 0.3),
                                                          ),
                                                          Center(
                                                            child: Icon(
                                                              Icons
                                                                  .play_circle_fill_rounded,
                                                              color: AppColor
                                                                  .appBackgroundColor,
                                                              size: 50,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                },
                                                options: CarouselOptions(
                                                  enableInfiniteScroll: false,
                                                  viewportFraction: 1,
                                                  scrollPhysics:
                                                      BouncingScrollPhysics(),
                                                  // height: screenUtils.height(context: context) / 2.3,
                                                  onPageChanged:
                                                      (index, reason) {
                                                    serviceDescriptionScreenController
                                                        .currentRelatedVideos
                                                        .value = index;
                                                  },
                                                ),
                                              ),
                                              SizedBox(
                                                  height: screenUtils.height(
                                                          context: context) /
                                                      50),
                                              Obx(
                                                () => AnimatedSmoothIndicator(
                                                  activeIndex:
                                                      serviceDescriptionScreenController
                                                          .currentRelatedVideos
                                                          .value,
                                                  count: model
                                                      .relatedVideos.length,
                                                  effect: ExpandingDotsEffect(
                                                    dotHeight: 8,
                                                    dotWidth: 8,
                                                    activeDotColor:
                                                        AppColor.primaryColor,
                                                    dotColor: AppColor
                                                        .appSecondaryBackgroundColor
                                                        .withValues(alpha: 0.3),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      : SizedBox.shrink(),
                                ],
                              ),
                              model.faqAnswer.isNotEmpty
                                  ? SizedBox(height: 25)
                                  : SizedBox.shrink(),
                              Column(
                                children: [
                                  model.faqAnswer.isNotEmpty
                                      ? Container(
                                          alignment: Alignment.centerLeft,
                                          padding: EdgeInsets.symmetric(
                                              horizontal: screenUtils.width(
                                                      context: context) /
                                                  20),
                                          // color: Colors.yellow,
                                          width: screenUtils.width(
                                              context: context),
                                          child: appTextWidget(
                                            context: context,
                                            text: "Frequently Asked Questions",
                                            fontWeight: FontWeight.bold,
                                            textSize: 16,
                                          ),
                                        )
                                      : SizedBox.shrink(),
                                  SizedBox(height: 20),
                                  ListView.separated(
                                    physics: NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: model.faqAnswer.length,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal: screenUtils.width(
                                                    context: context) /
                                                20),
                                        decoration: BoxDecoration(
                                          color: AppColor
                                              .appSecondaryBackgroundColor
                                              .withValues(alpha: 0.04),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: ExpansionTile(
                                          onExpansionChanged: (isExpanded) {
                                            serviceDescriptionScreenController
                                                .toggleExpansion(
                                                    index, isExpanded);
                                          },
                                          shape: const RoundedRectangleBorder(
                                            side: BorderSide.none,
                                          ),
                                          title: appTextWidget(
                                            textAlign: TextAlign.start,
                                            context: context,
                                            text: model
                                                .faqAnswer[index].question,
                                            fontWeight: FontWeight.bold,
                                            textSize: 14,
                                          ),
                                          trailing: Icon(
                                            serviceDescriptionScreenController
                                                    .expandedIndices
                                                    .contains(index)
                                                ? FontAwesomeIcons.chevronUp
                                                : FontAwesomeIcons.chevronDown,
                                            color: AppColor
                                                .appSecondaryBackgroundColor,
                                            size: 14,
                                          ),
                                          children: [
                                          Align(
                                          alignment: Alignment.centerLeft,
                                          child: appTextWidget(
                                              textAlign: TextAlign.start,
                                              context: context,
                                              text:
                                                  model.faqAnswer[index].answer,
                                              fontWeight: FontWeight.normal,
                                              textSize: 13,
                                            ).marginOnly(
                                              top: screenUtils.height(
                                                      context: context) /
                                                  120,
                                              left: screenUtils.width(
                                                      context: context) /
                                                  20,
                                              right: screenUtils.width(
                                                      context: context) /
                                                  20,
                                              bottom: screenUtils.height(
                                                      context: context) /
                                                  50,
                                            )),
                                          ],
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) {
                                      return SizedBox(
                                          height: screenUtils.height(
                                                  context: context) /
                                              50);
                                    },
                                  ),
                                ],
                              ),
                              SizedBox(height: 25),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                bottomNavigationBar: (serviceDescriptionScreenController
                            .screenName.value ==
                        "Services List Screen" || serviceDescriptionScreenController
                    .screenName.value == "Recommendations")
                    ? Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Container(
                          padding: EdgeInsets.only(
                            left: screenUtils.width(context: context) / 20,
                            right: screenUtils.width(context: context) / 20,
                            top: screenUtils.width(context: context) / 90,
                            bottom: screenUtils.width(context: context) / 30,
                          ),
                          width: screenUtils.width(context: context),
                          height: screenUtils.height(context: context) / 13,
                          // color: Colors.green,
                          child: appElevatedButtonWidget(
                            borderRadius: 5,
                            onPressed: () {
                              controller.selectTreatment();
                            },
                            context: context,
                            children: [
                              appTextWidget(
                                context: context,
                                text: AppStrings.bookNow,
                              ),
                            ],
                            textColor: AppColor.primaryTextColor,
                          ),
                        ),
                      )
                    : SizedBox.shrink()),
            if (serviceDescriptionScreenController.isLoading.value)
              appLoaderWidget()
          ],
        );
      },
    );
  }
}
