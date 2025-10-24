import 'dart:ui';

import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

Widget appLoaderWidget({Color? backgroundColor}) {
  return Stack(
    children: [
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
        child: Container(
          color: backgroundColor ?? AppColor.primaryTextColor.withAlpha(0)),
          // color: AppColor.primaryTextColor.withValues(alpha: 0)),
      ),
      Center(
        child: Container(
          margin: EdgeInsets.only(top: Get.height/ 12),
         // color: Colors.green,
          child: CircularProgressIndicator(
            color: AppColor.loaderWidgetColor,
          ),
        ),
      ),
    ],
  );
}