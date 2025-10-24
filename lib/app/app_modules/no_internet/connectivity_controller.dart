import 'dart:async';
import 'package:cgt_aesthetics/app/app_modules/application/home/screens/home_screen/controller/home_screen_controller.dart';
import 'package:cgt_aesthetics/app/app_modules/application/transformation_images/controller/transformation_images_screen_controller.dart';
import 'package:cgt_aesthetics/app/app_modules/no_internet/refreshable_controller.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class ConnectivityController extends GetxController {
  static ConnectivityController get instance => Get.find();
  
  final Connectivity _connectivity = Connectivity();
  final InternetConnectionChecker _internetChecker = InternetConnectionChecker.instance;
  
  // Observables
  final RxBool isConnected = true.obs;
  final RxBool isOnNoNetworkScreen = false.obs;
  
  // Store the previous route for navigation back
  String? _previousRoute;
  
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  late StreamSubscription<InternetConnectionStatus> _internetSubscription;

  @override
  void onInit() {
    super.onInit();
    _initConnectivity();
    _startListening();
  }

  @override
  void onClose() {
    _connectivitySubscription.cancel();
    _internetSubscription.cancel();
    super.onClose();
  }

  // Initialize connectivity status
  Future<void> _initConnectivity() async {
    try {
      final result = await _connectivity.checkConnectivity();
      final hasInternet = await _internetChecker.hasConnection;
      _updateConnectionStatus(result != ConnectivityResult.none && hasInternet);
    } catch (e) {
      print('Failed to get connectivity: $e');
      _updateConnectionStatus(false);
    }
  }

  // Start listening to connectivity changes
  void _startListening() {
    // Listen to connectivity changes (wifi, mobile, none)
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      (List<ConnectivityResult> results) async {
        // Consider connected if any result is not 'none'
        final hasNetwork = results.any((result) => result != ConnectivityResult.none);
        if (hasNetwork) {
          final hasInternet = await _internetChecker.hasConnection;
          _updateConnectionStatus(hasInternet);
        } else {
          _updateConnectionStatus(false);
        }
      },
    );

    // Additional internet connection checker for more accuracy
    _internetSubscription = _internetChecker.onStatusChange.listen(
      (InternetConnectionStatus status) {
        _updateConnectionStatus(status == InternetConnectionStatus.connected);
      },
    );
  }

  // Update connection status and handle navigation
  void _updateConnectionStatus(bool connected) {
    if (isConnected.value == connected) return;
    
    isConnected.value = connected;
    
    if (!connected && !isOnNoNetworkScreen.value) {
      _handleNoConnection();
    } else if (connected && isOnNoNetworkScreen.value) {
      _handleConnectionRestored();
    }
  }

  // Handle no connection - navigate to no network screen
  void _handleNoConnection() {
    // Store current route before navigating away
    _previousRoute = Get.currentRoute;
    isOnNoNetworkScreen.value = true;
    
    // Navigate to no network screen
    Get.toNamed('/no-network');
  }

  // Handle connection restored - go back and refresh
  void _handleConnectionRestored() {
    if (!isOnNoNetworkScreen.value) return;
    
    isOnNoNetworkScreen.value = false;
    
    // Go back to previous screen
    if (_previousRoute != null && _previousRoute != '/no-network') {
      Get.offAndToNamed(_previousRoute!);
      
      // Refresh the current screen's data
      _refreshCurrentScreenData();
    } else {
      // Fallback to home if no previous route
      Get.offAllNamed('/home');
    }
    
    _previousRoute = null;
  }

  // Refresh current screen data by calling the controller's refresh method
  void _refreshCurrentScreenData() {
    // Get the current controller and call its refresh method if it exists
    final currentController = _getCurrentScreenController();
    if (currentController != null && currentController is RefreshableController) {
      (currentController as RefreshableController).refreshData();
    }
  }

  // Get current screen controller
  GetxController? _getCurrentScreenController() {
    try {
      // Try to find common controller patterns
      if (Get.currentRoute.contains('home')) {
        return Get.find<HomeScreenController>();
      } else if (Get.currentRoute.contains('profile')) {
        return Get.find<TransformationImagesScreenController>();
      }
      // Add more controllers as needed
      
      return null;
    } catch (e) {
      print('Controller not found: $e');
      return null;
    }
  }

  // Manual refresh method
  void checkConnectivity() async {
    await _initConnectivity();
  }
}