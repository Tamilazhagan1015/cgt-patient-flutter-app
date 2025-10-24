import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  const HomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var customerName = appPreferences.getCustomerFirstName();
    debugPrint("customerName: $customerName");
    return GetBuilder<HomeScreenController>(
      init: HomeScreenController(),
      builder: (homeScreenController) {
        final vlogLinks = homeScreenController.homeScreenData.value.vlogLinks
                ?.where((link) => link != null && link.trim().isNotEmpty)
                .toList() ??
            [];

        final allImages =
            homeScreenController.homeScreenData.value.membershipOffers
                    ?.expand((offer) => [
                          offer.displayImage,
                          offer.offerImage1,
                          offer.offerImage2,
                        ].where((url) => url?.isNotEmpty ?? false))
                    .toList() ??
                [];
        return Stack(
          children: [
            Scaffold(
              backgroundColor: AppColor.appBackgroundColor,
              body: Stack(
                children: [
                  Image.asset(
                    AppImages.homeScreenLinearBackground,
                  ),
                  Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          physics: BouncingScrollPhysics(),
                          child: Column(
                            children: [
                              Container(
                                // padding: EdgeInsets.symmetric(
                                //     horizontal: screenUtils.width(context: context) / 20),
                                alignment: Alignment.centerLeft,
                                height:
                                    screenUtils.height(context: context) / 7,
                                width: screenUtils.width(context: context),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        // Get.find<BotNavBarController>()
                                        //     .scaffoldKey
                                        //     .currentState
                                        //     ?.openDrawer();
                                        try {
                                          if (Get.isRegistered<
                                              BotNavBarController>()) {
                                            final controller =
                                                Get.find<BotNavBarController>();
                                            print(
                                                "Controller found, isProfileLoaded: ${controller.isProfileLoaded.value}");
                                            if (controller
                                                .isProfileLoaded.value) {
                                              controller
                                                  .scaffoldKey.currentState
                                                  ?.openDrawer();
                                            } else {
                                              print(
                                                  "Profile not loaded, waiting...");
                                              Future.delayed(
                                                  Duration(milliseconds: 500),
                                                  () {
                                                controller
                                                    .scaffoldKey.currentState
                                                    ?.openDrawer();
                                              });
                                            }
                                          } else {
                                            print(
                                                "Controller not found, creating new one");
                                            final controller =
                                                Get.put(BotNavBarController());

                                            Future.delayed(
                                                Duration(milliseconds: 300),
                                                () {
                                              print(
                                                  "Attempting to open drawer after controller creation");
                                              controller
                                                  .scaffoldKey.currentState
                                                  ?.openDrawer();
                                            });
                                          }
                                        } catch (e) {
                                          print("Error: $e");
                                        }
                                        child:
                                        Image.asset(
                                          width: 40,
                                          height: 40,
                                          AppIcons.circleDrawerIcon,
                                        ).marginOnly(
                                          top: screenUtils.height(
                                                  context: context) /
                                              30,
                                        );
                                        // Scaffold.of(context).openDrawer();

                                        // Future.delayed(Duration(seconds: 5),() {
                                        //   Get.put(BotNavBarController())
                                        //       .scaffoldKey
                                        //       .currentState
                                        //       ?.openDrawer();
                                        // },);
                                      },
                                      child: Image.asset(
                                        AppIcons.circleDrawerIcon,
                                        width: 40,
                                        height: 40,
                                      ).marginOnly(
                                          top: screenUtils.height(
                                                  context: context) /
                                              30),
                                    ),
                                    // SizedBox(
                                    //     width: screenUtils.width(context: context) / 30),
                                    Spacer(),
                                    Container(
                                            width: 165,
                                            height: 35,
                                            alignment: Alignment.center,
                                            child: Image.asset(
                                              width: 165,
                                              height: 35,
                                              AppLogo.appLogo,
                                            ))
                                        .marginOnly(
                                            top: screenUtils.height(
                                                    context: context) /
                                                30),
                                    Spacer(),
                                    SizedBox(width: 40)
                                  ],
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.only(
                                  // top:
                                  //     screenUtils.height(context: context) / 180,
                                  bottom:
                                      screenUtils.height(context: context) / 50,
                                ),
                                width: screenUtils.width(context: context),
                                decoration: BoxDecoration(
                                  color: AppColor.appBackgroundColor,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      offset: Offset(0, 3),
                                      blurRadius: 5,
                                      color: AppColor
                                          .appSecondaryBackgroundColor
                                          .withValues(alpha: 0.22),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    CarouselSlider.builder(
                                      itemCount: homeScreenController
                                              .homeScreenData
                                              .value
                                              .promotions
                                              ?.length ??
                                          0,
                                      itemBuilder: (context, index, realIndex) {
                                        // final promotion = homeScreenController
                                        //     .homeScreenData
                                        //     .value
                                        //     .promotions?[index];

                                        final promotions = homeScreenController
                                            .homeScreenData.value.promotions;
                                        if (promotions == null ||
                                            index >= promotions.length) {
                                          return SizedBox
                                              .shrink(); // Return empty widget if data is invalid
                                        }

                                        final promotion = promotions[index];
                                        if (promotion == null) {
                                          return SizedBox
                                              .shrink(); // Return empty widget if promotion is null
                                        }
                                        return Column(
                                          children: [
                                            SizedBox(
                                                height: screenUtils.height(
                                                        context: context) /
                                                    80),
                                            Container(
                                                height: 220,
                                                width: screenUtils.width(
                                                    context: context),
                                                margin: EdgeInsets.symmetric(
                                                    horizontal:
                                                        screenUtils.width(
                                                                context:
                                                                    context) /
                                                            40),
                                                clipBehavior: Clip.antiAlias,
                                                decoration: BoxDecoration(
                                                  // color: Colors.pinkAccent,
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                ),
                                                child: appNetworkImageWidget(
                                                    fit: BoxFit.cover,
                                                    imageWidth: double.infinity,
                                                    imageUrl: promotion
                                                            ?.BannerImage ??
                                                        "",
                                                    context: context)
                                                // Image.network(
                                                //   promotion.image ?? "",
                                                //   fit: BoxFit.cover,
                                                // ),
                                                ),
                                            SizedBox(height: 10),
                                            // height: screenUtils.height(
                                            //         context: context) /
                                            //     60),
                                            Container(
                                              height: 150,
                                              padding: EdgeInsets.only(
                                                left: screenUtils.width(
                                                        context: context) /
                                                    20,
                                                right: screenUtils.width(
                                                        context: context) /
                                                    30,
                                              ),
                                              alignment: Alignment.centerLeft,
                                              width: screenUtils.width(
                                                  context: context),
                                              // color: Colors.green,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  appTextWidget(
                                                    context: context,
                                                    text:
                                                        promotion?.title ?? "",
                                                    fontWeight: FontWeight.bold,
                                                    textSize: 19,
                                                  ),
                                                  SizedBox(
                                                    height: screenUtils.height(
                                                            context: context) /
                                                        45,
                                                  ),
                                                  appTextWidget(
                                                    wordSpacing: 3,
                                                    textAlign: TextAlign.start,
                                                    context: context,
                                                    text: promotion?.text ?? "",
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    textColor: AppColor
                                                        .appSecondaryBackgroundColor
                                                        .withValues(alpha: 0.3),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              height: 4,
                                              // height: screenUtils.height(
                                              //         context: context) /
                                              //     30,
                                            ),
                                            homeScreenController
                                                    .isFetchCustomerTreatmentsLoading
                                                    .value
                                                ? Transform.scale(
                                                    scale: 0.5,
                                                    child:
                                                        CircularProgressIndicator(
                                                      color: AppColor
                                                          .appSecondaryBackgroundColor,
                                                    ),
                                                  )
                                                : appElevatedButtonWidget2(
                                                    borderRadius: 8,
                                                    horizontalPadding:
                                                        screenUtils.width(
                                                                context:
                                                                    context) /
                                                            20,
                                                    context: context,
                                                    buttonName: promotion
                                                                .service ==
                                                            "CustomPromotion"
                                                        ? "Visit Site"
                                                        : (promotion.service ==
                                                                    "MonthlyPromotion" ||
                                                                promotion
                                                                        .service ==
                                                                    "GeneralPromotion")
                                                            ? AppStrings
                                                                .bookService
                                                            : "Learn more",
                                                    onPressed: () async {
                                                      if (promotion.service ==
                                                              "MonthlyPromotion" ||
                                                          promotion.service ==
                                                              "GeneralPromotion") {
                                                        Get.toNamed(AppRoutes
                                                            .botNavBar);
                                                        Future.delayed(
                                                            Duration(
                                                                milliseconds:
                                                                    100), () {
                                                          final controller =
                                                              Get.find<
                                                                  BotNavBarController>();
                                                          controller
                                                              .tabController
                                                              ?.animateTo(1);
                                                          controller
                                                              .botNavBarsIconsTapAction(
                                                                  index: 1);
                                                        });
                                                      } else if (promotion
                                                              .service ==
                                                          "CustomPromotion") {
                                                        Get.toNamed(
                                                          AppRoutes
                                                              .customPromotionsScreen,
                                                          arguments: [
                                                            promotion.URL ?? '',
                                                          ],
                                                        );
                                                        // Get.to(() =>
                                                        //     CustomPromotionViewScreen(
                                                        //       url: promotion
                                                        //               ?.URL ??
                                                        //           '',
                                                        //     ));
                                                      } else {
                                                        debugPrint(
                                                            "promotion.ID: ${promotion.ID}");
                                                        debugPrint(
                                                            "promotion.service: ${promotion.service}");
                                                        debugPrint(
                                                            "promotion.ImageURL,: ${promotion.ImageURL}");
                                                        debugPrint(
                                                            "promotion.TotalDuration: ${promotion.TotalDuration}");

                                                        // final treatment =
                                                        //     await controller
                                                        //         .fetchCustomerTreatments(
                                                        //             promotion
                                                        //                     ?.service ??
                                                        //                 "");
                                                        // final serviceId =
                                                        //     treatment?.iD;
                                                        // final imageUrl =
                                                        //     treatment
                                                        //             ?.imageURL ??
                                                        //         "";
                                                        // final duration =
                                                        //     treatment
                                                        //         ?.totalDuration;
                                                        // debugPrint(
                                                        //     "Service ID: $serviceId");
                                                        // debugPrint(
                                                        //     "Image URL: $imageUrl");
                                                        // debugPrint(
                                                        //     "Duration: $duration");
                                                        // await Future.delayed(
                                                        //     Duration(
                                                        //         seconds: 1));
                                                        Get.toNamed(
                                                            AppRoutes
                                                                .serviceDescriptionScreen,
                                                            arguments: [
                                                              promotion.ID,
                                                              promotion
                                                                      .service ??
                                                                  "",
                                                              promotion
                                                                  .ImageURL,
                                                              promotion
                                                                  .TotalDuration,
                                                              "Services List Screen",
                                                              promotion.Price
                                                                  .toString(),
                                                              3,
                                                              ""
                                                            ]);
                                                      }
                                                    },
                                                    textSize: 13,
                                                  ),
                                          ],
                                        );
                                      },
                                      options: CarouselOptions(
                                        autoPlay: true,
                                        autoPlayInterval: Duration(seconds: 7),
                                        enableInfiniteScroll: true,
                                        viewportFraction: 1,
                                        scrollPhysics: BouncingScrollPhysics(),
                                        // height: screenUtils.height(
                                        //         context: context) /
                                        //     1.9,
                                        height: 460,
                                        onPageChanged: (index, reason) {
                                          homeScreenController
                                              .firstCarouselImage.value = index;
                                        },
                                      ),
                                    ),
                                    (homeScreenController.homeScreenData.value
                                                    .promotions?.length ??
                                                0) >
                                            1
                                        ? Obx(
                                            () => AnimatedSmoothIndicator(
                                              activeIndex: homeScreenController
                                                  .firstCarouselImage.value,
                                              count: homeScreenController
                                                      .homeScreenData
                                                      .value
                                                      .promotions
                                                      ?.length ??
                                                  0,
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
                                          )
                                        : SizedBox.shrink(),
                                  ],
                                ),
                              ),
                              SizedBox(
                                  height: screenUtils.height(context: context) /
                                      25),

                              Container(
                                padding: EdgeInsets.only(
                                  bottom:
                                      screenUtils.height(context: context) / 50,
                                ),
                                clipBehavior: Clip.antiAlias,
                                width: screenUtils.width(context: context),
                                decoration: BoxDecoration(
                                  color: AppColor.appBackgroundColor,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      offset: Offset(0, 3),
                                      blurRadius: 5,
                                      color: AppColor
                                          .appSecondaryBackgroundColor
                                          .withValues(alpha: 0.22),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    CarouselSlider.builder(
                                      itemCount: allImages.length,
                                      itemBuilder: (context, index, realIndex) {
                                        final imageUrl = allImages[index];
                                        return Container(
                                          margin: EdgeInsets.symmetric(
                                            horizontal: screenUtils.width(
                                                    context: context) /
                                                30,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                          ),
                                          clipBehavior: Clip.antiAlias,
                                          child: appNetworkImageWidget(
                                            fit: BoxFit.cover,
                                            imageUrl: imageUrl!,
                                            context: context,
                                          ),
                                        );
                                      },
                                      options: CarouselOptions(
                                        enableInfiniteScroll:
                                            allImages.length > 1,
                                        viewportFraction: 1,
                                        scrollPhysics: BouncingScrollPhysics(),
                                        height: screenUtils.height(
                                                context: context) /
                                            2,
                                        onPageChanged: (index, reason) {
                                          homeScreenController
                                              .secondCarouselImage
                                              .value = index;
                                        },
                                      ),
                                    ),
                                    SizedBox(
                                        height: screenUtils.height(
                                                context: context) /
                                            50),
                                    (allImages.length > 1)
                                        ? Obx(() => AnimatedSmoothIndicator(
                                              activeIndex: homeScreenController
                                                  .secondCarouselImage.value,
                                              count: allImages.length,
                                              effect: ExpandingDotsEffect(
                                                dotHeight: 8,
                                                dotWidth: 8,
                                                activeDotColor:
                                                    AppColor.primaryColor,
                                                dotColor: AppColor
                                                    .appSecondaryBackgroundColor
                                                    .withValues(alpha: 0.3),
                                              ),
                                            ))
                                        : SizedBox.shrink(),
                                  ],
                                ),
                              ),
                              SizedBox(
                                  height: screenUtils.height(context: context) /
                                      25),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    vertical:
                                        screenUtils.height(context: context) /
                                            60),
                                width: screenUtils.width(context: context),
                                decoration: BoxDecoration(
                                  color: AppColor.appBackgroundColor,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      offset: Offset(0, 3),
                                      blurRadius: 5,
                                      color: AppColor
                                          .appSecondaryBackgroundColor
                                          .withValues(alpha: 0.22),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    CarouselSlider.builder(
                                      itemCount: vlogLinks.length,
                                      // itemCount: homeScreenController
                                      //     .homeScreenData
                                      //     .value
                                      //     .vlogLinks
                                      //     ?.length,
                                      itemBuilder: (context, index, realIndex) {
                                        // final videoUrl = homeScreenController
                                        //     .homeScreenData
                                        //     .value
                                        //     .vlogLinks?[index];
                                        final videoUrl = vlogLinks[index];

                                        final videoId =
                                            YoutubePlayer.convertUrlToId(
                                                videoUrl);
                                        return Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                          ),
                                          margin: EdgeInsets.symmetric(
                                            horizontal: screenUtils.width(
                                                    context: context) /
                                                30,
                                          ),
                                          clipBehavior: Clip.antiAlias,
                                          child: GestureDetector(
                                            onTap: () {
                                              homeScreenController
                                                  .youtubeVideoCardTapAction(
                                                context: context,
                                                index: index,
                                                videoId: videoId,
                                              );
                                            },
                                            child: Stack(
                                              children: [
                                                Positioned.fill(
                                                  child: appNetworkImageWidget(
                                                    fit: BoxFit.cover,
                                                    imageUrl: videoId != null
                                                        ? YoutubePlayer
                                                            .getThumbnail(
                                                            videoId: videoId,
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
                                                      .withValues(alpha: 0.3),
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
                                        autoPlay: true,
                                        autoPlayInterval: Duration(seconds: 5),
                                        enableInfiniteScroll: true,
                                        viewportFraction: 1,
                                        scrollPhysics: BouncingScrollPhysics(),
                                        onPageChanged: (index, reason) {
                                          homeScreenController
                                              .currentYoutubeVideos
                                              .value = index;
                                        },
                                      ),
                                    ),
                                    SizedBox(
                                        height: screenUtils.height(
                                                context: context) /
                                            50),
                                    (homeScreenController.homeScreenData.value
                                                    .vlogLinks?.length ??
                                                0) >
                                            1
                                        ? Obx(
                                            () => AnimatedSmoothIndicator(
                                              activeIndex: homeScreenController
                                                  .currentYoutubeVideos.value,
                                              count: vlogLinks.length,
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
                                          )
                                        : SizedBox.shrink(),
                                  ],
                                ),
                              ),
                              SizedBox(
                                  height: screenUtils.height(context: context) /
                                      25),
                              Obx(() {
                                if (homeScreenController.homeScreenData.value
                                            .skinCareBundles ==
                                        null ||
                                    homeScreenController.homeScreenData.value
                                            .skinCareBundles ==
                                        "") {
                                  return SizedBox
                                      .shrink(); // Return empty if no data
                                }
                                return Container(
                                  padding: EdgeInsets.only(
                                    bottom:
                                        screenUtils.height(context: context) /
                                            35,
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  width: screenUtils.width(context: context),
                                  decoration: BoxDecoration(
                                    color: AppColor.appBackgroundColor,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        offset: Offset(0, 3),
                                        blurRadius: 5,
                                        color: AppColor
                                            .appSecondaryBackgroundColor
                                            .withValues(alpha: 0.22),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      CarouselSlider.builder(
                                        itemCount: homeScreenController
                                            .homeScreenData
                                            .value
                                            .skinCareBundles
                                            ?.length,
                                        itemBuilder:
                                            (context, index, realIndex) {
                                          final bundle = homeScreenController
                                              .homeScreenData
                                              .value
                                              .skinCareBundles?[index];
                                          print("Bundle: ${bundle?.text}");
                                          return Column(
                                            children: [
                                              Container(
                                                child: appNetworkImageWidget(
                                                  fit: BoxFit.cover,
                                                  imageUrl: bundle?.image ?? "",
                                                  context: context,
                                                  imageHeight: 250,
                                                  // screenUtils.height(
                                                  //         context:
                                                  //             context) /
                                                  //     4.2,
                                                  imageWidth: screenUtils.width(
                                                      context: context),
                                                  errorWidgetContainerHeight:
                                                      240,
                                                  errorWidgetContainerWidth:
                                                      screenUtils.width(
                                                          context: context),
                                                ),
                                              ),
                                              SizedBox(
                                                  height: screenUtils.height(
                                                          context: context) /
                                                      40),
                                              Container(
                                                padding: EdgeInsets.only(
                                                  left: screenUtils.width(
                                                          context: context) /
                                                      20,
                                                  right: screenUtils.width(
                                                          context: context) /
                                                      20,
                                                ),
                                                alignment: Alignment.centerLeft,
                                                width: screenUtils.width(
                                                    context: context),
                                                // color: Colors.green,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    appTextWidget(
                                                      context: context,
                                                      text: bundle?.title ?? "",
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      textSize: 19,
                                                    ),
                                                    SizedBox(
                                                      height:
                                                          screenUtils.height(
                                                                  context:
                                                                      context) /
                                                              75,
                                                    ),
                                                    appTextWidget(
                                                      wordSpacing: 3,
                                                      textAlign:
                                                          TextAlign.start,
                                                      context: context,
                                                      text: bundle?.text ?? "",
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      textSize: 14,
                                                      textColor: AppColor
                                                          .appSecondaryBackgroundColor
                                                          .withValues(
                                                              alpha: 0.5),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                height: screenUtils.height(
                                                        context: context) /
                                                    50,
                                              ),
                                              // Divider(
                                              //   endIndent: screenUtils.width(
                                              //           context: context) /
                                              //       20,
                                              //   indent: screenUtils.width(
                                              //           context: context) /
                                              //       20,
                                              //   thickness: 0.5,
                                              //   color: AppColor
                                              //       .appSecondaryBackgroundColor
                                              //       .withValues(alpha: 0.2),
                                              // ),
                                              SizedBox(
                                                height: screenUtils.height(
                                                        context: context) /
                                                    50,
                                              ),
                                              appElevatedButtonWidget2(
                                                    borderRadius: 8,
                                                    horizontalPadding:
                                                        screenUtils.width(
                                                                context:
                                                                    context) /
                                                            20,
                                                    context: context,
                                                    buttonName: "Visit Site",
                                                    onPressed: () async {
                                                     Get.toNamed(
                                                          AppRoutes
                                                              .customPromotionsScreen,
                                                          arguments: [
                                                            bundle?.url ?? '',
                                                          ],
                                                        );
                                                    },
                                                    textSize: 13,
                                                  ),
                                              // appTextWidget(
                                              //   textAlign: TextAlign.start,
                                              //   context: context,
                                              //   text:
                                              //       "Visit CGT Aesthetics today to shop exclusive skincare sets.",
                                              //   fontWeight: FontWeight.normal,
                                              //   textColor: AppColor
                                              //       .appSecondaryBackgroundColor
                                              //       .withValues(alpha: 0.3),
                                              // ).marginOnly(
                                              //   left: screenUtils.width(
                                              //           context: context) /
                                              //       20,
                                              //   right: screenUtils.width(
                                              //           context: context) /
                                              //       30,
                                              // ),
                                            ],
                                          );
                                        },
                                        options: CarouselOptions(
                                          autoPlay: false,
                                          enableInfiniteScroll: false,
                                          viewportFraction: 1,
                                          scrollPhysics:
                                              BouncingScrollPhysics(),
                                          // height: screenUtils.height(
                                          //         context: context) /
                                          //     1.7,
                                          height: 540,
                                          onPageChanged: (index, reason) {
                                            homeScreenController
                                                .skinCareBundleCarouselImage
                                                .value = index;
                                          },
                                        ),
                                      ),
                                      (homeScreenController
                                                      .homeScreenData
                                                      .value
                                                      .skinCareBundles
                                                      ?.length ??
                                                  0) >
                                              1
                                          ? Obx(
                                              () => AnimatedSmoothIndicator(
                                                activeIndex: homeScreenController
                                                    .skinCareBundleCarouselImage
                                                    .value,
                                                count: homeScreenController
                                                        .homeScreenData
                                                        .value
                                                        .skinCareBundles
                                                        ?.length ??
                                                    0,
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
                                            )
                                          : SizedBox.shrink(),
                                    ],
                                  ),
                                );
                              }),
                              SizedBox(
                                  height: screenUtils.height(context: context) /
                                      25),
                              Obx(() {
                                if (homeScreenController.homeScreenData.value
                                            .providerSpotLight ==
                                        null ||
                                    homeScreenController.homeScreenData.value
                                            .providerSpotLight ==
                                        "") {
                                  return Container(); // Return empty if no data
                                }
                                return Container(
                                  padding: EdgeInsets.only(
                                    bottom:
                                        screenUtils.height(context: context) /
                                            35,
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  width: screenUtils.width(context: context),
                                  decoration: BoxDecoration(
                                    color: AppColor.appBackgroundColor,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        offset: Offset(0, 3),
                                        blurRadius: 5,
                                        color: AppColor
                                            .appSecondaryBackgroundColor
                                            .withValues(alpha: 0.22),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      CarouselSlider.builder(
                                        itemCount: homeScreenController
                                            .homeScreenData
                                            .value
                                            .providerSpotLight
                                            ?.length,
                                        itemBuilder:
                                            (context, index, realIndex) {
                                          final provider = homeScreenController
                                              .homeScreenData
                                              .value
                                              .providerSpotLight?[index];
                                          print(
                                              "prov Spotlight: ${provider?.description}");
                                          return Column(
                                            children: [
                                              Container(
                                                child: appNetworkImageWidget(
                                                  fit: BoxFit.cover,
                                                  imageUrl:
                                                      provider?.image ?? "",
                                                  context: context,
                                                  imageHeight: 240,
                                                  // screenUtils.height(
                                                  //         context:
                                                  //             context) /
                                                  //     3.7,
                                                  imageWidth: screenUtils.width(
                                                      context: context),
                                                  errorWidgetContainerHeight:
                                                      240,
                                                  errorWidgetContainerWidth:
                                                      screenUtils.width(
                                                          context: context),
                                                ),
                                              ),
                                              SizedBox(
                                                  height: screenUtils.height(
                                                          context: context) /
                                                      40),
                                              Container(
                                                padding: EdgeInsets.only(
                                                  left: screenUtils.width(
                                                          context: context) /
                                                      20,
                                                  right: screenUtils.width(
                                                          context: context) /
                                                      20,
                                                ),
                                                alignment: Alignment.centerLeft,
                                                width: screenUtils.width(
                                                    context: context),
                                                // color: Colors.green,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    appTextWidget(
                                                      context: context,
                                                      text: provider
                                                              ?.nameWithQualification ??
                                                          "",
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      textSize: 19,
                                                    ),
                                                    if ((provider?.role
                                                            ?.isNotEmpty ??
                                                        false)) ...[
                                                      SizedBox(
                                                          height: screenUtils
                                                                  .height(
                                                                      context:
                                                                          context) /
                                                              75),
                                                      appTextWidget(
                                                        textAlign:
                                                            TextAlign.start,
                                                        context: context,
                                                        text: provider?.role ??
                                                            "",
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        textSize: 14,
                                                        textColor: AppColor
                                                            .appSecondaryBackgroundColor
                                                            .withValues(
                                                                alpha: 0.3),
                                                      ),
                                                    ],
                                                    SizedBox(
                                                        height: provider?.role
                                                                    ?.isNotEmpty ??
                                                                false
                                                            ? 20
                                                            : 10),
                                                    appTextWidget(
                                                      wordSpacing: 3,
                                                      textAlign:
                                                          TextAlign.start,
                                                      context: context,
                                                      text: provider
                                                              ?.description ??
                                                          "",
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      textSize: 14,
                                                      textColor: AppColor
                                                          .appSecondaryBackgroundColor
                                                          .withValues(
                                                              alpha: 0.5),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                height: screenUtils.height(
                                                        context: context) /
                                                    30,
                                              ),
                                            ],
                                          );
                                        },
                                        options: CarouselOptions(
                                          enableInfiniteScroll: false,
                                          viewportFraction: 1,
                                          scrollPhysics:
                                              BouncingScrollPhysics(),
                                          // height: screenUtils.height(
                                          //         context: context) /
                                          //     1.4,
                                          height: 580,
                                          onPageChanged: (index, reason) {
                                            homeScreenController
                                                .lastCarouselImage
                                                .value = index;
                                          },
                                        ),
                                      ),
                                      (homeScreenController
                                                      .homeScreenData
                                                      .value
                                                      .providerSpotLight
                                                      ?.length ??
                                                  0) >
                                              1
                                          ? Obx(
                                              () => AnimatedSmoothIndicator(
                                                activeIndex:
                                                    homeScreenController
                                                        .lastCarouselImage
                                                        .value,
                                                count: homeScreenController
                                                        .homeScreenData
                                                        .value
                                                        .providerSpotLight
                                                        ?.length ??
                                                    0,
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
                                            )
                                          : SizedBox.shrink(),
                                    ],
                                  ),
                                );
                              }),
                              SizedBox(
                                  height: screenUtils.height(context: context) /
                                      25),
                            ],
                          ).paddingSymmetric(
                              horizontal:
                                  screenUtils.width(context: context) / 20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (homeScreenController.isLoading.value)
              appLoaderWidget(backgroundColor: Colors.white),
          ],
        );
      },
    );
  }
}
