import 'package:calendar_view/calendar_view.dart';
import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:intl/intl.dart';

import '../controller/staff_calendar_2_controller.dart';

class StaffCalendar2View extends GetView<StaffCalendar2Controller> {
  const StaffCalendar2View({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeRight,
      ]);
    });

    return GetBuilder<StaffCalendar2Controller>(
      init: StaffCalendar2Controller(),
      builder: (staffCalendar2Controller) {
        return Scaffold(
          backgroundColor: Colors.grey.shade100,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 1,
            titleSpacing: 16,
            leading: IconButton(
              icon: const Icon(Icons.menu_rounded),
              onPressed: () {},
            ),
            title: const Text(
              "CGT Team Schedule",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(FontAwesomeIcons.magnifyingGlass),
                onPressed: () {},
              ),
              const SizedBox(width: 12),
              const CircleAvatar(radius: 18),
              const SizedBox(width: 8),
              const Text(
                "George Thomas",
                style: TextStyle(fontSize: 17),
              ),
              const SizedBox(width: 16),
            ],
          ),
          body: Column(
            children: [],
          ),
        );
      },
    );
  }

  Widget _eventTileBuilder(
    DateTime date,
    List<CalendarEventData<Event>> events,
    Rect boundary,
    DateTime start,
    DateTime end,
  ) {
    final event = events.first;

    return Positioned(
      top: boundary.top,
      left: boundary.left,
      right: boundary.right,
      height: boundary.height,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade400, Colors.blue.shade700],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(8),
        child: Text(
          event.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
