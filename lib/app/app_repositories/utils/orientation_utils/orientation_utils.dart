import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

var orientation = OrientationUtils.orientationUtils;

class OrientationUtils {
  OrientationUtils._();

  static final OrientationUtils orientationUtils = OrientationUtils._();

  // Portrait
  bool isPortrait(BuildContext context) {
    var portrait = MediaQuery.of(context).orientation == Orientation.portrait;
    return portrait;
  }

  // Landscape
  bool isLandscape(BuildContext context) {
    var landscape = MediaQuery.of(context).orientation == Orientation.landscape;
    return landscape;
  }
}
