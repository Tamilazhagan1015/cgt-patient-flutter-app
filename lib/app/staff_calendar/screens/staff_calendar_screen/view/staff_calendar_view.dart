import 'package:calendar_view/calendar_view.dart';
import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:intl/intl.dart';
import '../controller/staff_calendar_controller.dart';

class StaffCalendarView extends GetView<StaffCalendarController> {
  const StaffCalendarView({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeRight,
      ]);
    });

    return GetBuilder<StaffCalendarController>(
      init: StaffCalendarController(),
      builder: (staffCalendarController) {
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
            children: [
              SizedBox(height: screenUtils.height(context: context) / 35),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: AppColor.appBackgroundColor,
                        borderRadius: BorderRadius.circular(7),
                        boxShadow: [
                          BoxShadow(
                            color: AppColor.appSecondaryBackgroundColor.withValues(alpha: 0.3),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Icon(Icons.arrow_back_rounded),
                    ),
                    onTap: () {
                      staffCalendarController.scrollController.animateTo(
                        staffCalendarController.scrollController.offset - 400,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.ease,
                      );
                    },
                  ),
                  GestureDetector(
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: AppColor.appBackgroundColor,
                        borderRadius: BorderRadius.circular(7),
                        boxShadow: [
                          BoxShadow(
                            color: AppColor.appSecondaryBackgroundColor.withValues(alpha: 0.3),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Icon(Icons.arrow_forward_rounded),
                    ),
                    onTap: () {
                      staffCalendarController.scrollController.animateTo(
                        staffCalendarController.scrollController.offset + 400,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.ease,
                      );
                    },
                  ),
                ],
              ).paddingSymmetric(horizontal: screenUtils.width(context: context) / 60),
              if (controller.selectedMember != null)
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    controller: staffCalendarController.scrollController,
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(
                          staffCalendarController.teamMembers.length, (index) {
                        final day = DateTime(2025, 5, 22);
                        return Container(
                          margin: const EdgeInsets.only(right: 20),
                          width: MediaQuery.of(context).size.width / 3.3,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(25),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: DayView<Event>(
                              onPageChange: (date, page) {

                              },
                              onEventTap: (events, date) {
                                debugPrint("Card $events tapped");
                              },
                              initialDay: day,
                              controller: staffCalendarController
                                  .teamMembers[index].eventController,
                              heightPerMinute: 1.5,
                              showLiveTimeLineInAllDays: true,
                              eventTileBuilder: _eventTileBuilder,
                              showVerticalLine: true,
                              timeLineWidth: 60,
                              startHour: 6,
                              endHour: 20,
                              minDay: day,
                              maxDay: day,
                              dayTitleBuilder: (date) {
                                return Container(
                                  margin: const EdgeInsets.only(
                                      left: 10, right: 10, top: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.withAlpha(20),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        staffCalendarController
                                            .teamMembers[index].name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      Text(
                                        DateFormat('MMM d, yyyy').format(date),
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ).paddingSymmetric(
                                      horizontal: 20, vertical: 20),
                                );
                              },
                            ),
                          ),
                        );
                      }),
                    ).paddingSymmetric(horizontal: 20, vertical: 20),
                  ),
                ),
            ],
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

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: Colors.blue,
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
    );
  }
}

/*class StaffCalendarView extends GetView<StaffCalendarController> {
  const StaffCalendarView({super.key});

  @override
  Widget build(BuildContext context) {
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   SystemChrome.setPreferredOrientations([
    //     DeviceOrientation.landscapeRight,
    //   ]);
    // });

    return GetBuilder<StaffCalendarController>(
      init: StaffCalendarController(),
      builder: (staffCalendarController) {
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
            children: [
              SizedBox(height: screenUtils.height(context: context) / 35),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: AppColor.appBackgroundColor,
                        borderRadius: BorderRadius.circular(7),
                        boxShadow: [
                          BoxShadow(
                            color: AppColor.appSecondaryBackgroundColor.withValues(alpha: 0.3),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Icon(Icons.arrow_back_rounded),
                    ),
                    onTap: () {
                      staffCalendarController.scrollController.animateTo(
                        staffCalendarController.scrollController.offset - 400,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.ease,
                      );
                    },
                  ),
                  GestureDetector(
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: AppColor.appBackgroundColor,
                        borderRadius: BorderRadius.circular(7),
                        boxShadow: [
                          BoxShadow(
                            color: AppColor.appSecondaryBackgroundColor.withValues(alpha: 0.3),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Icon(Icons.arrow_forward_rounded),
                    ),
                    onTap: () {
                      staffCalendarController.scrollController.animateTo(
                        staffCalendarController.scrollController.offset + 400,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.ease,
                      );
                    },
                  ),
                ],
              ).paddingSymmetric(horizontal: screenUtils.width(context: context) / 60),
              if (controller.selectedMember != null)
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    controller: staffCalendarController.scrollController,
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(
                          staffCalendarController.teamMembers.length, (index) {
                        final day = DateTime(2025, 5, 22);
                        return Container(
                          margin: const EdgeInsets.only(right: 20),
                          width: MediaQuery.of(context).size.width / 3.3,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(25),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: DayView<Event>(
                              onPageChange: (date, page) {

                              },
                              onEventTap: (events, date) {
                                debugPrint("Card $events tapped");
                              },
                              initialDay: day,
                              controller: staffCalendarController
                                  .teamMembers[index].eventController,
                              heightPerMinute: 1.5,
                              showLiveTimeLineInAllDays: true,
                              eventTileBuilder: _eventTileBuilder,
                              showVerticalLine: true,
                              timeLineWidth: 60,
                              startHour: 6,
                              endHour: 20,
                              minDay: day,
                              maxDay: day,
                              dayTitleBuilder: (date) {
                                return Container(
                                  margin: const EdgeInsets.only(
                                      left: 10, right: 10, top: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.withAlpha(20),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        staffCalendarController
                                            .teamMembers[index].name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      Text(
                                        DateFormat('MMM d, yyyy').format(date),
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ).paddingSymmetric(
                                      horizontal: 20, vertical: 20),
                                );
                              },
                            ),
                          ),
                        );
                      }),
                    ).paddingSymmetric(horizontal: 20, vertical: 20),
                  ),
                ),
            ],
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
          color: Colors.blue,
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
}*/
