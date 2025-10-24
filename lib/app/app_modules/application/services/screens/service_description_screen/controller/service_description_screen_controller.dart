import 'dart:convert';
import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/home_screen_model/home_screen_model.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/service_description_model/service_description_model.dart';

import '../../../../../../app_repositories/network/models/success_models/customer_nonbookable_survey_model/customer_nonbookable_survey_model.dart';

class ServiceDescriptionScreenController extends GetxController {
  var currentBeforeAfterImage = 0.obs;
  var currentRelatedVideos = 0.obs;
  var treatmentId = 0.obs;
  var employeeId = 0.obs;
  var treatmentName = "".obs;
  var treatmentImage = "".obs;
  var treatmentDuration = 0.obs;
  var availableInAdvance = 0.obs;
  var availableInAdvanceType = "".obs;
  var treatmentPrice = "".obs;
  var screenName = "".obs;
  var isLoading = false.obs;

  final serviceModel = Rx<ServiceDescriptionModel?>(null);
  List<YoutubePlayerController> youtubeControllers = [];
  var homeScreenData = CustomerTreatmentsModel().obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      treatmentId.value = Get.arguments[0];
      treatmentName.value = Get.arguments[1];
      treatmentImage.value = Get.arguments[2];
      treatmentDuration.value = Get.arguments[3];
      screenName.value = Get.arguments[4];
      treatmentPrice.value = Get.arguments[5];
      availableInAdvance.value = Get.arguments[6];
      availableInAdvanceType.value = Get.arguments[7];
      debugPrint("treatmentId: ${treatmentId.value}");
      debugPrint("treatmentName: ${treatmentName.value}");
      debugPrint("treatmentImage: ${treatmentImage.value}");
      debugPrint("treatmentDuration: ${treatmentDuration.value}");
    } else {
      debugPrint("Invalid or missing arguments");
    }
    await fetchServiceDesc(treatmentId.value);
    youtubePlayerControllerMethod();
  }

  Future<void> fetchServiceDesc(int treatmentId) async {
    try {
      appLoadingController.showLoading();
      update();
      final endpoint =
          "${ApiConstants.baseUrlCustom}${ApiConstants.customerGetServiceDescriptionEndpoint}/$treatmentId";
      debugPrint("API Endpoint: $endpoint");
      print(endpoint);
      var response = await apiService.performCustomGetRequest(
          context: Get.context!,
          endpoint: endpoint,
          successFromJson: (json) {
            debugPrint("API Raw Response: ${json.toString()}");
            return ServiceDescriptionModel.fromJson(json);
          });
      serviceModel.value = response;
    } catch (error) {
      debugPrint("API Exception==>: ${error.toString()}");
      appLoadingController.hideLoading();
      if (error.toString().contains("502") ||
          error.toString().contains("400")) {
        debugPrint("502 or 400 error");
        ScaffoldMessenger.of(Get.context!).showSnackBar(
          const SnackBar(
            content: Text("This service has no description."),
            duration: Duration(seconds: 3),
          ),
        );

        // ⬅️ Navigate back
        Future.delayed(const Duration(seconds: 1), () {
          if (Navigator.canPop(Get.context!)) {
            Navigator.pop(Get.context!);
          }
        });
      }
    } finally {
      appLoadingController.hideLoading();
      update();
    }
  }

  @override
  void onClose() {
    super.onClose();
    for (var controller in youtubeControllers) {
      controller.dispose();
    }
  }

  void selectTreatment() async {
    debugPrint("treatment ID  s: ${treatmentId.value}");
    debugPrint("treatment name     s: ${treatmentName.value}");
    debugPrint("treatment image     s: ${treatmentImage.value}");
    debugPrint("treatment duration     s: ${treatmentDuration.value}");
    debugPrint("treatment price     s: ${treatmentPrice.value}");
    await fetchSurvey(
      selectedTreatmentName: treatmentName.value,
      treatmentId: treatmentId.value,
      treatmentImage: treatmentImage.value,
      treatmentDuration: treatmentDuration.value,
      treatmentPrice: treatmentPrice.value,
    );
    //  Get.toNamed(
    //    AppRoutes.staffSelectionScreenTwo,
    //    arguments: [
    //      treatmentId.value,
    //      treatmentName.value,
    //      treatmentImage.value,
    //      treatmentDuration.value,
    //    ],
    //  );
  }

  Future<void> fetchSurvey({
    required String selectedTreatmentName,
    required int treatmentId,
    required String treatmentImage,
    required int treatmentDuration,
    required String treatmentPrice,
  }) async {
    try {
      isLoading.value = true;
      update();
      print("Fetch Survey Selected Treatment ID: $treatmentId");
      var response = await apiService.performCustomGetRequest(
        context: Get.context!,
        endpoint:
            "${ApiConstants.baseUrlCustom}${ApiConstants.customerGetNonBookableTreatmentEndpoint}/$treatmentId",
        successFromJson: (json) => QuestionnaireItem.fromJson,
      );

      // You can do something with the `response` if needed here

      showNonBookableDialog(
        context: Get.context!,
        selectedTreatmentName: selectedTreatmentName,
        treatmentDuration: treatmentDuration,
        treatmentId: treatmentId,
        treatmentImage: treatmentImage,
        treatmentPrice: treatmentPrice,
      );
    } catch (error) {
      debugPrint("API Exception -->: ${error.toString()}");
      if (error.toString().contains("500")) {
        debugPrint("500 error");
        debugPrint(treatmentId.toString());
        debugPrint(selectedTreatmentName);
        debugPrint(treatmentImage);
        debugPrint(treatmentDuration.toString());
        debugPrint(treatmentPrice);
        await fetchAddons(
          treatmentId: treatmentId,
          selectedTreatmentName: selectedTreatmentName,
          treatmentImage: treatmentImage,
          treatmentDuration: treatmentDuration,
          treatmentPrice: treatmentPrice,
        );
        // Future.delayed(Duration(milliseconds: 20), () {
        //   Get.toNamed(
        //     AppRoutes.staffSelectionScreenTwo,
        //     arguments: [
        //       treatmentId,
        //       selectedTreatmentName,
        //       treatmentImage,
        //       treatmentDuration,
        //       treatmentPrice,
        //     ],
        //   );
        // });
      }
    } finally {
      isLoading.value = false;
      update();
    }
  }

  Future<void> fetchAddons({
    required int treatmentId,
    required String selectedTreatmentName,
    required String treatmentImage,
    required int treatmentDuration,
    required String treatmentPrice,
  }) async {
    try {
      isLoading.value = true;
      update();
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getGuestLoginAccessToken();
      var response = await apiService.performCustomGetRequest(
        context: Get.context!,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        endpoint:
            "${ApiConstants.baseUrl}${ApiConstants.addOns}/$treatmentId/addons?access_token=$accessToken",
        successFromJson: (json) {
          final model = CustomerTreatmentsModel.fromJson(json);
          homeScreenData.value = model;
          if (model.treatments == null || model.treatments!.isEmpty) {
            Future.delayed(Duration(milliseconds: 20), () {
              Get.toNamed(
                AppRoutes.staffSelectionScreenTwo,
                arguments: {
                  'mainTreatmentId': treatmentId,
                  'mainTreatmentName': selectedTreatmentName,
                  'mainTreatmentImageUrl': treatmentImage,
                  'mainTreatmentDuration': treatmentDuration,
                  'mainTreatmentPrice': treatmentPrice,
                  'availableInAdvance': availableInAdvance.value,
                  'availableInAdvanceType': availableInAdvanceType.value
                },
              );

              // Get.toNamed(
              //   AppRoutes.staffSelectionScreenTwo,
              //   arguments: [
              //     treatmentId,
              //     selectedTreatmentName,
              //     treatmentImage,
              //     treatmentDuration,
              //     treatmentPrice,
              //   ],
              // );
            });
          } else {
            Future.delayed(Duration(milliseconds: 20), () {
              Get.toNamed(
                AppRoutes.addonsScreen,
                arguments: [
                  treatmentId,
                  selectedTreatmentName,
                  treatmentImage,
                  treatmentDuration,
                  treatmentPrice,
                  availableInAdvance.value,
                  availableInAdvanceType.value
                ],
              );
            });
          }
          return model;
        },
      );
    } catch (error) {
      debugPrint("API Exception: ${error.toString()}");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  void showNonBookableDialog({
    required BuildContext context,
    required String selectedTreatmentName,
    required int treatmentId,
    required String treatmentImage,
    required int treatmentDuration,
    required String treatmentPrice,
  }) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(
              horizontal: screenUtils.width(context: context) / 16),
          elevation: 5,
          backgroundColor: AppColor.appBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            width: 500, // square shape
            height: isIOS ? 270 : 270,
            decoration: BoxDecoration(
              color: AppColor.appBackgroundColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: screenUtils.height(context: context) / 30,
                ),
                Row(
                  children: [
                    Spacer(),
                    Image.asset(
                      AppImages.nonBookableDialogImage,
                      scale: 4,
                    ),
                    Spacer(),
                  ],
                ),
                SizedBox(height: screenUtils.height(context: context) / 40),
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: screenUtils.width(context: context) / 8),
                  width: screenUtils.width(context: context),
                  // color: Colors.green,
                  child: appTextWidget(
                    context: context,
                    text: AppStrings.nonBookableDialogTitleText,
                    fontFamily: AppFonts.primaryFont,
                    fontWeight: FontWeight.bold,
                    textSize: 16.0,
                  ),
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    appOutlinedButtonWidget3(
                      foregroundColor:
                          AppColor.primaryColor.withValues(alpha: 0.1),
                      borderRadius: 5,
                      textSize: 13,
                      horizontalPadding:
                          screenUtils.width(context: context) / 20,
                      context: context,
                      buttonName:
                          AppStrings.nonBookableDialogOutlinedButtonText,
                      onPressed: () {
                        Get.back();
                      },
                    ),
                    SizedBox(width: screenUtils.width(context: context) / 20),
                    appElevatedButtonWidget2(
                      borderRadius: 5,
                      textSize: 13,
                      horizontalPadding:
                          screenUtils.width(context: context) / 20,
                      context: context,
                      buttonName:
                          AppStrings.nonBookableDialogElevatedButtonText,
                      onPressed: () {
                        Get.back();
                        Get.toNamed(
                          AppRoutes.nonBookableScreen,
                          arguments: [
                            selectedTreatmentName,
                            treatmentId,
                            treatmentImage,
                            treatmentDuration,
                            treatmentPrice,
                          ],
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(
                  height: screenUtils.height(context: context) / 30,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void youtubePlayerControllerMethod() {
    for (var url in serviceModel.value?.relatedVideos ?? []) {
      // for (var url in serviceModel.value!.relatedVideos) {
      final videoId = YoutubePlayer.convertUrlToId(url);

      final controller = YoutubePlayerController(
        initialVideoId: videoId ?? "",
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
                color: AppColor.appSecondaryBackgroundColor,
                width: screenUtils.width(context: context),
                child: Column(
                  children: [
                    Expanded(
                      child: YoutubePlayerBuilder(
                        player: YoutubePlayer(
                          controller: youtubeControllers[index],
                          showVideoProgressIndicator: true,
                          bottomActions: [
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

  var expandedIndices = <int>{}.obs; // Track expanded items

  void toggleExpansion(int index, bool isExpanded) {
    if (isExpanded) {
      expandedIndices.add(index);
      update();
    } else {
      expandedIndices.remove(index);
      update();
    }
  }

  void backIconTapAction() {
    Get.back();
  }

// Future<dynamic> youtubeVideoPlayerBottomSheet({
//   required BuildContext context,
//   required int index,
// }) {
//   return showModalBottomSheet(
//     isDismissible: false,
//     barrierColor: AppColor.appSecondaryBackgroundColor,
//     isScrollControlled: true,
//     context: context,
//     builder: (context) {
//       return Container(
//         height: screenUtils.height(context: context),
//         color: AppColor.appSecondaryBackgroundColor,
//         width: screenUtils.width(context: context),
//         child: Column(
//           children: [
//             SizedBox(
//                 height: orientation.isPortrait(context)
//                     ? screenUtils.height(context: context) / 20
//                     : null),
//             orientation.isPortrait(context)
//                 ? GestureDetector(
//                     onTap: () {
//                       youtubeControllers[index].pause();
//                       Get.back();
//                     },
//                     child: Container(
//                       margin: EdgeInsets.only(
//                         left: screenUtils.width(context: context) / 1.19,
//                         right: screenUtils.width(context: context) / 30,
//                       ),
//                       padding: EdgeInsets.only(
//                           right: screenUtils.width(context: context) / 30),
//                       alignment: Alignment.centerRight,
//                       height: screenUtils.height(context: context) / 20,
//                       width: screenUtils.width(context: context),
//                       // color:
//                       // Colors.yellow,
//                       child: Image.asset(
//                         AppIcons.cancelIcon,
//                         scale: 3.5,
//                       ),
//                     ),
//                   )
//                 : SizedBox.shrink(),
//             SizedBox(
//                 height: orientation.isPortrait(context)
//                     ? screenUtils.height(context: context) / 3.8
//                     : null),
//             YoutubePlayerBuilder(
//               player: YoutubePlayer(
//                 controller: youtubeControllers[index],
//                 showVideoProgressIndicator: true,
//               ),
//               builder: (context, player) {
//                 return player;
//               },
//             ),
//           ],
//         ),
//       );
//     },
//   );
// }
}

// https://youtu.be/3wDiqlTNlfQ?si=m2Btm7tgdRV6CRrI
