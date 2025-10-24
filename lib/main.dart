// import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
// import 'package:onesignal_flutter/onesignal_flutter.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//   // await notificationManager.initializeNotificationService();
//   OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
//   // Initialize with your OneSignal App ID
//   OneSignal.initialize("30b47c0e-32d4-423e-bace-573876736ef5");
//   // Use this method to prompt for push notifications.
//   // We recommend removing this method after testing and instead use In-App Messages to prompt for notification permission.
//   OneSignal.Notifications.requestPermission(false);
//   await checkAndShowFirstRunMessage();
//   await appPreferences.init();
//   await appSecuredPreferences.init();
//   Get.put(GuestTokenManager());

//   runApp(const MyApp());
// }

// Future<void> checkAndShowFirstRunMessage() async {
//   final prefs = await SharedPreferences.getInstance();
//   const storage = FlutterSecureStorage(
//     aOptions: AndroidOptions(
//       encryptedSharedPreferences: true,
//     ),
//     iOptions: IOSOptions(
//       accessibility: KeychainAccessibility.unlocked,
//     ),
//   );

//   // Check if it's the first run after installation
//   bool isFirstRun = prefs.getBool('first_run') ?? true;
//   debugPrint('Is first run: $isFirstRun');
//   // Show toast message based on first run status
//   if (isFirstRun) {
//     final containsCredentials = await storage.containsKey(
//       key: 'loginPasswordSecuredKey',
//       iOptions: IOSOptions(
//         accessibility: KeychainAccessibility.unlocked,
//       ),
//     );

//     if (containsCredentials) {
//       await storage.delete(key: 'loginEmailAddressSecuredKey');
//       await storage.delete(
//         key: 'loginPasswordSecuredKey',
//         iOptions: IOSOptions(
//           accessibility: KeychainAccessibility.unlocked,
//         ),
//       );
//     }
//     await prefs.setBool('first_run', false);
//   }
// }

// // Firebase integration => https://www.youtube.com/watch?v=Hf8qwqjRIdo&t=400s

// // Flutter SDK Version For This Project "3.27.1"

import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Initialize OneSignal
  OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
  OneSignal.initialize("30b47c0e-32d4-423e-bace-573876736ef5");

  // ✅ Request notification permission (iOS & Android 13+)
  OneSignal.Notifications.requestPermission(true);

  // ✅ Handle notification click (deep linking)
  OneSignal.Notifications.addClickListener((event) {
    var data = event.notification.additionalData;
    if (data != null && data.containsKey("target_page")) {
      String targetPage = data["target_page"];
      _handleNavigation(targetPage);
    }
  });

  await checkAndShowFirstRunMessage();
  await appPreferences.init();
  await appSecuredPreferences.init();
  // Get.put(BotNavBarController(), permanent: true);
  Get.put(GuestTokenManager());

  runApp(const MyApp());
}

/// ✅ Deep-link handler using GetX routes
void _handleNavigation(String targetPage) {
  if (targetPage == "appointments") {
    Get.toNamed(AppRoutes.appointmentHistoryScreen);
  } else if (targetPage == "signup") {
    Get.toNamed(AppRoutes.signUpScreen);
  } else if (targetPage == "login") {
    Get.toNamed(AppRoutes.loginScreen);
  }
}

/// ✅ First-run logic
Future<void> checkAndShowFirstRunMessage() async {
  final prefs = await SharedPreferences.getInstance();
  const storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.unlocked),
  );

  bool isFirstRun = prefs.getBool('first_run') ?? true;
  debugPrint('Is first run: $isFirstRun');

  if (isFirstRun) {
    final containsCredentials = await storage.containsKey(
      key: 'loginPasswordSecuredKey',
      iOptions: IOSOptions(accessibility: KeychainAccessibility.unlocked),
    );

    if (containsCredentials) {
      await storage.delete(key: 'loginEmailAddressSecuredKey');
      await storage.delete(
        key: 'loginPasswordSecuredKey',
        iOptions: IOSOptions(accessibility: KeychainAccessibility.unlocked),
      );
    }
    await prefs.setBool('first_run', false);
  }
}
