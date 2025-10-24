import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

Widget appTextWidget({
  required BuildContext context,
  required String text,
  String fontFamily = AppFonts.primaryFont,
  Color textColor = AppColor.primaryTextColor,
  FontWeight fontWeight = FontWeight.w100,
  double? letterSpacing = 0,
  int? maxLines,
  TextOverflow textOverflow = TextOverflow.visible,
  double textSize = 15.0,
  TextAlign? textAlign = TextAlign.center,
  bool isUnderlined = false,
  double? wordSpacing,
  Color underlineColor = AppColor.primaryTextColor,
  double underlineThickness = 1,
  List<TextSpan>? textSpans, // Allow multiple styles
}) {
    final textScaler = MediaQuery.textScalerOf(context);

  // Detect system scale (1.0 = default)
  final scaleFactor = MediaQuery.of(context).textScaleFactor;

  // Custom adjustment: add +2 if larger, -2 if smaller
  double adjustedFontSize = textScaler.scale(textSize);
  if (scaleFactor > 1.0) {
    adjustedFontSize += 2;
  } else if (scaleFactor < 1.0) {
    adjustedFontSize -= 2;
  }
  return RichText(
    textAlign: textAlign ?? TextAlign.center,
    overflow: textOverflow,
    maxLines: maxLines,
    text: TextSpan(
      children: textSpans ??
          [
            TextSpan(
              text: text,
              style: TextStyle(
                wordSpacing: wordSpacing,
                fontFamily: fontFamily,
                color: textColor,
                fontWeight: fontWeight,
                decorationThickness: underlineThickness,
                decoration: isUnderlined
                    ? TextDecoration.underline
                    : TextDecoration.none,
                decorationColor: underlineColor,
                letterSpacing: letterSpacing,
                // fontSize: adjustedFontSize,
                fontSize: MediaQuery.textScalerOf(context).scale(textSize),
              ),
            ),
          ],
    ),
  );
}

class AppFontSize {
  AppFontSize._();

  static final AppFontSize shared = AppFontSize._();

  double appFontSize({
    required BuildContext context,
  }) {
    var deviceFontSize = MediaQuery.textScalerOf(context).scale(1);

    switch (deviceFontSize) {
      case 0.8235294117647058:
        debugPrint("App Font Size is 15");
        break;
      case 0.8823529411764706:
        debugPrint("App Font Size is 16");
        break;
      case 0.9411764705882353:
        debugPrint("App Font Size is 17");
        break;
      case 1.0:
        debugPrint("App Font Size is 18");
        break;
      case 1.1176470588235294:
        debugPrint("App Font Size is 19");
        break;
      case 1.2352941176470589:
        debugPrint("App Font Size is 20");
        break;
      case 1.3529411764705883:
        debugPrint("App Font Size is 15");
        break;
    }
    return deviceFontSize;
  }
}

// Widget appTextWidget({
//   required BuildContext context,
//   required String text,
//   String fontFamily = AppFonts.primaryFont,
//   Color textColor = AppColor.primaryTextColor,
//   FontWeight fontWeight = FontWeight.w100,
//   double? letterSpacing = 0,
//   TextOverflow textOverflow = TextOverflow.visible,
//   double textSize = 15.0,
//   TextAlign? textAlign = TextAlign.center,
//   bool isUnderlined = false,
//   Color underlineColor = AppColor.primaryColor,
//   double underlineThickness = 1,
// }) {
//   return Text(
//     text,
//     textAlign: textAlign,
//     style: TextStyle(
//       overflow: textOverflow,
//       fontFamily: fontFamily,
//       color: textColor,
//       fontWeight: fontWeight,
//       decorationThickness: underlineThickness,
//       decorationColor: underlineColor,
//       decoration: isUnderlined ? TextDecoration.underline : TextDecoration.none,
//       letterSpacing: letterSpacing,
//       fontSize: MediaQuery.textScalerOf(context).scale(textSize), // Scales with user settings
//     ),
//   );
// }
