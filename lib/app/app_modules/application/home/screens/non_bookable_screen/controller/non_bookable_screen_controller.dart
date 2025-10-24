import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

import '../../../../../../app_repositories/network/models/success_models/customer_nonbookable_survey_model/customer_nonbookable_survey_model.dart';

class NonBookableScreenController extends GetxController {
  var selectedTreatmentName = "".obs;

  var questionnaireItems = <QuestionnaireItem>[].obs;
  var isYesOptionSelected = <bool>[].obs;
  var isNoOptionSelected = <bool>[].obs;
  var isErrorVisible = <bool>[].obs;
  var selectedAnswers = <String>[].obs;

  var scrollController = ScrollController();

  var isLoading = false.obs;
  var treatmentId = 0.obs;
  var treatmentImage = "".obs;
  var treatmentDuration = 0.obs;
  var treatmentPrice = "".obs;
  var availableInAdvance = 0.obs;
  var availableInAdvanceType = "".obs;

  var homeScreenData = CustomerTreatmentsModel().obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      selectedTreatmentName.value = Get.arguments[0];
      treatmentId.value = Get.arguments[1];
      treatmentImage.value = Get.arguments[2];
      treatmentDuration.value = Get.arguments[3];
      // treatmentPrice.value = Get.arguments[4];
      treatmentPrice.value = Get.arguments[4].toString().replaceAll('\$', '').replaceAll('.0', '');
      availableInAdvance.value = Get.arguments[5];
      availableInAdvanceType.value = Get.arguments[6];
      debugPrint(treatmentPrice.value);
    } else {
      debugPrint("Invalid or missing arguments");
    }
    await fetchSurvey();
    isYesOptionSelected.value =
        List.generate(questionnaireItems.length, (_) => false);
    isNoOptionSelected.value =
        List.generate(questionnaireItems.length, (_) => false);
    isErrorVisible.value =
        List.generate(questionnaireItems.length, (_) => false);
  }

  Future<void> fetchSurvey() async {
    try {
      isLoading.value = true;
      update();
      print("Selected Treatment ID: ${treatmentId.value}");
      var response = await apiService.performCustomGetRequest(
          context: Get.context!,
          endpoint:
              "${ApiConstants.baseUrlCustom}${ApiConstants.customerGetNonBookableTreatmentEndpoint}/${treatmentId.value}",
          // "${ApiConstants.customerGetNonBookableTreatmentEndpoint}/${treatmentId.value}",
          successFromJson: (json) {
            debugPrint("API Raw Response: ${json.toString()}");
            var questions = (json['questionnaire'] as List)
                .map((q) => QuestionnaireItem.fromJson(q))
                .toList();
            questionnaireItems.value = questions;

            isYesOptionSelected.value =
                List.generate(questions.length, (_) => false);
            isNoOptionSelected.value =
                List.generate(questions.length, (_) => false);
            isErrorVisible.value =
                List.generate(questions.length, (_) => false);
            selectedAnswers.value = List.generate(questions.length, (_) => "");

            return null;
          });
    } catch (error) {
      debugPrint("API Exception: ${error.toString()}");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  void selectedYesOption({required int index}) {
    isYesOptionSelected[index] = true;
    isNoOptionSelected[index] = false;
    isErrorVisible[index] = false;
    selectedAnswers[index] = "YES";
    update();
  }

  void selectedNoOption({required int index}) {
    isNoOptionSelected[index] = true;
    isYesOptionSelected[index] = false;
    isErrorVisible[index] = false;
    selectedAnswers[index] = "NO";
    update();
  }

  void validateSurveyForm() {
    bool hasError = false;
    int errorIndex = -1;
    for (int index = 0; index < questionnaireItems.length; index++) {
      if (!isYesOptionSelected[index] && !isNoOptionSelected[index]) {
        isErrorVisible[index] = true;
        if (errorIndex == -1) {
          errorIndex = index;
        }
        hasError = true;
      } else {
        isErrorVisible[index] = false;
      }
    }
    update();
    if (!hasError) {
      bool allAnswersCorrect = true;
      for (int i = 0; i < questionnaireItems.length; i++) {
        if (selectedAnswers[i] !=
            questionnaireItems[i].expectedAnswer.toUpperCase()) {
          allAnswersCorrect = false;
          break;
        }
      }
      if (allAnswersCorrect) {
        appCommonDialogWidget(
          context: Get.context!,
          content: AppStrings.surveyThanksMessageText,
          title: AppStrings.surveySubmittedText,
          gotItBtnName: AppStrings.continueText,
          onActionTap: () async {
            Get.back();
            await fetchAddons(
              treatmentId: treatmentId.value,
              selectedTreatmentName: selectedTreatmentName.value,
              treatmentImage: treatmentImage.value,
              treatmentDuration: treatmentDuration.value,
              treatmentPrice: treatmentPrice.value,
              availableInAdvance: availableInAdvance.value,
              availableInAdvanceType: availableInAdvanceType.value
            );
            // Get.toNamed(
            //   AppRoutes.addonsScreen,
            //   arguments: [
            //     treatmentId.value,
            //     selectedTreatmentName.value,
            //     treatmentImage.value,
            //     treatmentDuration.value,
            //     treatmentPrice.value,
            //   ],
            // );
          },
        );
      } else {
        appCommonDialogWidget(
          context: Get.context!,
          content:
              "Unfortunately, based on your information, you are not currently eligible for this service.We recommend scheduling a General Skin Consultation so our specialists can help determine the best treatment for you!",
          title: "Service Eligibility Alert",
          gotItBtnName: AppStrings.ok,
          onActionTap: () {
            Get.back();
            Get.back();
          },
        );
      }
    } else {
      if (errorIndex != -1) {
        double position =
            (screenUtils.height(context: Get.context!) / 10) * errorIndex;
        scrollController.animateTo(
          position,
          duration: Duration(seconds: 1),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  Future<void> fetchAddons({
    required int treatmentId,
    required String selectedTreatmentName,
    required String treatmentImage,
    required int treatmentDuration,
    required String treatmentPrice,
    required int availableInAdvance,
    required String availableInAdvanceType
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
                  'availableInAdvance': availableInAdvance,
                  'availableInAdvanceType': availableInAdvanceType
                },
              );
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
                  availableInAdvance,
                  availableInAdvanceType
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

  void yesButtonTapAction({required int index}) {
    selectedYesOption(index: index);
  }

  void noButtonTapAction({required int index}) {
    selectedNoOption(index: index);
  }

  void backIconTapAction() {
    Get.back();
  }

  void submitButtonTapAction() {
    validateSurveyForm();
  }
}
