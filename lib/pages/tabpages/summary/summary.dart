import 'package:fabioo/model/inspections_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;

class Summary extends StatefulWidget {
  const Summary({super.key});

  @override
  State<Summary> createState() => _SummaryState();
}

class _SummaryState extends State<Summary> {
  TextEditingController bedRoomController = TextEditingController();
  TextEditingController livingRoomController = TextEditingController();
  TextEditingController bathRoomController = TextEditingController();
  TextEditingController suiteController = TextEditingController();
  TextEditingController terraceController = TextEditingController();
  TextEditingController verandaController = TextEditingController();

  Map summaryDetails = {};
  SummaryTab sm = SummaryTab();
  bool found  = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    debugPrint('summary: ${Constants.inspection.summaryTab}');
    debugPrint('changeData: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
    if(Constants.inspection.summaryTab != null) {
      bedRoomController.text = Constants.inspection.summaryTab!.bedroom ?? '';
      livingRoomController.text = Constants.inspection.summaryTab!.livingroom ?? '';
      bathRoomController.text = Constants.inspection.summaryTab!.bathroom ?? '';
      suiteController.text = Constants.inspection.summaryTab!.suite ?? '';
      terraceController.text = Constants.inspection.summaryTab!.terrace ?? '';
      verandaController.text = Constants.inspection.summaryTab!.veranda ?? '';
      sm = Constants.inspection.summaryTab!;
    } else {
     bathRoomController = TextEditingController();
    }

    debugPrint('@5: ${terraceController.text}');
    // Constants.myLocalDB.put('summary', Constants.myLocalDB.get('summary') ??{});
    // var data = Constants.myLocalDB.get('summary');
    // print('dataaa@ ${data}');
    // summaryDetails = data;
    // if (data != null) {
    //   bedRoomController = TextEditingController(text: data['bedroom'] ?? '');
    //   livingRoomController = TextEditingController(text: data['livingroom'] ?? '');
    //   bathRoomController = TextEditingController(text: data['bathroom'] ?? '');
    //   suiteController = TextEditingController(text: data['suite'] ?? '');
    //   terraceController = TextEditingController(text: data['terrace'] ?? '');
    //   verandaController = TextEditingController(text: data['veranda'] ?? '');
    // } else {
    //   print('@@@@');
    // }
  }
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 0.099 * screenWidth,),
          child: Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 320,
                    height: 60,
                    //color: Colors.green,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 5,
                            left: 10,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Expanded(
                                flex: 1,
                                child: Text(
                                  "Bedroom ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600, fontSize: 14),
                                ),
                              ),
                              const SizedBox(
                                width: 50,
                              ),
                              Expanded(
                                flex: 2,
                                child: TextFormField(
                                 textDirection: ui.TextDirection.rtl,
                                  controller: bedRoomController,
                                  onChanged: (s){
                                   sm.bedroom = s;
                                   Constants.inspection.summaryTab = sm;
                                   Constants.myLocalDB.put(Constants.currentInspectionId, (Constants.inspection.toJson()));
                                   debugPrint('@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                                   debugPrint('@2: ${Constants.inspection.summaryTab?.bedroom}');
                                   debugPrint('@3: ${sm.bedroom}');
                                  },
                                  decoration: const InputDecoration(
                                    hintText: "",
                                    hintTextDirection: ui.TextDirection.rtl,
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          color: Colors.black,
                          thickness: 1.0,
                          height: 1,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 320,
                    height: 60,
                    //color: Colors.green,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 5,
                            left: 10,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Expanded(
                                flex: 1,
                                child: Text(
                                  "Bathroom ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600, fontSize: 14),
                                ),
                              ),
                              const SizedBox(
                                width: 50,
                              ),
                              Expanded(
                                flex: 2,
                                child: TextFormField(
                                  textDirection: ui.TextDirection.rtl,
                                  controller: bathRoomController ,
                                  onChanged: (s){
                                    sm.bathroom = s;
                                    Constants.inspection.summaryTab = sm;
                                    Constants.myLocalDB.put(Constants.currentInspectionId, (Constants.inspection.toJson()));
                                  },

                                  decoration: const InputDecoration(
                                    hintText: "",
                                    hintTextDirection: ui.TextDirection.rtl,
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          color: Colors.black,
                          thickness: 1.0,
                          height: 1,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 320,
                    height: 60,
                    //color: Colors.green,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 5,
                            left: 10,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Expanded(
                                flex: 1,
                                child: Text(
                                  "Terrace ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600, fontSize: 14),
                                ),
                              ),
                              const SizedBox(
                                width: 50,
                              ),
                              Expanded(
                                flex: 2,
                                child: TextFormField(
                                  textDirection: ui.TextDirection.rtl,
                                  controller: terraceController,
                                  onChanged: (s){
                                    sm.terrace = s;
                                    Constants.inspection.summaryTab = sm;
                                    Constants.myLocalDB.put(Constants.currentInspectionId, (Constants.inspection.toJson()));
                                  },
                                  decoration: const InputDecoration(
                                    hintText: "",
                                    hintTextDirection: ui.TextDirection.rtl,
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          color: Colors.black,
                          thickness: 1.0,
                          height: 1,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              ///////////////////container 3
              Row(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.019 * screenWidth
                        : 0.05 * screenWidth,
                    // color: Colors.blue,
                    child: Column(
                      children: [
                        Container(
                          width: 1,
                          height: 38,
                          color: AppColors.divider,
                        ),
                        Container(
                          width: 13,
                          height: 15,
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 0,
                        ),
                        Container(
                          width: 1,
                          height: 40,
                          color: AppColors.divider,
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 2,
                        ),
                        Container(
                          width: 13,
                          height: 15,
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 40,
                          color: AppColors.divider,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              //Container 3
              Row(
                children: [
                  Column(
                    children: [
                      ///property id
                      Container(
                        width: 320,
                        height: 60,
                        //color: Colors.green,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 5,
                                left: 10,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Expanded(
                                    flex: 1,
                                    child: Text(
                                      "Living Room ",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600, fontSize: 14),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 50,
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: TextFormField(
                                      textDirection: ui.TextDirection.rtl,
                                      controller: livingRoomController,
                                      onChanged: (s){
                                        sm.livingroom = s;
                                        //if(Con)
                                        Constants.inspection.summaryTab = sm;
                                        Constants.myLocalDB.put(Constants.currentInspectionId, (Constants.inspection.toJson()));
                                        debugPrint('@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                                        debugPrint('@2: ${Constants.inspection.summaryTab?.bedroom}');
                                        debugPrint('@3: ${sm.bedroom}');
                                      },
                                      decoration: const InputDecoration(
                                        hintText: "",
                                        hintTextDirection: ui.TextDirection.rtl,
                                        hintStyle: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              color: Colors.black,
                              thickness: 1.0,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 320,
                        height: 60,
                        //color: Colors.green,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 5,
                                left: 10,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Expanded(
                                    flex: 1,
                                    child: Text(
                                      "Suite ",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600, fontSize: 14),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 50,
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: TextFormField(
                                      textDirection: ui.TextDirection.rtl,
                                      controller: suiteController,
                                      onChanged: (s){
                                        sm.suite = s;
                                        Constants.inspection.summaryTab = sm;
                                        Constants.myLocalDB.put(Constants.currentInspectionId, (Constants.inspection.toJson()));
                                        debugPrint('@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                                        debugPrint('@2: ${Constants.inspection.summaryTab?.suite}');
                                        debugPrint('@3: ${sm.bedroom}');
                                      },
                                      decoration: const InputDecoration(
                                        hintText: "",
                                        hintTextDirection: ui.TextDirection.rtl,
                                        hintStyle: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              color: Colors.black,
                              thickness: 1.0,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 320,
                        height: 60,
                        //color: Colors.green,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 5,
                                left: 10,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Expanded(
                                    flex: 1,
                                    child: Text(
                                      "Veranda ",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600, fontSize: 14),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 50,
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: TextFormField(
                                      textDirection: ui.TextDirection.rtl,
                                      controller: verandaController,
                                      onChanged: (s){
                                        sm.veranda = s;
                                        Constants.inspection.summaryTab = sm;
                                        Constants.myLocalDB.put(Constants.currentInspectionId, (Constants.inspection.toJson()));
                                        // debugPrint('@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                                        // debugPrint('@2: ${Constants.inspection.summaryTab?.bedroom}');
                                        // debugPrint('@3: ${sm.bedroom}');
                                      },
                                      decoration: const InputDecoration(
                                        hintText: "",
                                        hintTextDirection: ui.TextDirection.rtl,
                                        hintStyle: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              color: Colors.black,
                              thickness: 1.0,
                              height: 1,
                            ),
                          ],
                        ),
                      ),

                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
