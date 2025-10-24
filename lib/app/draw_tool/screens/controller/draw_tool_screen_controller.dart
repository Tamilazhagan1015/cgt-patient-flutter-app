import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:flutter_drawing_board/flutter_drawing_board.dart';
import 'package:flutter_drawing_board/paint_contents.dart';
import 'package:flutter_drawing_board/paint_extension.dart';

class DrawToolScreenController extends GetxController {
  late DrawingController drawingController;
  RxDouble penWidth = 3.0.obs;
  Rx<Color> penColor = Colors.black.obs;
    RxDouble sliderValue = 3.0.obs;
  Rx<Color> selectedColor = Colors.black.obs;

  @override
  void onInit() {
    super.onInit();
    drawingController = DrawingController();
    _applyStyle();
  }

  void changePenColor(Color color) {
    penColor.value = color;
    _applyStyle();
  }

  void changePenWidth(double width) {
    penWidth.value = width;
    _applyStyle();
  }

  void setToFreeHandPen() {
    drawingController.setPaintContent(
        SimpleLine()
    );
  }

  void setToStraightLine() {
    drawingController.setPaintContent(
      StraightLine()
    );
  }


  void setToTriangle() {
    drawingController.setPaintContent(
      // Triangle()
      FreehandDashedLine()
      //   DashedLine()
    );
  }

  void setToDottedLine() {
    drawingController.setPaintContent(
        DottedLine()
    );
  }

  void setToEraser() {
    drawingController.setPaintContent(
        Eraser()
    );
  }

  void _applyStyle() {
    drawingController.setStyle(
      color: penColor.value,
      strokeWidth: penWidth.value,
    );
  }

  @override
  void onClose() {
    drawingController.dispose();
    super.onClose();
  }
}

class DottedLine extends PaintContent {
  DottedLine();

  DottedLine.data({
    required this.startPoint,
    required this.endPoint,
    required Paint paint,
  }) : super.paint(paint);

  factory DottedLine.fromJson(Map<String, dynamic> data) {
    return DottedLine.data(
      startPoint: jsonToOffset(data['startPoint'] as Map<String, dynamic>),
      endPoint: jsonToOffset(data['endPoint'] as Map<String, dynamic>),
      paint: jsonToPaint(data['paint'] as Map<String, dynamic>),
    );
  }

  Offset startPoint = Offset.zero;
  Offset endPoint = Offset.zero;

  @override
  void startDraw(Offset startPoint) {
    this.startPoint = startPoint;
    this.endPoint = startPoint;
  }

  @override
  void drawing(Offset nowPoint) {
    endPoint = nowPoint;
  }

  @override
  void draw(Canvas canvas, Size size, bool deeper) {
    final double dotRadius = paint.strokeWidth / 2;
    final double gap = dotRadius * 2; // gap between dots

    final double totalDistance = (endPoint - startPoint).distance;
    final Offset direction = (endPoint - startPoint) / totalDistance;

    double currentDistance = 0;

    while (currentDistance < totalDistance) {
      final Offset dotCenter = startPoint + direction * currentDistance;
      canvas.drawCircle(dotCenter, dotRadius, paint);
      currentDistance += gap * 2; // move by dot+gap size
    }
  }

  @override
  DottedLine copy() => DottedLine();

  @override
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'startPoint': startPoint.toJson(),
      'endPoint': endPoint.toJson(),
      'paint': paint.toJson(),
    };
  }

  @override
  Map<String, dynamic> toContentJson() {
    // TODO: implement toContentJson
    throw UnimplementedError();
  }
}


/// Custom drawing of a triangle
class Triangle extends PaintContent {
  Triangle();

  Triangle.data({
    required this.startPoint,
    required this.A,
    required this.B,
    required this.C,
    required Paint paint,
  }) : super.paint(paint);

  factory Triangle.fromJson(Map<String, dynamic> data) {
    return Triangle.data(
      startPoint: jsonToOffset(data['startPoint'] as Map<String, dynamic>),
      A: jsonToOffset(data['A'] as Map<String, dynamic>),
      B: jsonToOffset(data['B'] as Map<String, dynamic>),
      C: jsonToOffset(data['C'] as Map<String, dynamic>),
      paint: jsonToPaint(data['paint'] as Map<String, dynamic>),
    );
  }

  Offset startPoint = Offset.zero;

  Offset A = Offset.zero;
  Offset B = Offset.zero;
  Offset C = Offset.zero;

  @override
  void startDraw(Offset startPoint) => this.startPoint = startPoint;

  @override
  void drawing(Offset nowPoint) {
    A = Offset(startPoint.dx + (nowPoint.dx - startPoint.dx) / 2, startPoint.dy);
    B = Offset(startPoint.dx, nowPoint.dy);
    C = nowPoint;
  }

  @override
  void draw(Canvas canvas, Size size, bool deeper) {
    final Path path = Path()
      ..moveTo(A.dx, A.dy)
      ..lineTo(B.dx, B.dy)
      ..lineTo(C.dx, C.dy)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  Triangle copy() => Triangle();

  @override
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'startPoint': startPoint.toJson(),
      'A': A.toJson(),
      'B': B.toJson(),
      'C': C.toJson(),
      'paint': paint.toJson(),
    };
  }

  @override
  Map<String, dynamic> toContentJson() {
    // TODO: implement toContentJson
    throw UnimplementedError();
  }
}

class DashedLine extends PaintContent {
  DashedLine();

  DashedLine.data({
    required this.startPoint,
    required this.endPoint,
    required Paint paint,
  }) : super.paint(paint);

