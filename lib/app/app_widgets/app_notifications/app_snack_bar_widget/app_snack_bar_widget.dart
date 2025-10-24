import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

void appSnackbarWidget({
  required BuildContext context,
  required String titleText,
  required String messageText,
  Widget? icon,
  Color? backgroundColor = AppColor.errorColor,
  SnackPosition? snackPosition,
  double messageTextSize = 14.0,
  double titleTextSize = 16.0,
}) {
  Get.snackbar(
    "",
    "",
    titleText: Text(
      titleText,
      style: TextStyle(
        fontFamily: AppFonts.primaryFont,
        fontWeight: FontWeight.bold,
        color: AppColor.appBackgroundColor,
        fontSize: MediaQuery.textScalerOf(context).scale(titleTextSize),
      ),
    ),
    messageText: Text(
      messageText,
      style: TextStyle(
        fontFamily: AppFonts.primaryFont,
        fontWeight: FontWeight.w600,
        color: AppColor.appBackgroundColor,
        fontSize: MediaQuery.textScalerOf(context).scale(messageTextSize),
      ),
    ),
    shouldIconPulse: false,
    snackPosition: snackPosition,
    backgroundColor: backgroundColor,
    icon: icon,
    isDismissible: true,
    dismissDirection: DismissDirection.horizontal,
    duration: const Duration(seconds: 3),
  );
}