import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

Widget appTextButtonWidget({
  required BuildContext context,
  required String buttonName,
  required void Function()? onPressed,
  Color backgroundColor = AppColor.primaryColor,
  double textSize = 14,
  String? fontFamily = AppFonts.primaryFont,
  Color? textColor = AppColor.appBackgroundColor,
  double borderRadius = 12,
  double? textButtonHeight,
  double? textButtonWidth,

}) {
  return Container(
    height: textButtonHeight,
    width: textButtonWidth,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
    ),
    child: TextButton(
      style: TextButton.styleFrom(
        foregroundColor: AppColor.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        buttonName,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontFamily: fontFamily,
          color: textColor,
          fontSize: MediaQuery.textScalerOf(context).scale(textSize),
        ),
      ),
    ),
  );
}