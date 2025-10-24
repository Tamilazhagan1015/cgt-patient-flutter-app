import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

Widget appOutlinedButtonWidget({
  required BuildContext context,
  required String buttonName,
  required void Function()? onPressed,
  Color backgroundColor = AppColor.primaryColor,
  double textSize = 14,
  double borderRadius = 12,
  FontWeight? fontWeight = FontWeight.w600,
  String? fontFamily = AppFonts.primaryFont,
  Color? textColor = AppColor.primaryTextColor,
}) {
  return Container(
    height: screenUtils.height(context: context) / 19,
    width: screenUtils.width(context: context) / 1.2,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
    ),
    child: OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: AppColor.primaryColor),
        foregroundColor: AppColor.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      onPressed: onPressed,
      child: Center(
        child: Text(
          buttonName,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: fontWeight,
            fontFamily: fontFamily,
            color: textColor,
            fontSize: MediaQuery.textScalerOf(context).scale(textSize),
          ),
        ),
      ),
    ),
  );
}

Widget appSecondaryOutlinedButtonWidget({
  required BuildContext context,
  required void Function()? onPressed,
  Color backgroundColor = AppColor.primaryColor,
  double textSize = 14,
  double borderRadius = 12,
  FontWeight? fontWeight = FontWeight.w600,
  String? fontFamily = AppFonts.primaryFont,
  Color? textColor = AppColor.primaryColor,
  List<Widget> children = const <Widget>[],
  double? buttonHeight,
  double? buttonWidth,
}) {
  return IntrinsicWidth(
    child: SizedBox(
      height: buttonHeight,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppColor.primaryColor),
          foregroundColor: AppColor.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: children,
        ),
      ),
    ),
  );
}

Widget appOutlinedButtonWidget2({
  required BuildContext context,
  required String buttonName,
  required void Function()? onPressed,
  Color backgroundColor = Colors.transparent,
  Color foregroundColor = AppColor.primaryColor,
  Color borderColor = AppColor.primaryColor,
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
    //

    width: buttonWidth,
    //
    child: OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
        ),
        side: BorderSide(color: borderColor),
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

Widget appOutlinedButtonWidget3({
  required BuildContext context,
  required String buttonName,
  required void Function()? onPressed,
  Color backgroundColor = AppColor.appBackgroundColor,
  Color foregroundColor = AppColor.appBackgroundColor,
  double textSize = 14,
  double borderRadius = 12,
  double? buttonHeight,
  double? buttonWidth,
  double horizontalPadding = 0.0,
  FontWeight? fontWeight = FontWeight.w600,
  String? fontFamily = AppFonts.primaryFont,
  Color textColor = AppColor.appSecondaryBackgroundColor,
  Color borderColor = AppColor.appSecondaryBackgroundColor,
}) {
  return SizedBox(
    height: buttonHeight,
    width: buttonWidth,
    child: OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
        ),
        foregroundColor: foregroundColor,
        backgroundColor: backgroundColor,
        side: BorderSide(color: borderColor),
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