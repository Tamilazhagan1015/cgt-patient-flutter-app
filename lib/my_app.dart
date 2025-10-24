import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    print("Device Font: ${MediaQuery.textScalerOf(context).scale(1)}");
    preferredDeviceOreintation();
    return GetMaterialApp(
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
          child: child!,
        );
      },
      title: "CGT Aesthetics",
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splashScreen,
      getPages: AppPages.routes,
      // home: DrawToolScreenView(),
    );
  }
  
  void preferredDeviceOreintation() {
    SystemChrome.setPreferredOrientations(
      [
        DeviceOrientation.portraitDown,
        DeviceOrientation.portraitUp,
      ],
    );
  }

}