  factory DashedLine.fromJson(Map<String, dynamic> data) {
    return DashedLine.data(
      startPoint: jsonToOffset(data['startPoint'] as Map<String, dynamic>),
      endPoint: jsonToOffset(data['endPoint'] as Map<String, dynamic>),
      paint: jsonToPaint(data['paint'] as Map<String, dynamic>),
    );
  }

  Offset startPoint = Offset.zero;
  Offset endPoint = Offset.zero;

  @override
  void startDraw(Offset startPoint) {
    this.startPoint = startPoint;
    this.endPoint = startPoint;
  }

  @override
  void drawing(Offset nowPoint) {
    endPoint = nowPoint;
  }

  @override
  void draw(Canvas canvas, Size size, bool deeper) {
    const double dashLength = 10.0;
    const double gapLength = 5.0;

    final totalDistance = (endPoint - startPoint).distance;
    final direction = (endPoint - startPoint) / totalDistance;

    double currentDistance = 0;

    while (currentDistance < totalDistance) {
      final Offset dashStart = startPoint + direction * currentDistance;
      final double remaining = totalDistance - currentDistance;
      final double effectiveDashLength = remaining < dashLength ? remaining : dashLength;
      final Offset dashEnd = dashStart + direction * effectiveDashLength;

      canvas.drawLine(dashStart, dashEnd, paint);
      currentDistance += dashLength + gapLength;
    }
  }

  @override
  DashedLine copy() => DashedLine();

  @override
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'startPoint': startPoint.toJson(),
      'endPoint': endPoint.toJson(),
      'paint': paint.toJson(),
    };
  }

  @override
  Map<String, dynamic> toContentJson() {
    // TODO: implement toContentJson
    throw UnimplementedError();
  }
}


class FreehandDashedLine extends PaintContent {
  FreehandDashedLine();

  FreehandDashedLine.data({
    required this.points,
    required Paint paint,
  }) : super.paint(paint);

  factory FreehandDashedLine.fromJson(Map<String, dynamic> data) {
    return FreehandDashedLine.data(
      points: (data['points'] as List)
          .map((e) => jsonToOffset(e as Map<String, dynamic>))
          .toList(),
      paint: jsonToPaint(data['paint'] as Map<String, dynamic>),
    );
  }

  List<Offset> points = [];

  @override
  void startDraw(Offset startPoint) {
    points = [startPoint];
  }

  @override
  void drawing(Offset nowPoint) {
    points.add(nowPoint);
  }

  @override
  void draw(Canvas canvas, Size size, bool deeper) {
    const double dashLength = 10.0;
    const double gapLength = 5.0;
    const double minSegmentLength = 0.5; // Skip tiny movements

    if (points.length < 2) return;

    for (int i = 0; i < points.length - 1; i++) {
      final p1 = points[i];
      final p2 = points[i + 1];

      final totalDistance = (p2 - p1).distance;
      if (totalDistance < minSegmentLength) continue;

      final direction = (p2 - p1) / totalDistance;
      double currentDistance = 0;

      while (currentDistance < totalDistance) {
        final double remaining = totalDistance - currentDistance;
        final double segmentLength = remaining < dashLength ? remaining : dashLength;

        final Offset start = p1 + direction * currentDistance;
        final Offset end = start + direction * segmentLength;

        canvas.drawLine(start, end, paint);

        currentDistance += dashLength + gapLength;
      }
    }
  }

  @override
  FreehandDashedLine copy() => FreehandDashedLine();

  @override
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'points': points.map((p) => p.toJson()).toList(),
      'paint': paint.toJson(),
    };
  }

  @override
  Map<String, dynamic> toContentJson() {
    // You can implement this based on your data model
    throw UnimplementedError();
  }
}

// class FreehandDashedLine extends PaintContent {
//   FreehandDashedLine();
//
//   FreehandDashedLine.data({
//     required this.points,
//     required Paint paint,
//   }) : super.paint(paint);
//
//   factory FreehandDashedLine.fromJson(Map<String, dynamic> data) {
//     return FreehandDashedLine.data(
//       points: (data['points'] as List)
//           .map((e) => jsonToOffset(e as Map<String, dynamic>))
//           .toList(),
//       paint: jsonToPaint(data['paint'] as Map<String, dynamic>),
//     );
//   }
//
//   List<Offset> points = [];
//
//   @override
//   void startDraw(Offset startPoint) {
//     points = [startPoint];
//   }
//
//   @override
//   void drawing(Offset nowPoint) {
//     points.add(nowPoint);
//   }
//
//   @override
//   void draw(Canvas canvas, Size size, bool deeper) {
//     const double dashLength = 10.0;
//     const double gapLength = 5.0;
//
//     if (points.length < 2) return;
//
//     for (int i = 0; i < points.length - 1; i++) {
//       final p1 = points[i];
//       final p2 = points[i + 1];
//
//       final totalDistance = (p2 - p1).distance;
//       final direction = (p2 - p1) / totalDistance;
//
//       double currentDistance = 0;
//
//       while (currentDistance < totalDistance) {
//         final double remaining = totalDistance - currentDistance;
//         final double segmentLength = remaining < dashLength ? remaining : dashLength;
//
//         final Offset start = p1 + direction * currentDistance;
//         final Offset end = start + direction * segmentLength;
//
//         canvas.drawLine(start, end, paint);
//
//         currentDistance += dashLength + gapLength;
//       }
//     }
//   }
//
//   @override
//   FreehandDashedLine copy() => FreehandDashedLine();
//
//   @override
//   Map<String, dynamic> toJson() {
//     return <String, dynamic>{
//       'points': points.map((p) => p.toJson()).toList(),
//       'paint': paint.toJson(),
//     };
//   }
//
//   @override
//   Map<String, dynamic> toContentJson() {
//     // TODO: implement toContentJson
//     throw UnimplementedError();
//   }
// }
