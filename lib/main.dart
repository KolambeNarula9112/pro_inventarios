import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

void main() {
  return runApp(CalendarApp());
}

/// The app which hosts the home page which contains the calendar on it.
class CalendarApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Calendar Demo', home: MyHomePage());
  }
}

/// The hove page which hosts the calendar
class MyHomePage extends StatefulWidget {
  /// Creates the home page to display teh calendar widget.
  const MyHomePage({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Widget appointmentBuilder(BuildContext context,
  //     CalendarAppointmentDetails calendarAppointmentDetails) {
  //   final Meeting appointment = calendarAppointmentDetails.appointments.first;
  //   return Column(
  //     children: [
  //       Container(
  //           width: calendarAppointmentDetails.bounds.width,
  //           height: calendarAppointmentDetails.bounds.height / 2,
  //           //color: appointment.color,
  //           child: Center(
  //             child: Icon(
  //               Icons.group,
  //               color: Colors.black,
  //             ),
  //           )),
  //       Container(
  //         width: calendarAppointmentDetails.bounds.width,
  //         height: calendarAppointmentDetails.bounds.height / 2,
  //         color: appointment.background,
  //         child: Text(
  //           appointment.eventName +
  //               DateFormat(' (hh:mm a').format(appointment.from) +
  //               '-' +
  //               DateFormat('hh:mm a)').format(appointment.to),
  //           textAlign: TextAlign.center,
  //           style: TextStyle(fontSize: 10),
  //         ),
  //       )
  //     ],
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 25),
        child: SfCalendar(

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
            showNavigationArrow: true,
            //timeSlotViewSettings : TimeSlotViewSettings()
            view: CalendarView.month,
            appointmentTextStyle: TextStyle(fontSize: 50, color: Colors.white),
            dataSource: MeetingDataSource(_getDataSource()),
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
              appointmentDisplayMode: MonthAppointmentDisplayMode.appointment,
              agendaViewHeight: 20,
              monthCellStyle:
                  MonthCellStyle(textStyle: TextStyle(fontSize: 10)),
              showAgenda: false,
              navigationDirection: MonthNavigationDirection.horizontal,
            )),
      ),
    );
  }

  List<Meeting> _getDataSource() {
    final List<Meeting> meetings = <Meeting>[];
    final DateTime today = DateTime.now();
    final DateTime startTime = DateTime(today.year, today.month, today.day, 9);
    final DateTime endTime = startTime.add(const Duration(hours: 2));
    meetings.add(Meeting(
        'Conference', startTime, endTime, const Color(0xFF0F8644), false));
    meetings.add(Meeting('', startTime.add(const Duration(days: 1)),
        endTime.add(const Duration(days: 1)), const Color(0xFF0F8644), false));
    return meetings;
  }
}

/// An object to set the appointment collection data source to calendar, which
/// used to map the custom appointment data to the calendar appointment, and
/// allows to add, remove or reset the appointment collection.
class MeetingDataSource extends CalendarDataSource {
  /// Creates a meeting data source, which used to set the appointment
  /// collection to the calendar
  MeetingDataSource(List<Meeting> source) {
    appointments = source;
  }

  @override
  DateTime getStartTime(int index) {
    return _getMeetingData(index).from;
  }

  @override
  DateTime getEndTime(int index) {
    return _getMeetingData(index).to;
  }

  @override
  String getSubject(int index) {
    return _getMeetingData(index).eventName;
  }

  @override
  Color getColor(int index) {
    return _getMeetingData(index).background;
  }

  @override
  bool isAllDay(int index) {
    return _getMeetingData(index).isAllDay;
  }

  Meeting _getMeetingData(int index) {
    final dynamic meeting = appointments![index];
    late final Meeting meetingData;
    if (meeting is Meeting) {
      meetingData = meeting;
    }

    return meetingData;
  }
}

/// Custom business object class which contains properties to hold the detailed
/// information about the event data which will be rendered in calendar.
class Meeting {
  /// Creates a meeting class with required details.
  Meeting(this.eventName, this.from, this.to, this.background, this.isAllDay);

  /// Event name which is equivalent to subject property of [Appointment].
  String eventName;

  /// From which is equivalent to start time property of [Appointment].
  DateTime from;

  /// To which is equivalent to end time property of [Appointment].
  DateTime to;

  /// Background which is equivalent to color property of [Appointment].
  Color background;

  /// IsAllDay which is equivalent to isAllDay property of [Appointment].
  bool isAllDay;
}
