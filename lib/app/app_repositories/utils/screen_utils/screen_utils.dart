import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

var screenUtils = ScreenUtils.screenUtils;

class ScreenUtils {
  ScreenUtils._();

  static final ScreenUtils screenUtils = ScreenUtils._();

  // Screen Height
  double height({required BuildContext context}) {
    double height = MediaQuery.of(context).size.height;
    return height;
  }

  // Screen Width
  double width({required BuildContext context}) {
    double width = MediaQuery.of(context).size.width;
    return width;
  }

  // To Find Tablet
  bool isTablet(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    var tablet = (screenWidth > 600 || screenHeight > 600);
    return tablet;
  }
}
