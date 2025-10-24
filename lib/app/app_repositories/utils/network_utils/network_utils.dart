import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

var networkUtils = NetworkUtils.networkUtils;

class NetworkUtils {
  NetworkUtils._();

  static final NetworkUtils networkUtils = NetworkUtils._();
  ConnectivityResult connectionStatus = ConnectivityResult.none;

  // List<ConnectivityResult> connectionStatus = [ConnectivityResult.none];
  final Connectivity connectivity = Connectivity();

  final _connectionController =
      StreamController<ConnectivityResult>.broadcast();

  Stream<ConnectivityResult> get connectionStream =>
      _connectionController.stream;

  StreamSubscription<List<ConnectivityResult>>? connectivitySubscription;

  Future<void> initializeNetworkConnectivity() async {
    // Get initial status
    connectionStatus = (await connectivity.checkConnectivity()).first;
    _connectionController.add(connectionStatus);

    // Listen for changes
    connectivitySubscription = connectivity.onConnectivityChanged.listen(
      (List<ConnectivityResult> result) async {
        connectionStatus = result.first;
        debugPrint("Network connectivity changed to: ${result.first}");
        _connectionController.add(result.first);
      },
    );
  }

  // Future<void> initializeNetworkConnectivity() async {
  //   connectionStatus = await connectivity.checkConnectivity();
  //   connectivitySubscription = connectivity.onConnectivityChanged.listen(
  //         (List<ConnectivityResult> result) async {
  //       connectionStatus = result;
  //       debugPrint("Checking network connectivity");
  //       /*if (!isNetworkConnected) {
  //         debugPrint("Internet is off: ${!isNetworkConnected}");
  //         if(Get.currentRoute != AppRoutes.noInternetScreen) {
  //           Get.toNamed(AppRoutes.noInternetScreen);
  //         }
  //       }
  //       if (isNetworkConnected) {
  //         debugPrint("Internet is on: $isNetworkConnected");
  //         if(Get.currentRoute == AppRoutes.noInternetScreen) {
  //           Get.back();
  //         }
  //       }*/
  //     },
  //   );
  // }
  // bool get isNetworkConnected {
  //   return connectionStatus.contains(ConnectivityResult.mobile) ||
  //       connectionStatus.contains(ConnectivityResult.wifi);
  // }

  void dispose() {
    connectivitySubscription?.cancel();
    _connectionController.close();
  }
}
