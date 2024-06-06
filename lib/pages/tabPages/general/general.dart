import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/pages/inspectorPage/inspection_controller.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:ui' as ui;

class GeneralInformation extends StatelessWidget {
  final Inspection inspection;
  GeneralInformation({Key? key, required this.inspection}) : super(key: key);

  final InspectorController inspectionController = InspectorController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double containerWidth =
        screenWidth < 600 ? 500 : 360; // Adjust the width as needed

    // textField controller
    inspectionController.propertyIdController.text =
        inspection.propertyId!.uniqueId != 'null'
            ? inspection.propertyId!.uniqueId
            : '';
    inspectionController.surveyorNameController.text =
        inspection.surveyor!.userId!.name != null
            ? inspection.surveyor!.userId!.name!
            : '';
    inspectionController.typeController.text =
        (inspection.propertyId!.type != null)
            ? inspection.propertyId!.type!.name.toString()
            : 'null';
    inspectionController.purposeController.text =
        (inspection.propertyId!.purpose != null)
            ? inspection.propertyId!.purpose!.name.toString()
            : 'null';
    inspectionController.areaController.text =
        inspection.propertyId!.area.toString();
    inspectionController.furnishedController.text =
        inspection.propertyId!.furnished.toString();
    inspectionController.dateController.text =
        (inspection.surveyor!.surveyorDate != null)
            ? DateFormat('yyyy-MMM-dd')
                .format(DateTime.parse('${inspection.surveyor!.surveyorDate}'))
            : 'null';
    inspectionController.realTimeController = TextEditingController();
    inspectionController.cepController = TextEditingController();
    inspectionController.cityController.text =
        (inspection.propertyId?.city).toString();
    inspectionController.streetNumberController.text =
        (inspection.propertyId?.roadno).toString();
    inspectionController.stateController.text =
        (inspection.propertyId?.state).toString();
    inspectionController.neighborhoodController.text =
        (inspection.propertyId?.neighborhood).toString();
    inspectionController.countryController.text =
        (inspection.surveyor?.userId?.email) ?? '';

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            left: MediaQuery.of(context).size.width * .09,
            right: MediaQuery.of(context).size.width * .09,
          ),
          child: Row(
            children: [
              Expanded(
                flex: 11,
                child: Column(
                  children: [
                    ///property id
                    SizedBox(
                      height: 60,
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
                                    "Property ID ",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    readOnly: true,
                                    textDirection: ui.TextDirection.rtl,
                                    controller: inspectionController
                                        .propertyIdController,
                                    decoration: const InputDecoration(
                                      hintText: "Property Id",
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
                    //type
                    SizedBox(
                      height: 60,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Type",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    readOnly: true,
                                    textDirection: ui.TextDirection.rtl,
                                    controller:
                                        inspectionController.typeController,
                                    decoration: const InputDecoration(
                                      hintText: "Type",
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
                    //type
                    Container(
                      // width: 320,
                      height: 60,
                      //color: Colors.green,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Area",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    readOnly: true,
                                    textDirection: ui.TextDirection.rtl,
                                    controller:
                                        inspectionController.areaController,
                                    decoration: const InputDecoration(
                                      hintText: "Area",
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
                    //date
                    SizedBox(
                      //  width: 320,
                      height: 60,
                      //color: Colors.green,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Date",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    readOnly: true,
                                    textDirection: ui.TextDirection.rtl,
                                    controller:
                                        inspectionController.dateController,
                                    decoration: const InputDecoration(
                                      hintText: "Date",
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
                    //cep
                    SizedBox(
                      //  width: 320,
                      height: 60,
                      //color: Colors.green,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Cep",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    readOnly: true,
                                    textDirection: ui.TextDirection.rtl,
                                    decoration: const InputDecoration(
                                      hintText: "",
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
                    //street no
                    SizedBox(
                      //   width: 320,
                      height: 60,
                      //color: Colors.green,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 2,
                                  child: Text(
                                    "Street Number",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    readOnly: true,
                                    textDirection: ui.TextDirection.rtl,
                                    controller: inspectionController
                                        .streetNumberController,
                                    decoration: const InputDecoration(
                                      hintText: "Type ",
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
                    //neighbhood
                    SizedBox(
                      //   width: 320,
                      height: 80,
                      //color: Colors.green,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 2,
                                  child: Text(
                                    "Neighborhood",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    readOnly: true,
                                    textDirection: ui.TextDirection.rtl,
                                    controller: inspectionController
                                        .neighborhoodController,
                                    decoration: const InputDecoration(
                                      hintText: "Area",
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
              ),
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.center,
                  child: SizedBox(
                    //  width: 17,
                    height: 445,
                    // color: Colors.blue,
                    child: Column(
                      //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        const Divider(
                          color: Colors.transparent,
                          height: 6,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 11,
                child: Column(
                  children: [
                    ///property id
                    SizedBox(
                      height: 60,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Surveyor",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    readOnly: true,
                                    //textAlign: TextAlign.right,
                                    textDirection: ui.TextDirection.rtl,
                                    controller: inspectionController
                                        .surveyorNameController,
                                    decoration: const InputDecoration(
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintText: "Sao Paulo",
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
                    //Purpose
                    SizedBox(
                      //   width: 320,
                      height: 60,
                      //color: Colors.green,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Purpose",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    readOnly: true,
                                    textDirection: ui.TextDirection.rtl,
                                    controller:
                                        inspectionController.purposeController,
                                    decoration: const InputDecoration(
                                      hintText: "Residental",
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
                    //Furnsihed
                    SizedBox(
                      //   width: 320,
                      height: 60,
                      //color: Colors.green,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Furnished",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    readOnly: true,
                                    textDirection: ui.TextDirection.rtl,
                                    controller: inspectionController
                                        .furnishedController,
                                    decoration: const InputDecoration(
                                      hintText: "Sao Paulo",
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
                    //date
                    SizedBox(
                      //        width: 320,
                      height: 60,
                      //color: Colors.green,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 2,
                                  child: Text(
                                    "Real Time",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 3,
                                  child: TextFormField(
                                    readOnly: true,
                                    textDirection: ui.TextDirection.rtl,
                                    decoration: const InputDecoration(
                                      hintText: "08:30PM",
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintStyle: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      border: InputBorder.none,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 5),
                                    child: Image.asset(
                                      "assets/forwardbutton.png",
                                      width: 16,
                                      height: 16,
                                    ),
                                  ),
                                ),
                                // Expanded(
                                //   flex: 2,
                                //   child: Row(
                                //  //   mainAxisAlignment: MainAxisAlignment.end,
                                //     children: [
                                //
                                //     ],
                                //   ),
                                // ),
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
                    //City
                    SizedBox(
                      //  width: 320,
                      height: 60,
                      //color: Colors.green,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 1,
                                  child: Text(
                                    "City",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    readOnly: true,
                                    textDirection: ui.TextDirection.rtl,
                                    controller:
                                        inspectionController.cityController,
                                    decoration: const InputDecoration(
                                      hintText: "Sao Paulo",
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
                    //street no
                    SizedBox(
                      //  width: 320,
                      height: 60,
                      //color: Colors.green,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 1,
                                  child: Text(
                                    "State",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    readOnly: true,
                                    textDirection: ui.TextDirection.rtl,
                                    controller:
                                        inspectionController.stateController,
                                    decoration: const InputDecoration(
                                      hintText: "Residental ",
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
                    //Country
                    SizedBox(
                      //  width: 320,
                      height: 80,
                      //color: Colors.green,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Country",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 50,
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    readOnly: true,
                                    textDirection: ui.TextDirection.rtl,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
