import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

var deviceInformation = DeviceInformation.deviceInformation;

class DeviceInformation {
  DeviceInformation._();

  static final DeviceInformation deviceInformation = DeviceInformation._();
  DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();

  Future<int> getAndroidSdkVersion() async {
    try {
      final androidInfo = await deviceInfoPlugin.androidInfo;
      return androidInfo.version.sdkInt;
    } catch (error) {
      debugPrint("UNEXPECTED ERROR: $error");
      return 0;
    }
  }
}

/*
SAMPLE IMPLEMENTATION FOR CHECKING ANDROID VERSION BELOW >= 13 FOR STORAGE PERMISSION
{
                if(isAndroid) {
                        int sdkVersion = await deviceInformation.getAndroidSdkVersion();
                        print("SDK VERSION: $sdkVersion");
                        if(sdkVersion >= 33) {
                          if(context.mounted) {
                            permission.requestPermissionToAccess(
                              context: context,
                              permission: Permission.photos,
                            );
                          }

                        } else {
                          if(context.mounted) {
                          permission.requestPermissionToAccess(
                            context: context,
                            permission: Permission.storage,
                          );
                        }}

                      }


                    },
*/