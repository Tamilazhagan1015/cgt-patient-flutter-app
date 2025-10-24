import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:intl/intl.dart';

class CalenderScreenView extends GetView<CalenderScreenController> {
  const CalenderScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CalenderScreenController>(
        init: CalenderScreenController(),
        builder: (calenderScreenController) {
          debugPrint(
              "DateNTime: ${DateTime.now().add(Duration(days: calenderScreenController.availableInDays())).toString()}");
          return Stack(
            children: [
              Scaffold(
                backgroundColor: AppColor.appBackgroundColor,
                body: Column(
                  children: [
                    SizedBox(height: screenUtils.height(context: context) / 20),
                    appAppbarWidget(
                      isTrailingIconVisible: false,
                      context: context,
                      screenTitle: AppStrings.dateAndTime,
                      onBackIconTapAction: () {
                        calenderScreenController.backIconTapAction();
                      },
                    ),
                    Obx(
                      () {
                        return TableCalendar(
                          daysOfWeekHeight: 40,
                          rowHeight: 50,
                          firstDay: DateTime.now(),
                          lastDay: DateTime.now().add(Duration(
                              days:
                                  calenderScreenController.availableInDays())),
                          weekendDays: [DateTime.saturday, DateTime.sunday],
                          focusedDay:
                              calenderScreenController.selectedDate.value,
                          selectedDayPredicate: (day) => isSameDay(
                              calenderScreenController.selectedDate.value, day),
                          onDaySelected: (selectedDay, focusedDay) {
                            if (controller.availableDatesList.any(
                                (availableDay) =>
                                    availableDay.year == selectedDay.year &&
                                    availableDay.month == selectedDay.month &&
                                    availableDay.day == selectedDay.day)) {
                              controller.updateSelectedDate(date: selectedDay);
                            }
                          },

                          // onDaySelected: (selectedDay, focusedDay) {
                          //   if (selectedDay.isAfter(DateTime.now()
                          //           .subtract(Duration(days: 1))) &&
                          //       selectedDay.isBefore(DateTime.now().add(
                          //           Duration(
                          //               days: (calenderScreenController
                          //                       .availableInDays()) +
                          //                   1))) && // Within 90 days
                          //       selectedDay.weekday != DateTime.saturday &&
                          //       selectedDay.weekday != DateTime.sunday) {
                          //     calenderScreenController.updateSelectedDate(
                          //         date: selectedDay);
                          //   }
                          // },
                          // enabledDayPredicate: (day) {
                          //   return day.isAfter(DateTime.now()
                          //           .subtract(Duration(days: 1))) &&
                          //       day.isBefore(DateTime.now().add(Duration(
                          //           days: (calenderScreenController
                          //                       .availableInAdvance.value *
                          //                   30) +
                          //               1))) && // Allow only within 90 days
                          //       day.weekday != DateTime.saturday &&
                          //       day.weekday != DateTime.sunday;
                          // },
                          enabledDayPredicate: (day) {
                            // Only enable days returned by API
                            return controller.availableDatesList.any(
                                (availableDay) =>
                                    availableDay.year == day.year &&
                                    availableDay.month == day.month &&
                                    availableDay.day == day.day);
                          },

                          calendarFormat: CalendarFormat.month,
                          calendarStyle: CalendarStyle(
                            isTodayHighlighted: false,
                            todayDecoration: BoxDecoration(
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(10),
                                right: Radius.circular(10),
                              ),
                              border: Border.all(color: AppColor.primaryColor),
                            ),
                            selectedDecoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: AppColor.primaryColor,
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(10),
                                right: Radius.circular(10),
                              ),
                              // border: Border.all(color: AppColor.primaryColor),
                            ),
                            disabledDecoration: BoxDecoration(
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(10),
                                right: Radius.circular(10),
                              ),
                              // color: AppColor.secondaryColor.withValues(alpha: 0.35), // your custom background color
                              // border: Border.all(
                              //   color:
                              //       AppColor.primaryColor, // your custom border color
                              //   width: 1.5,
                              // ),
                            ),
                            todayTextStyle:
                                TextStyle(color: AppColor.primaryTextColor),
                            selectedTextStyle:
                                TextStyle(color: AppColor.primaryTextColor),
                            disabledTextStyle:
                                TextStyle(color: AppColor.secondaryTextColor),
                          ),
                          headerStyle: HeaderStyle(
                            titleCentered: true,
                            formatButtonVisible: false,
                            titleTextStyle: TextStyle(
                                color: AppColor.primaryTextColor,
                                fontSize: 22,
                                fontWeight: FontWeight.bold),
                            titleTextFormatter: (date, locale) =>
                                DateFormat.MMMM(locale)
                                    .format(date), // Show only month name
                          ),
                        );
                      },
                    ),
                    Expanded(
                      child: calenderScreenController.timeSlots.values
                              .every((list) => list.isEmpty)
                          ? Center(
                              child: appTextWidget(
                                context: context,
                                text: AppStrings.noSlotsAvailable,
                                textSize: 20,
                                fontWeight: FontWeight.bold,
                                textColor: AppColor.secondaryTextColor
                                    .withValues(alpha: 0.6),
                              ),
                            )
                          : ListView(
                              physics: BouncingScrollPhysics(),
                              padding: EdgeInsets.only(
                                top: screenUtils.height(context: context) / 30,
                                left: screenUtils.width(context: context) / 22,
                                right: screenUtils.width(context: context) / 22,
                              ),
                              children: List.generate(
                                calenderScreenController.timeSlots.length,
                                (outerIndex) {
                                  String sectionTitle = calenderScreenController
                                      .timeSlots.keys
                                      .elementAt(outerIndex);
                                  List<String> times = calenderScreenController
                                      .timeSlots[sectionTitle]!;

                                  if (times.isEmpty) return SizedBox.shrink();

                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      appTextWidget(
                                        context: context,
                                        text: sectionTitle,
                                        fontWeight: FontWeight.bold,
                                        textSize: 16,
                                      ),
                                      SizedBox(
                                          height: screenUtils.height(
                                                  context: context) /
                                              35),
                                      Wrap(
                                        spacing: 10,
                                        runSpacing: 15,
                                        children: List.generate(
                                          times.length,
                                          (innerIndex) {
                                            String time = times[innerIndex];
                                            return GestureDetector(
                                              onTap: () {
                                                calenderScreenController
                                                    .selectTime(
                                                        section: sectionTitle,
                                                        index: innerIndex);
                                                debugPrint("Time: $time");
                                                calenderScreenController
                                                    .timeWithAmPm.value = time;

                                                DateFormat inputFormat =
                                                    DateFormat("hh:mm a");
                                                DateFormat outputFormat =
                                                    DateFormat("HH:mm:ss");
                                                DateTime dateTime =
                                                    inputFormat.parse(time);
                                                String time24Hour = outputFormat
                                                    .format(dateTime);
                                                debugPrint(
                                                    "Selected Timeee: $time24Hour");
                                                calenderScreenController
                                                    .selectedTimeFromCalenderScreen
                                                    .value = time24Hour;
                                                calenderScreenController
                                                    .update();
                                              },
                                              child: IntrinsicWidth(
                                                child: Container(
                                                  width: 100,
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 14,
                                                      horizontal: 12),
                                                  decoration: BoxDecoration(
                                                    color: (calenderScreenController
                                                                    .selectedSection
                                                                    .value ==
                                                                sectionTitle &&
                                                            calenderScreenController
                                                                    .selectedTimeIndex
                                                                    .value ==
                                                                innerIndex)
                                                        ? AppColor.primaryColor
                                                        : AppColor
                                                            .appSecondaryBackgroundColor
                                                            .withAlpha(8),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: Center(
                                                    child: appTextWidget(
                                                      context: context,
                                                      text: time,
                                                      textSize: 11,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      SizedBox(
                                          height: screenUtils.height(
                                                  context: context) /
                                              20),
                                    ],
                                  );
                                },
                              ),
                            ),
                    ),
                  ],
                ),
                bottomNavigationBar: Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Container(
                    width: screenUtils.width(context: context),
                    height: isIOS
                        ? screenUtils.height(context: context) / 11.5
                        : screenUtils.height(context: context) / 13,
                    padding: EdgeInsets.only(
                      left: screenUtils.width(context: context) / 20,
                      right: screenUtils.width(context: context) / 20,
                      top: screenUtils.width(context: context) / 90,
                      bottom: isIOS
                          ? screenUtils.width(context: context) / 18
                          : screenUtils.width(context: context) / 30,
                    ),
                    child: appElevatedButtonWidget(
                      borderRadius: 5,
                      onPressed: () {
                        calenderScreenController.nextButtonTapAction(
                            context: context);
                      },
                      context: context,
                      children: [
                        appTextWidget(context: context, text: AppStrings.next)
                      ],
                      textColor: AppColor.primaryTextColor,
                    ),
                  ),
                ),
              ),
              if (appLoadingController.isLoading.value) appLoaderWidget(),
            ],
          );
        });
  }
}
