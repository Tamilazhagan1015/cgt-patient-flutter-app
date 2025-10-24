import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

Widget treatmentCardDetailsRichTextWidget({
  required String title,
  required String body,
  required BuildContext context,
}) {
  return SizedBox(
    // color: Colors.green,
    width: screenUtils.width(context: context) / 1.99 ,
    child: RichText(
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        text: title,
        // text: ,
        style: TextStyle(
          color: AppColor.primaryTextColor,
          fontSize: 13,
          fontFamily: AppFonts.primaryFont,
          fontWeight: FontWeight.bold,
        ),
        children: [ 
          TextSpan(
            text: body,
            // text:
            style: TextStyle(
              color: AppColor.secondaryTextColor.withValues(alpha: 0.8),
              fontSize: 13.5,
              fontFamily: AppFonts.primaryFont,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
    ),
  );
}