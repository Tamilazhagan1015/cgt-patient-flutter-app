import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

Widget appAppbarWidget({
  required BuildContext context,
  void Function()? onTrailingIconTapAction,
  required void Function()? onBackIconTapAction,
  required String screenTitle,
  Widget? trailingIcon,
  Widget? leadingIcon,
  bool isTrailingIconVisible = false,
  bool isLeadingIconVisible = true,
  bool isTitleCentered = true,
  Color screenTitleColor = Colors.black,
  Color backgroundColor = AppColor.appBackgroundColor,
}) {
  final double iconWidth = screenUtils.width(context: context) / 10;
  final double iconHeight = screenUtils.height(context: context) / 27;

  return Container(
    margin: EdgeInsets.zero,
    padding: EdgeInsets.zero,
    decoration: BoxDecoration(
      // color: Colors.green,
      color: backgroundColor,
      border: Border(
        bottom: BorderSide(
          width: 0.5,
          color: AppColor.appSecondaryBackgroundColor.withValues(
            alpha: 0.1,
          ),
        ),
      ),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        isLeadingIconVisible
            ? GestureDetector(
          onTap: onBackIconTapAction,
          child: SizedBox(
            height: iconHeight,
            width: iconWidth,
            child: leadingIcon ??
                Image.asset(
                  AppIcons.leftArrowIcon,
                  scale: 5,
                ),
          ),
        )
            : SizedBox(width: iconWidth, height: iconHeight),
        Expanded(
          child: isTitleCentered
              ? Center(
            child: appTextWidget(
              context: context,
              text: screenTitle,
              fontWeight: FontWeight.bold,
              textSize: 15,
              textColor: screenTitleColor,
            ),

          )
              : Align(
            alignment: Alignment.centerLeft,
            child: appTextWidget(
              context: context,
              text: screenTitle,
              fontWeight: FontWeight.bold,
              textSize: 15,
              textColor: screenTitleColor,
            ),

          ),
        ),
        isTrailingIconVisible
            ? GestureDetector(
          onTap: onTrailingIconTapAction,
          child: SizedBox(
            height: iconHeight,
            width: iconWidth,
            child: trailingIcon,
          ),
        )
            : SizedBox(width: iconWidth, height: iconHeight),
      ],
    ).paddingOnly(top: 10, bottom: 10, left: 8, right: 8),
  );
}
