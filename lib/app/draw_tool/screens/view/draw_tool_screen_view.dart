import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/draw_tool/screens/controller/draw_tool_screen_controller.dart';
import 'package:flutter_drawing_board/flutter_drawing_board.dart';

class DrawToolScreenView extends GetView<DrawToolScreenController> {
  const DrawToolScreenView({super.key});

  Widget _buildColorButton(Color color, DrawToolScreenController controller) {
    return Obx(() => GestureDetector(
      onTap: () {
        controller.selectedColor.value = color;
        controller.changePenColor(color);
      },
      child: Container(
        margin: const EdgeInsets.all(8),
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: controller.selectedColor.value == color ? Colors.white : Colors.black,
            width: 2,
          ),
        ),
      ),
    ));
  }

  Widget _buildToolBar(DrawToolScreenController controller) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            tooltip: 'Pen',
            icon: const Icon(Icons.brush),
            onPressed: () => controller.setToFreeHandPen(),
          ),
          IconButton(
            tooltip: 'Straight line',
            icon: const Icon(Icons.shape_line),
            onPressed: () => controller.setToStraightLine(),
          ),
          IconButton(
            tooltip: 'Eraser',
            icon: const Icon(Icons.remove),
            onPressed: () => controller.setToEraser(),
          ),
          IconButton(
            tooltip: 'Undo',
            icon: const Icon(Icons.undo),
            onPressed: () => controller.drawingController.undo(),
          ),
          IconButton(
            tooltip: 'Redo',
            icon: const Icon(Icons.redo),
            onPressed: () => controller.drawingController.redo(),
          ),
          IconButton(
            tooltip: 'Clear',
            icon: const Icon(Icons.delete),
            onPressed: () => controller.drawingController.clear(),
          ),
          IconButton(
            tooltip: 'Triangle',
            icon: const Icon(FontAwesomeIcons.triangleCircleSquare),
            onPressed: () => controller.setToTriangle(),
          ),
          IconButton(
            tooltip: 'Dotted Line',
            icon: const Icon(Icons.linear_scale_outlined),
            onPressed: () => controller.setToDottedLine(),
          ),
        ],
      ),
    );

  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DrawToolScreenController>(
      init: DrawToolScreenController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppColor.appBackgroundColor,
          body: Column(
            children: [
              SizedBox(height: screenUtils.height(context: context) / 3.5),

              // Custom toolbar
              _buildToolBar(controller),

              // Color Picker
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildColorButton(Colors.red, controller),
                  _buildColorButton(Colors.green, controller),
                  _buildColorButton(Colors.blue, controller),
                  _buildColorButton(Colors.black, controller),
                ],
              ),

              // Pen width slider
              Obx(() => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    const Text('Stroke'),
                    Expanded(
                      child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: controller.selectedColor.value,
                          inactiveTrackColor: Colors.grey.shade300,
                          thumbColor: controller.selectedColor.value,
                          overlayColor: controller.selectedColor.value.withOpacity(0.2),
                          trackHeight: 4.0,
                        ),
                        child: Slider(
                          min: 1,
                          max: 10,
                          divisions: 9,
                          value: controller.sliderValue.value,
                          onChanged: (value) {
                            controller.sliderValue.value = value;
                            controller.changePenWidth(value);
                          },
                        ),
                      ),
                    ),
                    Text('${controller.sliderValue.value.toStringAsFixed(1)}'),
                  ],
                ),
              )),


              // Drawing board area
              Expanded(
                child: Stack(
                  children: [
                    Container(
                      height: 400,
                      width: 400,
                      color: Colors.black,
                    ),
                    DrawingBoard(
                      controller: controller.drawingController,
                      background: Center(
                        heightFactor: 1.35,
                        widthFactor: 1.25,
                        child: Container(
                          color: Colors.white,
                          height: 300,
                          width: 300,
                          child: appNetworkImageWidget(
                            imageUrl:
                            "https://i.pinimg.com/736x/90/17/8d/90178dd645ee48a0f0cb2e0df4780a11.jpg",
                            context: context,
                            imageWidth: 100,
                            imageHeight: 100,
                          ),
                        ),
                      ),
                      showDefaultActions: false,
                      showDefaultTools: false,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}


