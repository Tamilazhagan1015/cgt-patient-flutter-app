import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/home_screen_model/home_screen_model.dart';

class HomeScreenController extends GetxController {
  var isSelected = false.obs;
  var currentBeforeAfterImage = 0.obs;
  var isPremiumMember = false.obs;
  var name = ''.obs;
  bool status = false;
  var homeScreenData = HomescreenModel().obs;
  var isLoading = false.obs;
  var isFetchCustomerTreatmentsLoading = false.obs;
  ScrollController scrollSkincareBundlesController = ScrollController();

  var firstCarouselImage = 0.obs;
  var lastCarouselImage = 0.obs;
  var skinCareBundleCarouselImage = 0.obs;
  var secondCarouselImage = 0.obs;
  List<YoutubePlayerController> youtubeControllers = [];
  var currentYoutubeVideos = 0.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await Future.wait([
      fetchHomescreen(),
      Get.put(ServicesListScreenController()).fetchCustomerFullTreatments(),
    ]);
    youtubePlayerControllerMethod();
    status = await appPreferences.getUserMembershipStatus() ?? false;
    debugPrint("User Membership Status: $status");
    isPremiumMember.value = status;
    final fetchedName = await appPreferences.getCustomerFirstName();
    debugPrint("Fetched Name: $fetchedName");
    name.value = fetchedName ?? '';
  }

  Future<void> fetchHomescreen() async {
    try {
      isLoading.value = true;
      update();
      var response = await apiService.performCustomGetRequest(
          context: Get.context!,
          endpoint:
              "${ApiConstants.baseUrlCustom}${ApiConstants.customerGetHomescreenEndpoint}",
          successFromJson: (json) {
            debugPrint("API Raw Response: ${json.toString()}");
            if (json is List && json.isNotEmpty) {
              return HomescreenModel.fromJson(json[0]);
            } else {
              throw Exception("Unexpected API response format.");
            }
          });
      homeScreenData.value = response;
    } catch (error) {
      debugPrint("API Exception: ${error.toString()}");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  Future<Treatments?> fetchCustomerTreatments(String serviceName,
      {bool retrying = false}) async {
    try {
      print("Api calling");
      isFetchCustomerTreatmentsLoading.value = true;
      update();

      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getGuestLoginAccessToken();

      var response = await apiService.performPostRequest(
        context: Get.context!,
        endpoint: ApiConstants.customerTreatmentsEndpoint,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/json",
        payload: {
          "LocationID": locationId,
          "IsProfessional": false,
          "AddonsOnly": false,
          "ExcludeAddons": false,
          "UsePaging": false,
          "PageNumber": 0,
          "PageSize": 0,
          "access_token": accessToken,
          "CategoryID": 1,
        },
        successFromJson: (json) => CustomerTreatmentsModel.fromJson(json),
      );
      debugPrint("API response error: ${response.errorMessage ?? 'No error'}");

      if (response.errorMessage != null) {
        if (response.errorMessage == "invalid access token" && !retrying) {
          debugPrint("Invalid Access Token. Refreshing...");
          await Get.put(GuestTokenManager())
              .loginGuestUserToRefreshGuestLoginToken(context: Get.context!);
          // Retry after successful token refresh
          await fetchCustomerTreatments(serviceName, retrying: true);
        } else {
          debugPrint("API Error: ${response.errorMessage}");
        }
      }
      final model = response;
      final treatment = model.treatments?.firstWhere(
        (t) => t.name == serviceName, // No trimming or case conversion
        orElse: () => Treatments(),
      );

      // if (treatment != null) {
      //   debugPrint("Found treatment: ${treatment.name}");
      //   debugPrint("Found treatment: ${treatment.iD}");
      // } else {
      //   debugPrint("No treatment matched for: $serviceName");
      // }

      return treatment;
    } catch (error) {
      debugPrint("Customer Treatment API Exception: $error");
    } finally {
      print("Api calling stops");
      Future.delayed(
        Duration(seconds: 1),
        () {
          isFetchCustomerTreatmentsLoading.value = false;
          update();
        },
      );
    }
    return null;
  }

  void youtubePlayerControllerMethod() {
    for (var url in homeScreenData.value.vlogLinks!) {
      final videoId = YoutubePlayer.convertUrlToId(url);
      final controller = YoutubePlayerController(
        initialVideoId: videoId!,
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
      youtubeControllers.add(controller);
    }
  }

  @override
  void onClose() {
    super.onClose();
    for (var controller in youtubeControllers) {
      controller.dispose();
    }
  }

  void youtubeVideoCardTapAction({
    required BuildContext context,
    required int index,
    required String? videoId,
  }) {
    isIOS
        ? youtubeVideoPlayerBottomSheet(
            context: context,
            index: index,
          )
        : Get.toNamed(
            AppRoutes.youtubeVideoScreenOnlyForAndroid,
            arguments: [
              videoId,
            ],
          );
  }

  Future<dynamic> youtubeVideoPlayerBottomSheet({
    required BuildContext context,
    required int index,
  }) async {
    // Force landscape
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeLeft,
    ]);

    return showModalBottomSheet(
      isDismissible: false,
      barrierColor: AppColor.appSecondaryBackgroundColor,
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return PopScope(
          onPopInvokedWithResult: (didPop, result) async {
            // Pause video and restore portrait if back button is used
            youtubeControllers[index].pause();
            await SystemChrome.setPreferredOrientations([
              DeviceOrientation.portraitUp,
            ]);
          },
          child: Stack(
            children: [
              Container(
                height: screenUtils.height(context: context),
                color: AppColor.errorColor,
                width: screenUtils.width(context: context),
                child: Column(
                  children: [
                    Expanded(
                      child: YoutubePlayerBuilder(
                        player: YoutubePlayer(
                          controller: youtubeControllers[index],
                          showVideoProgressIndicator: true,
                          bottomActions: const [
                            CurrentPosition(),
                            ProgressBar(isExpanded: true),
                            RemainingDuration(),
                            FullScreenButton(),
                          ],
                        ),
                        builder: (context, player) {
                          return player;
                        },
                      ),
                    ),
                  ],
                ),
              ),
              orientation.isPortrait(context)
                  ? Positioned(
                      top: screenUtils.height(context: context) / 15,
                      right: screenUtils.width(context: context) / 30,
                      child: GestureDetector(
                        onTap: () async {
                          youtubeControllers[index].pause();
                          await SystemChrome.setPreferredOrientations([
                            DeviceOrientation.portraitUp,
                          ]);
                          Get.back();
                        },
                        child: Container(
                          margin: EdgeInsets.only(
                            left: screenUtils.width(context: context) / 1.19,
                            right: screenUtils.width(context: context) / 30,
                          ),
                          alignment: Alignment.centerRight,
                          height: screenUtils.height(context: context) / 30,
                          width: screenUtils.width(context: context),
                          child: Image.asset(AppIcons.cancelIcon, scale: 3.5),
                        ),
                      ),
                    )
                  : SizedBox.shrink(),
            ],
          ),
        );
      },
    ).whenComplete(() async {
      // Ensure portrait is restored even if user swipes down
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);
    });
  }
}
