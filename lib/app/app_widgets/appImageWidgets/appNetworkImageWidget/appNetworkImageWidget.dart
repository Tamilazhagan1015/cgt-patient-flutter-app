import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:flutter/cupertino.dart';

Widget appNetworkImageWidget({
  required String imageUrl,
  required BuildContext context,
  double? imageHeight,
  double? imageWidth,
  double? errorWidgetContainerHeight,
  double? errorWidgetContainerWidth,
  BoxShape errorWidgetBoxShape = BoxShape.rectangle,
  BorderRadius? borderRadius,
  double? errorImageScale = 2,
  double scale = 1.0,
  BoxFit fit = BoxFit.cover,
}) {
  return CachedNetworkImage(
    imageUrl: imageUrl,
    fit: fit,
    height: imageHeight,
    width: imageWidth,
    progressIndicatorBuilder: (context, url, progress) {
      return Center(
        child: CupertinoActivityIndicator(
          color: AppColor.appSecondaryBackgroundColor,
        ),
      );
    },
    errorWidget: (context, url, error) {
      return Container(
        height: errorWidgetContainerHeight,
        width: errorWidgetContainerWidth,
        decoration: BoxDecoration(
          shape: errorWidgetBoxShape,
          borderRadius: errorWidgetBoxShape == BoxShape.rectangle ? borderRadius ?? BorderRadius.circular(8) : null,
          border: Border.all(
            width: 0.5,
            color: AppColor.appSecondaryBackgroundColor,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Image.asset(
          AppIcons.userNameIcon,
          scale: errorImageScale,
        ),
      );
    },
  );
}
