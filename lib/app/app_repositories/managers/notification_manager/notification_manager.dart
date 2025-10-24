/*

NEED TO FOLLOW:

1. MAKE SURE "minSdk = 21" AND "multiDexEnabled true" IN android -> app -> build.gradle (FOLDER)

2. Need to add this tag in AndroidManifest.xml before the application tag ends(IMPORTANT: This tag is mandatory to present notification in FOREGROUND, BACKGROUND AND APP IN KILLED STATE):

  <meta-data
            android:name="com.google.firebase.messaging.default_notification_channel_id"
            android:value="HIGH_IMPORTANCE_CHANNEL" />
*/

import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

var notificationManager = NotificationManager.notificationService;

/// https://youtu.be/CCrBHh8TcIE?si=YDhSIMTrg1v2-yZ3 ==> USE THIS YOUTUBE LINK FOR NOTIFICATION IMPLEMENTATION IN YOUR FLUTTER APP.

/// firebaseMessagingBackgroundHandler(RemoteMessage message) THIS HANDLER METHOD IS MORE IMPORTANT FOR BACKGROUND NOTIFICATION WHILE APP IS IS KILLED STATE
@pragma('vm:entry-point') // THIS LINE IS MUST FOR "firebaseMessagingBackgroundHandler" NEED TO WORK ON RELEASE APK.
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await NotificationManager.notificationService.setUpFlutterNotifications();
  await NotificationManager.notificationService.showNotification(message: message);
}

class NotificationManager {
  NotificationManager._();

  static final NotificationManager notificationService = NotificationManager._();

  FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  var isFlutterLocalNotificationsInitialized = false;

  /// INITIALIZATION METHOD
  Future<void> initializeNotificationService() async {

    // BACKGROUND NOTIFICATION WHILE APP IS IS KILLED STATE
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // REQUESTING PERMISSION
    await requestPermission();

    // SETTING UP MESSAGE HANDLERS
    await setUpMessageHandlers();

    // GETTING DEVICE TOKEN(FCM)
    getFCMToken();
  }

  /// GET DEVICE TOKEN(FCM Token)
  Future<String?> getFCMToken() async {
    try {
      final fcmToken = await firebaseMessaging.getToken();
      if (fcmToken != null) {
        debugPrint("FCM TOKEN: $fcmToken");
        return fcmToken;
      } else {
        debugPrint("FAILED TO RETRIEVE FCM TOKEN.");
        return null;
      }
    } catch (error) {
      debugPrint("ERROR RETRIEVING FCM TOKEN: $error");
      return null;
    }
  }


  /// STEP1: REQUEST PERMISSION
  Future<void> requestPermission() async {
    final settings = await firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
      announcement: false,
      carPlay: false,
      criticalAlert: false,
    );

    debugPrint("PERMISSION STATUS: ${settings.authorizationStatus}");
  }

  /// STEP2: SETUP FLUTTER NOTIFICATIONS
  Future<void> setUpFlutterNotifications() async {
    // CHECKING FLUTTER LOCAL NOTIFICATIONS IS INITIALIZED ONLY ONCE
    if (isFlutterLocalNotificationsInitialized) {
      return;
    }

    // Initialize device info plugin
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    // Get Android device information
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;

    /// SETTING UP FLUTTER NOTIFICATIONS FOR ANDROID
    if (androidInfo.version.sdkInt >= 26) {
    const androidNotificationChannel = AndroidNotificationChannel(
      "HIGH_IMPORTANCE_CHANNEL",
      "HIGH_IMPORTANCE_NOTIFICATIONS",
      description: "THIS CHANNEL IS USED FOR IMPORTANT NOTIFICATIONS",
      importance: Importance.high,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(androidNotificationChannel);
  }
    const androidInitializationSettings =
    AndroidInitializationSettings("@mipmap/ic_launcher");

    /// SETTING UP FLUTTER NOTIFICATIONS FOR IOS
    // const darwinInitializationSettings = DarwinInitializationSettings();
    /// NOW ONLY DOING NOTIFICATIONS FOR ANDROID IF YOU NEED FOR IOS IN FUTURE LEARN IT IN FUTURE

    const initializationSettings = InitializationSettings(
      android: androidInitializationSettings,
      // iOS: darwinInitializationSettings,
    );

    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) {},
    );
    isFlutterLocalNotificationsInitialized = true;
  }

  /// STEP3: SHOW NOTIFICATION ON MOBILE APP (UI)
  Future<void> showNotification({required RemoteMessage message}) async {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;

    if (notification != null && android != null) {
      await flutterLocalNotificationsPlugin.show(
        notification.hashCode,
        notification.title,
        notification.body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            "HIGH_IMPORTANCE_CHANNEL",
            "HIGH_IMPORTANCE_NOTIFICATIONS",
            channelDescription:
            "THIS CHANNEL IS USED FOR IMPORTANT NOTIFICATIONS",
            importance: Importance.high,
            priority: Priority.high,
            icon: "@mipmap/ic_launcher",
            visibility: NotificationVisibility.public,
            ongoing: true,
          ),
        ),
        payload: message.data.toString(),
      );
    }
  }

  /// STEP4: LISTENERS

  // SETTING UP MESSAGE HANDLERS
  Future<void> setUpMessageHandlers() async {
    // FOREGROUND MESSAGE
    FirebaseMessaging.onMessage.listen((message) {
      showNotification(message: message);
    });

    // BACKGROUND MESSAGE
    FirebaseMessaging.onMessageOpenedApp.listen(handleBackgroundMessage);

    // OPENED APP
    final initialMessage = await firebaseMessaging.getInitialMessage();
    if (initialMessage != null) {
      handleBackgroundMessage(initialMessage);
    }
  }

  // BACKGROUND MESSAGE HANDLER MESSAGE
  void handleBackgroundMessage(RemoteMessage message) {
    if (message.data["type"] == "notification") {
      // OPEN NOTIFICATION SCREEN
    }
  }
}