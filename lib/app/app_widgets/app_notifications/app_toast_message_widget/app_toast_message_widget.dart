import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

Future<bool?> appToastMessageWidget({
  required BuildContext context,
  required String message,
  Color? backgroundColor = AppColor.primaryColor,
  ToastGravity gravity = ToastGravity.TOP,
  Toast? toastLength = Toast.LENGTH_SHORT,
  double messageSize = 15.0,
  Color? textColor = AppColor.appSecondaryBackgroundColor,
}) {
  return Fluttertoast.showToast(
    msg: message,
    toastLength: toastLength,
    gravity: gravity,
    timeInSecForIosWeb: 1,
    backgroundColor: backgroundColor,
    textColor: textColor,
    fontSize: MediaQuery.textScalerOf(context).scale(messageSize),
  );
}

Future<bool?> appSecondaryToastMessageWidget({
  required String message,
  required Color backgroundColor,
  ToastGravity gravity = ToastGravity.TOP,
  Toast? toastLength = Toast.LENGTH_SHORT,
  double messageSize = 15.0,
  Color? textColor,
}) {
  return Fluttertoast.showToast(
    msg: message,
    toastLength: toastLength,
    gravity: gravity,
    timeInSecForIosWeb: 1,
    backgroundColor: backgroundColor,
    textColor: textColor,
    fontSize: 16,
  );
}