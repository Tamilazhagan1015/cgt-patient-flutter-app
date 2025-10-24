import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_transformation_images_model/customer_transformation_images_model.dart';

class TransformationImagesScreenController extends GetxController {
  bool isLoadingPatientGallery = false;
  List<GalleryOutput>? patientGalleryList;
  bool hasMore = true;
  int page = 0;
  var customerId = 0.obs;
  TransformationImagesScreenController();

  @override
  void onInit() async {
    super.onInit();
    customerId.value = await appPreferences.getCustomerID() ?? 0;
    debugPrint("Customer ID: ${customerId.value}");
    // Future.delayed(Duration(milliseconds: 10));
    // await patientGallery();
  }

  Future<void> patientGallery(
      {bool isRetryingAfterRefresh = false, bool isFromRefresh = false}) async {
    try {
      if (!isFromRefresh) {
        isLoadingPatientGallery = true;
      }
      update();
      final payload = {
        "pagination": {"page": page, "size": 5},
        "filter": {"userId": "${customerId.value}", "sharedFlag": "true"}
      };

      debugPrint("🔹 API PAYLOAD: $payload");
      var response = await apiService.simplePostRequest(
        endpoint: ApiConstants.baseUrlCustom +
            ApiConstants.customerTransformationImagesEndpoint,
        payload: payload,
        // {
        //   "pagination": {"page": page, "size": 5},
        //   "filter": {"userId": "${customerId.value}", "sharedFlag": "true"}
        // },
        // successFromJson: (json) => PatientGalleryResponseModel.fromJson(json),
        successFromJson: (json) {
          debugPrint("🔹 RAW RESPONSE: $json");

          final model = PatientGalleryResponseModel.fromJson(json);

          for (var output in model.results ?? []) {
            debugPrint("✅ serviceName: ${output.serviceName}");
            debugPrint("🖼️ preSignedUrl: ${output.preSignedUrl}");
          }

          return model;
        },
      );

      if (page == 0) {
        patientGalleryList = response.results;
      } else {
        patientGalleryList?.addAll(response.results ?? []);
      }

      if (response.hasMore ?? false) {
        hasMore = true;
      } else {
        hasMore = false;
      }
      update();
    } catch (error) {
      debugPrint("Transformation Images API Exception: $error");
      update();
    } finally {
      isLoadingPatientGallery = false;
      update();
    }
  }

  void backIconTapAction() {
    Get.back();
  }
}
