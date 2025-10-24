import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

Widget appAuthenticationRichTextWidget({
  required BuildContext context,
  required String title,
  required String buttonName,
  required void Function() onTap,
}) {
  return RichText(
    text: TextSpan(
      text: title,
      style: TextStyle(
        fontFamily: AppFonts.secondaryFont,
        color: AppColor.primaryTextColor.withValues(alpha: 0.5),
        fontWeight: FontWeight.normal,
        letterSpacing: 0,
        fontSize: MediaQuery.textScalerOf(context)
            .scale(11.5), // Scales with user settings
      ),
      children: [
        TextSpan(
          text: buttonName,
          style: TextStyle(
            fontFamily: AppFonts.secondaryFont,
            color: AppColor.primaryTextColor,
            fontWeight: FontWeight.bold,
            letterSpacing: 0,
            fontSize: MediaQuery.textScalerOf(context)
                .scale(12.5), // Scales with user settings
          ),
          recognizer: TapGestureRecognizer()..onTap = onTap,
        ),
      ],
    ),
  );
}