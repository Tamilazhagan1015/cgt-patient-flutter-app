import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:flutter/cupertino.dart';

Future<dynamic> appLocationAlertDialogWidget({
  required BuildContext context,
  required String content,
  required void Function()? yesButtonTapAction,
  double alertTextSize = 16.0,
  double titleTextSize = 14.0,
  double noButtonTextSize = 13.0,
  double yesButtonTextSize = 12.0,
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
              AppStrings.no,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: AppFonts.primaryFont,
                fontSize: MediaQuery.textScalerOf(context).scale(noButtonTextSize),
              ),
            ),
          ),
          CupertinoDialogAction(
            onPressed: yesButtonTapAction,
            isDestructiveAction: true,
            child: Text(
              AppStrings.yes,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: AppFonts.primaryFont,
                fontSize: MediaQuery.textScalerOf(context).scale(yesButtonTextSize),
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
            SizedBox(
              height: screenUtils.height(context: context) / 28,
              width: screenUtils.width(context: context) / 5.5,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: AppColor.appBackgroundColor,
                  foregroundColor: AppColor.appBackgroundColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(55),
                  ),
                  side: const BorderSide(color: AppColor.appSecondaryBackgroundColor),
                ),
                onPressed: () => Get.back(),
                child: Text(
                  AppStrings.no,
                  textScaler: TextScaler.linear(0.8),
                  style: TextStyle(
                    letterSpacing: 0.5,
                    color: AppColor.primaryTextColor,
                    fontWeight: FontWeight.bold,
                    fontFamily: AppFonts.primaryFont,
                    fontSize: MediaQuery.textScalerOf(context).scale(noButtonTextSize),
                  ),
                ),
              ),
            ),
            SizedBox(width: screenUtils.width(context: context) / 250),
            SizedBox(
              height: screenUtils.height(context: context) / 28,
              width: screenUtils.width(context: context) / 5,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor,
                  foregroundColor: AppColor.appBackgroundColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(55),
                  ),
                ),
                onPressed: yesButtonTapAction,
                child: Text(
                  AppStrings.yes,
                  style: TextStyle(
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.bold,
                    fontFamily: AppFonts.primaryFont,
                    fontSize: MediaQuery.textScalerOf(context).scale(yesButtonTextSize),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}