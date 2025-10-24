import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

var permission = PermissionManager.permissionManager;

class PermissionManager {
  PermissionManager._();

  static final PermissionManager permissionManager = PermissionManager._();

  requestPermissionToAccess({
    required BuildContext context,
    required Permission permission,
  }) async {
    var permissionStatus = await permission.status;

    if (permissionStatus.isGranted) {
      debugPrint("Permission granted");
    } else if (permissionStatus.isDenied) {
      permissionStatus = await permission.request();

      if (permissionStatus.isGranted) {
        debugPrint("Permission granted after request");
      } else if (permissionStatus.isDenied) {
        debugPrint("Permission Status is denied");
        if (context.mounted) {
          appPermissionDialogWidget(
            context: context,
            content: AppStrings.permissionDenied,
            openSettingsButtonTapAction: () {
              openAppSettings();
              Get.back();
            },
          );
        }
      } else if (permissionStatus.isPermanentlyDenied) {
        debugPrint("Permission Status is permanently denied");
        if (context.mounted) {
          appPermissionDialogWidget(
            context: context,
            content:
                AppStrings.permissionPermanentlyDenied,
            openSettingsButtonTapAction: () {
              openAppSettings();
              Get.back();
            },
          );
        }
      } else if (permissionStatus.isRestricted) {
        debugPrint("Permission Status is restricted");
        if (context.mounted) {
          appPermissionDialogWidget(
            context: context,
            content:
            AppStrings.permissionRestricted,
            openSettingsButtonTapAction: () {
              openAppSettings();
              Get.back();
            },
          );
        }
      }
    }
  }
}
