/*
import 'package:calendar_view/calendar_view.dart';
import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class StaffMember {
  final String name;
  final EventController<Event> eventController;

  StaffMember({required this.name, required this.eventController});
}

class StaffCalendarController extends GetxController {
  final List<StaffMember> teamMembers = [];
  StaffMember? selectedMember;
  var scrollController = ScrollController();
  var calendarScrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    _loadTeamSchedules();
    if (teamMembers.isNotEmpty) {
      selectedMember = teamMembers.first;
    }
  }

  void _loadTeamSchedules() {
    final DateTime eventDate = DateTime(2025, 5, 22);

    teamMembers.addAll([
      StaffMember(
        name: 'George Thomas',
        eventController: EventController<Event>()
          ..addAll([
            CalendarEventData<Event>(
              date: eventDate,
              title: "Product Review Meeting",
              startTime: DateTime(2025, 5, 22, 9, 0),
              endTime: DateTime(2025, 5, 22, 10, 0),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Tech Sync – Mobile Team",
              startTime: DateTime(2025, 5, 22, 14, 0),
              endTime: DateTime(2025, 5, 22, 15, 0),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Design – Design Team",
              startTime: DateTime(2025, 5, 22, 14, 0),
              endTime: DateTime(2025, 5, 22, 17, 0),
            ),
          ]),
      ),
      StaffMember(
        name: 'Alice Johnson',
        eventController: EventController<Event>()
          ..addAll([
            CalendarEventData<Event>(
              date: eventDate,
              title: "Marketing Strategy Workshop",
              startTime: DateTime(2025, 5, 22, 11, 0),
              endTime: DateTime(2025, 5, 22, 12, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Customer Feedback Analysis",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Customer Analysis",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Customer Mindset Analysis",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Designer Mindset",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Developer Mindset",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
          ]),
      ),
      StaffMember(
        name: 'Daniel Kim',
        eventController: EventController<Event>()
          ..addAll([
            CalendarEventData<Event>(
              date: eventDate,
              title: "1-on-1 Performance Review",
              startTime: DateTime(2025, 5, 22, 13, 0),
              endTime: DateTime(2025, 5, 22, 13, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Team Retrospective",
              startTime: DateTime(2025, 5, 22, 17, 0),
              endTime: DateTime(2025, 5, 22, 18, 0),
            ),
          ]),
      ),
      StaffMember(
        name: 'Jessica',
        eventController: EventController<Event>()
          ..addAll([
            CalendarEventData<Event>(
              date: eventDate,
              title: "Product Review Meeting",
              startTime: DateTime(2025, 5, 22, 9, 0),
              endTime: DateTime(2025, 5, 22, 10, 0),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Tech Sync – Mobile Team",
              startTime: DateTime(2025, 5, 22, 14, 0),
              endTime: DateTime(2025, 5, 22, 15, 0),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Design – Design Team",
              startTime: DateTime(2025, 5, 22, 14, 0),
              endTime: DateTime(2025, 5, 22, 17, 0),
            ),
          ]),
      ),
      StaffMember(
        name: 'John Doe',
        eventController: EventController<Event>()
          ..addAll([
            CalendarEventData<Event>(
              date: eventDate,
              title: "Marketing Strategy Workshop",
              startTime: DateTime(2025, 5, 22, 11, 0),
              endTime: DateTime(2025, 5, 22, 12, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Customer Feedback Analysis",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Customer Analysis",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Customer Mindset Analysis",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
          ]),
      ),
      StaffMember(
        name: 'Mike Ross',
        eventController: EventController<Event>()
          ..addAll([
            CalendarEventData<Event>(
              date: eventDate,
              title: "1-on-1 Performance Review",
              startTime: DateTime(2025, 5, 22, 13, 0),
              endTime: DateTime(2025, 5, 22, 13, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Team Retrospective",
              startTime: DateTime(2025, 5, 22, 17, 0),
              endTime: DateTime(2025, 5, 22, 18, 0),
            ),
          ]),
      ),
      StaffMember(
        name: 'Robert DJ',
        eventController: EventController<Event>()
          ..addAll([
            CalendarEventData<Event>(
              date: eventDate,
              title: "Product Review Meeting",
              startTime: DateTime(2025, 5, 22, 9, 0),
              endTime: DateTime(2025, 5, 22, 10, 0),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Tech Sync – Mobile Team",
              startTime: DateTime(2025, 5, 22, 14, 0),
              endTime: DateTime(2025, 5, 22, 15, 0),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Design – Design Team",
              startTime: DateTime(2025, 5, 22, 14, 0),
              endTime: DateTime(2025, 5, 22, 17, 0),
            ),
          ]),
      ),
      StaffMember(
        name: 'Johnson',
        eventController: EventController<Event>()
          ..addAll([
            CalendarEventData<Event>(
              date: eventDate,
              title: "Marketing Strategy Workshop",
              startTime: DateTime(2025, 5, 22, 11, 0),
              endTime: DateTime(2025, 5, 22, 12, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Customer Feedback Analysis",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Customer Analysis",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Customer Mindset Analysis",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
          ]),
      ),
      StaffMember(
        name: 'Jackson',
        eventController: EventController<Event>()
          ..addAll([
            CalendarEventData<Event>(
              date: eventDate,
              title: "1-on-1 Performance Review",
              startTime: DateTime(2025, 5, 22, 13, 0),
              endTime: DateTime(2025, 5, 22, 13, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Team Retrospective",
              startTime: DateTime(2025, 5, 22, 17, 0),
              endTime: DateTime(2025, 5, 22, 18, 0),
            ),
          ]),
      ),
      StaffMember(
        name: 'Romeo Juliet',
        eventController: EventController<Event>()
          ..addAll([
            CalendarEventData<Event>(
              date: eventDate,
              title: "Product Review Meeting",
              startTime: DateTime(2025, 5, 22, 9, 0),
              endTime: DateTime(2025, 5, 22, 10, 0),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Tech Sync – Mobile Team",
              startTime: DateTime(2025, 5, 22, 14, 0),
              endTime: DateTime(2025, 5, 22, 15, 0),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Design – Design Team",
              startTime: DateTime(2025, 5, 22, 14, 0),
              endTime: DateTime(2025, 5, 22, 17, 0),
            ),
          ]),
      ),
      StaffMember(
        name: 'Kingston',
        eventController: EventController<Event>()
          ..addAll([
            CalendarEventData<Event>(
              date: eventDate,
              title: "Marketing Strategy Workshop",
              startTime: DateTime(2025, 5, 22, 11, 0),
              endTime: DateTime(2025, 5, 22, 12, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Customer Feedback Analysis",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Customer Analysis",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Customer Mindset Analysis",
              startTime: DateTime(2025, 5, 22, 15, 30),
              endTime: DateTime(2025, 5, 22, 16, 30),
            ),
          ]),
      ),
      StaffMember(
        name: 'Jack Sparrow',
        eventController: EventController<Event>()
          ..addAll([
            CalendarEventData<Event>(
              date: eventDate,
              title: "1-on-1 Performance Review",
              startTime: DateTime(2025, 5, 22, 13, 0),
              endTime: DateTime(2025, 5, 22, 13, 30),
            ),
            CalendarEventData<Event>(
              date: eventDate,
              title: "Team Retrospective",
              startTime: DateTime(2025, 5, 22, 17, 0),
              endTime: DateTime(2025, 5, 22, 18, 0),
            ),
          ]),
      ),
    ]);
  }

  void selectMember(StaffMember member) {
    selectedMember = member;
    update();
  }

  @override
  void onClose() {
    for (final member in teamMembers) {
      member.eventController.dispose();
    }
    super.onClose();
  }

}
*/

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:calendar_view/calendar_view.dart';

