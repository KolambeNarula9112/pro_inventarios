import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

import '../../../../../model/inspectionModel/inspections_model.dart';
import '../../../../../pages/inspectorPage/inspection_controller.dart';

class PICalendar extends StatefulWidget {
  const PICalendar({super.key});

  @override
  State<PICalendar> createState() => _PICalendar();
}

class _PICalendar extends State<PICalendar> {
  late CalendarController _controller;
  @override
  void initState() {
    _controller = CalendarController();
    _controller.view = CalendarView.month;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 25),
        child: Stack(
          children: [
            SfCalendar(
                controller: _controller,
                onTap: (CalendarTapDetails details) {
                  // Debug(" details.appointments",
                  //     (details.appointments!.first as Meeting).eventName);
                },
                headerStyle: const CalendarHeaderStyle(
                    textAlign: TextAlign.center,
                    backgroundColor: Colors.yellow),
                showNavigationArrow: true,
                //scheduleViewSettings: ScheduleViewSettings(appointmentItemHeight:50) ,

                // appointmentBuilder: (BuildContext context,
                //     CalendarAppointmentDetails calendarAppointmentDetails) {
                //   return Container(
                //     // padding: EdgeInsets.all(30),
                //     // height: 120,
                //     // width: 120,
                //     color: Colors.red,
                //   );
                // },
                // monthCellBuilder: (BuildContext b, MonthCellDetails m) => Text(
                //   "0",
                // ),
                //todayTextStyle: TextStyle(fontSize: 0),
                //allowAppointmentResize: true,
                // appointmentBuilder: appointmentBuilder,
                //showNavigationArrow: true,
                //timeSlotViewSettings : TimeSlotViewSettings()

                appointmentTextStyle:
                    TextStyle(fontSize: 50, color: Colors.black),
                dataSource: InspectionDataSource(_getDataSource()),
                // by default the month appointment display mode set as Indicator, we can
                // change the display mode as appointment using the appointment display
                // mode property
                // resourceViewSettings: ResourceViewSettings(size:10),
                todayTextStyle: TextStyle(fontSize: 10),
                monthViewSettings: const MonthViewSettings(
                  agendaStyle: AgendaStyle(
                      dayTextStyle: TextStyle(fontSize: 2),
                      dateTextStyle: TextStyle(fontSize: 2)),
                  dayFormat: 'EEE',
                  agendaItemHeight: 50,
                  //numberOfWeeksInView: 4,
                  appointmentDisplayCount: 1,
                  appointmentDisplayMode:
                      MonthAppointmentDisplayMode.appointment,
                  agendaViewHeight: 20,
                  monthCellStyle:
                      MonthCellStyle(textStyle: TextStyle(fontSize: 10)),
                  showAgenda: false,
                  navigationDirection: MonthNavigationDirection.horizontal,
                )),
            Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.only(top: 10, right: 15),
                  width: 120,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                          onTap: () => _controller.view = CalendarView.month,
                          child: const Text("M")),
                      InkWell(
                          onTap: () => _controller.view = CalendarView.week,
                          child: const Text("W")),
                      InkWell(
                          onTap: () => _controller.view = CalendarView.day,
                          child: const Text("D")),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  List<InspectionSurvey> _getDataSource() {
    final InspectorController iController = Get.find();
    final List<Inspection> inspections = iController.allInspections ?? [];
    final List<InspectionSurvey> iSurvey = <InspectionSurvey>[];
    inspections.map((e) {
      if (e.surveyor != null && e.surveyor!.surveyorDate != null) {
        final startTime = DateTime.parse(e.surveyor!.surveyorDate!);
        final endTime = startTime;
        iSurvey.add(InspectionSurvey(
            "Inspection", startTime, endTime, Colors.yellow, false));
      }
    }).toList();
    return iSurvey;
  }

  // List<Meeting> _getDataSource() {
  //   final List<Meeting> meetings = <Meeting>[];
  //   final DateTime today = DateTime.now();
  //   final DateTime startTime = DateTime(today.year, today.month, today.day, 9);
  //   final DateTime endTime = startTime.add(const Duration(hours: 2));
  //   meetings
  //       .add(Meeting('Conference', startTime, endTime, Colors.yellow, false));
  //   meetings.add(Meeting('', startTime.add(const Duration(days: 1)),
  //       endTime.add(const Duration(days: 1)), Colors.yellow, false));
  //   return meetings;
  // }
}

/// An object to set the appointment collection data source to calendar, which
/// used to map the custom appointment data to the calendar appointment, and
/// allows to add, remove or reset the appointment collection.
class InspectionDataSource extends CalendarDataSource {
  InspectionDataSource(List<InspectionSurvey> source) {
    appointments = source;
  }
  @override
  DateTime getStartTime(int index) {
    return _getInspectionData(index).from;
  }

  @override
  DateTime getEndTime(int index) {
    return _getInspectionData(index).to;
  }

  @override
  String getSubject(int index) {
    return _getInspectionData(index).title;
  }

  @override
  Color getColor(int index) {
    return _getInspectionData(index).background;
  }

  @override
  bool isAllDay(int index) {
    return _getInspectionData(index).isAllDay;
  }

  InspectionSurvey _getInspectionData(int index) {
    final dynamic inspectionAppointment = appointments![index];
    late final InspectionSurvey iSurvey;
    if (inspectionAppointment is InspectionSurvey) {
      iSurvey = inspectionAppointment;
    }
    return iSurvey;
  }
}

/// Custom business object class which contains properties to hold the detailed
/// information about the event data which will be rendered in calendar.
class InspectionSurvey {
  InspectionSurvey(
      this.title, this.from, this.to, this.background, this.isAllDay);
  String title;
  DateTime from;
  DateTime to;
  Color background;
  bool isAllDay;
}
