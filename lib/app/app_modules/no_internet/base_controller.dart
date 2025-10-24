import 'package:cgt_aesthetics/app/app_modules/no_internet/refreshable_controller.dart';
import 'package:get/get.dart';

// Base controller that implements refresh functionality
abstract class BaseController extends GetxController implements RefreshableController {
  final RxBool isLoading = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  // Abstract method to be implemented by child controllers
  Future<void> loadData();

  @override
  Future<void> refreshData() async {
    hasError.value = false;
    errorMessage.value = '';
    await loadData();
  }

  // Helper method for API calls with error handling
  Future<T?> handleApiCall<T>(Future<T> apiCall) async {
    try {
      isLoading.value = true;
      hasError.value = false;
      final result = await apiCall;
      return result;
    } catch (e) {
      hasError.value = true;
      errorMessage.value = e.toString();
      print('API Error: $e');
      return null;
    } finally {
      isLoading.value = false;
    }
  }
}