import '../../../../app_exports/app_exports.dart';

class StaffMember {
  final String name;
  final EventController<Event> eventController;

  StaffMember({required this.name, required this.eventController});
}

class StaffCalendarController extends GetxController {
  final List<StaffMember> teamMembers = [];
  StaffMember? selectedMember;

  /// Scroll controller for synchronizing vertical scroll in multiple DayViews
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    _loadTeamSchedules(); // load schedule and select default member
  }

  void _loadTeamSchedules() {
    final DateTime eventDate = DateTime(2025, 5, 22);

    teamMembers.addAll([
      StaffMember(
        name: 'George Thomas',
        eventController: EventController<Event>()..addAll([
          CalendarEventData<Event>(
            date: eventDate,
            title: "Product Review Meeting",
            startTime: DateTime(2025, 5, 22, 9, 0),
            endTime: DateTime(2025, 5, 22, 10, 0),
          ),
          CalendarEventData<Event>(
            date: eventDate,
            title: "Tech Sync – Mobile Team",
            startTime: DateTime(2025, 5, 22, 14, 0),
            endTime: DateTime(2025, 5, 22, 15, 0),
          ),
          CalendarEventData<Event>(
            date: eventDate,
            title: "Design – Design Team",
            startTime: DateTime(2025, 5, 22, 14, 0),
            endTime: DateTime(2025, 5, 22, 17, 0),
          ),
        ]),
      ),
      // Add other team members the same way...
      StaffMember(
        name: 'Alice Johnson',
        eventController: EventController<Event>()..addAll([
          CalendarEventData<Event>(
            date: eventDate,
            title: "Marketing Strategy Workshop",
            startTime: DateTime(2025, 5, 22, 11, 0),
            endTime: DateTime(2025, 5, 22, 12, 30),
          ),
          CalendarEventData<Event>(
            date: eventDate,
            title: "Customer Feedback Analysis",
            startTime: DateTime(2025, 5, 22, 15, 30),
            endTime: DateTime(2025, 5, 22, 16, 30),
          ),
          // Add more events as needed
        ]),
      ),
      // Add more StaffMember entries here (Daniel Kim, Jessica, etc.)
    ]);

    // Select the first member by default after data is loaded
    if (teamMembers.isNotEmpty) {
      selectedMember = teamMembers.first;
    }

    update(); // Notify GetBuilder or GetX UI to refresh
  }

  void selectMember(StaffMember member) {
    selectedMember = member;
    update(); // Notify UI when a new member is selected
  }

  @override
  void onClose() {
    // Dispose event controllers to free resources
    for (final member in teamMembers) {
      member.eventController.dispose();
    }
    super.onClose();
  }
}
