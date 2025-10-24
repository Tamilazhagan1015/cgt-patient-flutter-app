import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

Future<dynamic> appLogoutConfirmationDialogWidget({
  required BuildContext context,
  String? content,
  required void Function()? yesButtonTapAction,
  void Function()? noButtonTapAction,
  String? title,
  String yesBtnName = AppStrings.yes,
  String noBtnName = AppStrings.no,
  double alertTextSize = 16.0,
  double titleTextSize = 14.0,
  double noButtonTextSize = 13.0,
  double yesButtonTextSize = 13.0,
  bool showDismissIcon = false,
}) {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: AppColor.appBackgroundColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title ?? AppStrings.alert,
                textAlign: TextAlign.center,
                style: TextStyle(
                  letterSpacing: 1,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppFonts.primaryFont,
                  fontSize: MediaQuery.textScalerOf(context).scale(alertTextSize),
                ),
              ),
            ),
            if (showDismissIcon)
              GestureDetector(
                onTap: () => Get.back(),
                child: const Icon(
                  Icons.close, 
                  size: 24, 
                  color: AppColor.primaryTextColor
                ),
              ),
          ],
        ),
        content: content != null && content.isNotEmpty
            ? Text(
                content,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.normal,
                  fontFamily: AppFonts.primaryFont,
                  fontSize:
                      MediaQuery.textScalerOf(context).scale(titleTextSize),
                ),
              )
            : null,
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                height: screenUtils.height(context: context) / 28,
                width: 100,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColor.appBackgroundColor,
                    foregroundColor: AppColor.appBackgroundColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(55),
                    ),
                    side: const BorderSide(color: AppColor.primaryColor),
                  ),
                  onPressed: noButtonTapAction ?? () => Get.back(),
                  child: Text(
                    noBtnName,
                    textScaler: TextScaler.linear(0.8),
                    style: TextStyle(
                      letterSpacing: 0.5,
                      color: AppColor.primaryTextColor,
                      fontWeight: FontWeight.bold,
                      fontFamily: AppFonts.primaryFont,
                      fontSize: MediaQuery.textScalerOf(context)
                          .scale(noButtonTextSize),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: screenUtils.height(context: context) / 28,
                width: 100,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primaryColor,
                    foregroundColor: AppColor.primaryTextColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(55),
                    ),
                  ),
                  onPressed: yesButtonTapAction,
                  child: Text(
                    yesBtnName,
                    style: TextStyle(
                      letterSpacing: 0,
                      fontWeight: FontWeight.bold,
                      fontFamily: AppFonts.primaryFont,
                      fontSize: MediaQuery.textScalerOf(context)
                          .scale(yesButtonTextSize),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}
// import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

// Future<dynamic> appLogoutConfirmationDialogWidget({
//   required BuildContext context,
//   String? content,
//   required void Function()? yesButtonTapAction,
//     void Function()? noButtonTapAction,
//   String? title,
//   String yesBtnName = AppStrings.yes,
//   String noBtnName = AppStrings.no,
//   double alertTextSize = 16.0,
//   double titleTextSize = 14.0,
//   double noButtonTextSize = 13.0,
//   double yesButtonTextSize = 13.0,
//   bool showDismissIcon = false,
// }) {
//   return showDialog(
//     context: context,
//     builder: (context) {
//       return AlertDialog(
//         backgroundColor: AppColor.appBackgroundColor,
//         title: Column(
//           children: [
//              if (showDismissIcon)
//               Align(
//                 alignment: Alignment.topRight,
//                 child: GestureDetector(
//                   onTap: () => Get.back(),
//                   child: const Icon(Icons.close, size: 20, color: AppColor.primaryTextColor),
//                 ),
//               ),
//             Text(
//               title ?? AppStrings.alert,
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 letterSpacing: 1,
//                 fontWeight: FontWeight.bold,
//                 fontFamily: AppFonts.primaryFont,
//                 fontSize: MediaQuery.textScalerOf(context).scale(alertTextSize),
//               ),
//             ),
//           ],
//         ),
//         content: content != null && content.isNotEmpty
//             ? Text(
//                 content,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontWeight: FontWeight.normal,
//                   fontFamily: AppFonts.primaryFont,
//                   fontSize:
//                       MediaQuery.textScalerOf(context).scale(titleTextSize),
//                 ),
//               )
//             : null,
//         actions: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               SizedBox(
//                 height: screenUtils.height(context: context) / 28,
//                 width: 100,
//                 child: OutlinedButton(
//                   style: OutlinedButton.styleFrom(
//                     backgroundColor: AppColor.appBackgroundColor,
//                     foregroundColor: AppColor.appBackgroundColor,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(55),
//                     ),
//                     side: const BorderSide(color: AppColor.primaryColor),
//                   ),
//                   onPressed: noButtonTapAction ?? () => Get.back(),
//                   child: Text(
//                     noBtnName,
//                     textScaler: TextScaler.linear(0.8),
//                     style: TextStyle(
//                       letterSpacing: 0.5,
//                       color: AppColor.primaryTextColor,
//                       fontWeight: FontWeight.bold,
//                       fontFamily: AppFonts.primaryFont,
//                       fontSize: MediaQuery.textScalerOf(context)
//                           .scale(noButtonTextSize),
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 height: screenUtils.height(context: context) / 28,
//                 width: 100,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColor.primaryColor,
//                     foregroundColor: AppColor.primaryTextColor,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(55),
//                     ),
//                   ),
//                   onPressed: yesButtonTapAction,
//                   child: Text(
//                     yesBtnName,
//                     style: TextStyle(
//                       letterSpacing: 0,
//                       fontWeight: FontWeight.bold,
//                       fontFamily: AppFonts.primaryFont,
//                       fontSize: MediaQuery.textScalerOf(context)
//                           .scale(yesButtonTextSize),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       );
//     },
//   );
// }
