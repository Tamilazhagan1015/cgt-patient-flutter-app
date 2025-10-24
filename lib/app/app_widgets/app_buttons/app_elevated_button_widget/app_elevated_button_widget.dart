import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

Widget appElevatedButtonWidget({
  required BuildContext context,
  required void Function()? onPressed,
  Color backgroundColor = AppColor.primaryColor,
  double textSize = 14,
  double borderRadius = 12,
  double? width,
  String? fontFamily = AppFonts.primaryFont,
  Color? textColor = AppColor.appBackgroundColor,
  List<Widget> children = const <Widget>[],
}) {
  return Container(
    height: screenUtils.height(context: context) / 19,
    width: width ?? screenUtils.width(context: context) / 1.2,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
    ),
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: AppColor.appBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: children,
      ),
    ),
  );
}


Widget appElevatedButtonWidget2({
  required BuildContext context,
  required String buttonName,
  required void Function()? onPressed,
  Color backgroundColor = AppColor.primaryColor,
  Color foregroundColor = AppColor.appBackgroundColor,
  double textSize = 14,
  double borderRadius = 12,
  double? buttonHeight,
  double? buttonWidth,
  double horizontalPadding = 0.0,
  FontWeight? fontWeight = FontWeight.w600,
  String? fontFamily = AppFonts.primaryFont,
  Color textColor = AppColor.appSecondaryBackgroundColor,
}) {
  return SizedBox(
    height: buttonHeight,
    width: buttonWidth,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
        ),
        foregroundColor: foregroundColor,
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      onPressed: onPressed,
      child: appTextWidget(
        letterSpacing: 0.2,
        context: context,
        text: buttonName,
        textSize: textSize,
        fontWeight: FontWeight.bold,
        textColor: textColor,
      ),
    ),
  );
}