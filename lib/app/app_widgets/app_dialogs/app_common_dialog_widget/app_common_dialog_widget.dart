import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

Future<dynamic> appCommonDialogWidget({
  required BuildContext context,
  String? content,
  RichText? richContent,
  String title = AppStrings.oops,
  String gotItBtnName = AppStrings.gotIt,
  double alertTextSize = 16.0,
  double titleTextSize = 14.0,
  VoidCallback? onActionTap,
  double gotItButtonTextSize = 13.0,
  double buttonWidth = 100,
  bool barrierDismissible = true,
  TextAlign contentAlignment =  TextAlign.center,
}) {
  return showDialog(
    barrierDismissible: barrierDismissible,
    context: context,
    builder: (context) {
      return PopScope(
        canPop: false,
        child: AlertDialog(
          backgroundColor: AppColor.appBackgroundColor,
          title: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              letterSpacing: 1,
              fontWeight: FontWeight.bold,
              fontFamily: AppFonts.primaryFont,
              fontSize: MediaQuery.textScalerOf(context).scale(alertTextSize),
            ),
          ),
          content:  richContent ?? Text(
            content ?? "",
            textAlign: contentAlignment,
            style: TextStyle(
              fontWeight: FontWeight.normal,
              fontFamily: AppFonts.primaryFont,
              fontSize: MediaQuery.textScalerOf(context).scale(titleTextSize),
            ),
          ),
          actions: [
            Center(child:
            SizedBox(
              height: screenUtils.height(context: context) / 28,
              width: buttonWidth,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor,
                  foregroundColor: AppColor.appBackgroundColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(55),
                  ),
                  side: const BorderSide(color: AppColor.primaryColor),
                ),
                onPressed: onActionTap ?? () => Get.back(),
                child: Text(
                  gotItBtnName,
                  textScaler: TextScaler.linear(0.8),
                  style: TextStyle(
                    letterSpacing: 0.5,
                    color: AppColor.primaryTextColor,
                    fontWeight: FontWeight.bold,
                    fontFamily: AppFonts.primaryFont,
                    fontSize: MediaQuery.textScalerOf(context)
                        .scale(gotItButtonTextSize),
                  ),
                ),
              ),
            ),),
          ],
        ),
      );
    },
  );
}