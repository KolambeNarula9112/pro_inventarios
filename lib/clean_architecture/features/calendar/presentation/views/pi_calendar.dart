import 'dart:convert';

import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

import '../../../../../model/dependenciesModel/dependencies_types_model.dart';
import '../../../../../model/inspectionModel/inspections_model.dart';
import '../../../../../pages/edit/edit_screen.dart';
import '../../../../../pages/inspectorPage/inspection_controller.dart';
import '../../../../../utility/constants.dart';
import '../../../../core/utils/case.dart';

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

  Widget mwdButton(String char) {
    return Container(
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,

          //border: Border.all(color: AppColors.line),
          color: Colors.white24,
        ),
        child: Text(
          char,
          style: const TextStyle(color: Bw.pureWhite),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 25),
        child: Stack(
          children: [
            SfCalendar(
                todayHighlightColor: Bw.deepBlue,
                //view: CalendarView.week,
                controller: _controller,
                onTap: (CalendarTapDetails details) async {
                  if (details.appointments != null &&
                      details.appointments!.isNotEmpty) {
                    Debug(" details.appointments",
                        (details.appointments!.first as InspectionSurvey).id);
                    final iSurvey =
                        (details.appointments!.first as InspectionSurvey);
                    Constants.currentInspectionId = iSurvey.id ?? '';
                    Constants.inspection = Inspection();
                    await Case.prefs.reload();
                    final inspectionUpTime = await Hand.get(
                        '${Constants.currentInspectionId}_up_time'); // last sync upload time
                    final inspectionDownTime = await Hand.get(
                        '${Constants.currentInspectionId}_down_time'); // last sync download time

                    if ((iSurvey.type == 'check-out' &&
                            inspectionDownTime == null) ||
                        (iSurvey.type == 'conference' &&
                            inspectionDownTime == null) ||
                        (iSurvey.type == 'additional' &&
                            inspectionDownTime == null)) {
                      Get.dialog(const AlertDialog(
                        title: Text(
                          "Please sync before edit",
                          style: TextStyle(fontSize: 14),
                        ),
                      ));
                      return;
                    }

                    if (iSurvey.type == 'check-out' ||
                        iSurvey.type == 'conference' ||
                        iSurvey.type == 'additional') {
                      final inspectionInCase =
                          Hand.get(Constants.currentInspectionId);
                      final inspectionInHive = Constants.myLocalDB
                          .get(Constants.currentInspectionId);
                      Debug("inspectionInCase",
                          [Constants.currentInspectionId, inspectionInCase]);
                      if (inspectionInHive == null &&
                          inspectionInCase != null) {
                        Constants.myLocalDB.put(
                            Constants.currentInspectionId, inspectionInCase);
                      }
                      // await Hand.del(
                      //     Constants.currentInspectionId);
                      // await Constants.myLocalDB.delete(
                      //     Constants.currentInspectionId);
                    }
                    if (Constants.myLocalDB.keys.contains(iSurvey.id)) {
                      Constants.inspection = Inspection.fromJson(
                          Constants.myLocalDB.get(iSurvey.id));
                    }
                    DependenciesTypes().items = [];
                    if (Constants.myLocalDB.containsKey('dependenciesType')) {
                      for (var item in jsonDecode(
                          (Constants.myLocalDB.get('dependenciesType')))) {
                        DependenciesTypes()
                            .items
                            .add(DependenciesItems.fromJson(item));
                      }
                    }
                    debugPrint(
                        'material 12 ! ${(Constants.currentInspectionId)}');
                    debugPrint('material 12 ! ${(Constants.myLocalDB.keys)}');
                    debugPrint(
                        'material 123 ${Constants.myLocalDB.get('dependenciesType')}');
                    debugPrint(
                        'material 12 ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                    print("**********************");
                    // debugPrint(
                    //     jsonEncode(
                    //         Constants.inspection.toJson()),
                    //     wrapWidth: 1000);
                    debugPrint(
                        jsonEncode(Constants.myLocalDB
                            .get(Constants.currentInspectionId)),
                        wrapWidth: 1000);
                    print("**********************");
                    // Constants.inspection.dependencyPhotos = [];
                    // Constants.inspection.dependencies?[1].nonConformities?.removeAt(5);
                    // Constants.myLocalDB.put(Constants.currentInspectionId, Constants.inspection.toJson());
                    InspectorController controller = Get.find();
                    controller.setCurrentInspection(iSurvey.id);
                    Debug.info("edit_screen");
                    Get.to(EditScreen());

                    // go to edit of inspection
                  }
                },
                headerStyle: const CalendarHeaderStyle(
                    textStyle: TextStyle(color: Bw.pureWhite),
                    textAlign: TextAlign.center,
                    backgroundColor: Bw.deepBlue),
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

                appointmentTextStyle: const TextStyle(color: Colors.white),
                dataSource: InspectionDataSource(_getDataSource()),
                // by default the month appointment display mode set as Indicator, we can
                // change the display mode as appointment using the appointment display
                // mode property
                // resourceViewSettings: ResourceViewSettings(size:10),
                todayTextStyle: const TextStyle(fontSize: 10),
                monthViewSettings: const MonthViewSettings(
                  agendaStyle: AgendaStyle(
                      dayTextStyle: TextStyle(fontSize: 2),
                      dateTextStyle: TextStyle(fontSize: 2)),
                  dayFormat: 'EEE',
                  //agendaItemHeight: 50,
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
                  padding: const EdgeInsets.only(top: 2, right: 15),
                  width: 120,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                          onTap: () => _controller.view = CalendarView.month,
                          child: mwdButton("M")),
                      InkWell(
                        onTap: () => _controller.view = CalendarView.week,
                        child: mwdButton("W"),
                      ),
                      InkWell(
                        onTap: () => _controller.view = CalendarView.day,
                        child: mwdButton("D"),
                      ),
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
        final endTime = startTime.add(const Duration(hours: 1));
        iSurvey.add(InspectionSurvey(e.sId!, e.uniqueId!, e.uniqueId!, e.type!,
            startTime, endTime, Bw.lightBlue, false));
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
  InspectionSurvey(this.id, this.uniqueId, this.title, this.type, this.from,
      this.to, this.background, this.isAllDay);
  String id;
  String uniqueId;
  String title;
  String type;
  DateTime from;
  DateTime to;
  Color background;
  bool isAllDay;
}
