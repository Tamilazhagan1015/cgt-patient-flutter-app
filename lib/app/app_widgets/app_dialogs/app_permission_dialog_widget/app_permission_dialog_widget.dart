import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:flutter/cupertino.dart';

Future<dynamic> appPermissionDialogWidget({
  required BuildContext context,
  required String content,
  required void Function()? openSettingsButtonTapAction,
  double alertTextSize = 16.0,
  double titleTextSize = 14.0,
  double cancelButtonTextSize = 13.0,
  double settingsButtonTextSize = 12.0,
}) {
  if (isIOS) {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text(
          AppStrings.alert,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontFamily: AppFonts.primaryFont,
            fontSize: MediaQuery.textScalerOf(context).scale(alertTextSize),
          ),
        ),
        content: Text(
          content,
          style: TextStyle(
            fontWeight: FontWeight.normal,
            fontFamily: AppFonts.primaryFont,
            fontSize: MediaQuery.textScalerOf(context).scale(titleTextSize),
          ),
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Get.back(),
            child: Text(
              AppStrings.cancel,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: AppFonts.primaryFont,
                fontSize:
                MediaQuery.textScalerOf(context).scale(cancelButtonTextSize),
              ),
            ),
          ),
          CupertinoDialogAction(
            onPressed: openSettingsButtonTapAction,
            child: Text(
              AppStrings.openSettings,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: AppFonts.primaryFont,
                fontSize:
                MediaQuery.textScalerOf(context).scale(settingsButtonTextSize),
              ),
            ),
          ),
        ],
      ),
    );
  } else {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColor.appBackgroundColor,
          title: Text(
            AppStrings.alert,
            textAlign: TextAlign.center,
            style: TextStyle(
              letterSpacing: 1,
              fontWeight: FontWeight.bold,
              fontFamily: AppFonts.primaryFont,
              fontSize: MediaQuery.textScalerOf(context).scale(alertTextSize),
            ),
          ),
          content: Text(
            content,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.normal,
              fontFamily: AppFonts.primaryFont,
              fontSize: MediaQuery.textScalerOf(context).scale(titleTextSize),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: Text(
                AppStrings.cancel,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: AppFonts.primaryFont,
                  fontSize:
                  MediaQuery.textScalerOf(context).scale(cancelButtonTextSize),
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primaryColor,
                foregroundColor: AppColor.appBackgroundColor,
              ),
              onPressed: openSettingsButtonTapAction,
              child: Text(
                AppStrings.openSettings,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: AppFonts.primaryFont,
                  fontSize: MediaQuery.textScalerOf(context)
                      .scale(settingsButtonTextSize),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

