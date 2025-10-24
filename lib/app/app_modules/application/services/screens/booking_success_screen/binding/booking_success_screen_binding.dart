import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class BookingSuccessScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BookingSuccessScreenController>(() {
      return BookingSuccessScreenController();
    });
  }
}

