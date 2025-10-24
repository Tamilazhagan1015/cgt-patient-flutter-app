import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:flutter/cupertino.dart';

Future<dynamic> appInternetAlertDialog({
  required void Function()? okButtonTapAction,
}) {
  return Get.dialog(
    barrierDismissible: false,
    isIOS
        ? CupertinoAlertDialog(
      title: Text(
        AppStrings.noInternetConnection,
        textScaler: TextScaler.linear(1),
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontFamily: AppFonts.primaryFont,
        ),
      ),
      content: Text(
        AppStrings.pleaseCheckYourInternetConnection,
        textScaler: TextScaler.linear(1),
        style: TextStyle(
          fontWeight: FontWeight.normal,
          fontFamily: AppFonts.primaryFont,
        ),
      ),
      actions: [
        CupertinoDialogAction(
          onPressed: okButtonTapAction,
          isDestructiveAction: true,
          child: Text(
            AppStrings.gotIt,
            textScaler: TextScaler.linear(1),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: AppFonts.primaryFont,
            ),
          ),
        ),
      ],
    )
        : AlertDialog(
      backgroundColor: AppColor.appBackgroundColor,
      title: Text(
        AppStrings.noInternetConnection,
        textAlign: TextAlign.center,
        textScaler: TextScaler.linear(0.65),
        style: TextStyle(
          letterSpacing: 1,
          fontWeight: FontWeight.bold,
          fontFamily: AppFonts.primaryFont,
        ),
      ),
      content: Text(
        AppStrings.pleaseCheckYourInternetConnection,
        textAlign: TextAlign.center,
        textScaler: TextScaler.linear(1),
        style: TextStyle(
          fontWeight: FontWeight.normal,
          fontFamily: AppFonts.primaryFont,
        ),
      ),
      actions: [
        Center(
          child: SizedBox(
            height: Get.height / 24,
            width: Get.width / 4,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primaryColor,
                foregroundColor: AppColor.appBackgroundColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(55),
                ),
              ),
              onPressed: okButtonTapAction,
              child: Text(
                AppStrings.gotIt,
                textScaler: TextScaler.linear(0.8),
                style: TextStyle(
                  letterSpacing: 0.5,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppFonts.primaryFont,
                  color: AppColor.primaryTextColor,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
