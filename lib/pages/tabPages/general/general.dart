import 'dart:ui' as ui;
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/pages/inspectorPage/inspection_controller.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../clean_architecture/core/utils/debugger.dart';
import '../../../clean_architecture/core/utils/full_screen_keyboard.dart';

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
        inspection.propertyId!.type != 'null' ? inspection.propertyId!.type! : '';

    inspectionController.purposeController.text =
        inspection.propertyId!.purpose != 'null'
            ? inspection.propertyId!.purpose!
            : '';

    // inspectionController.typeController.text =
    //     (inspection.propertyId!.type != 'null')
    //         ? inspection.propertyId!.type
    //         : '';
    // inspectionController.purposeController.text =
    //     (inspection.propertyId!.purpose != 'null')
    //         ? inspection.propertyId!.purpose
    //         : '';

    inspectionController.areaController.text =
        inspection.propertyId!.area != null ? inspection.propertyId!.area! : '';

    inspectionController.pinCodeController.text =
        inspection.propertyId!.pincode != null // area code
            ? inspection.propertyId!.pincode!
            : '';

    inspectionController.furnishedController.text =
        inspection.propertyId!.furnished != null
            ? inspection.propertyId!.furnished!
            : '';
    inspectionController.dateController.text =
        (inspection.surveyor!.surveyorDate != null)
            ? DateFormat('yyyy-MMM-dd')
                .format(DateTime.parse('${inspection.surveyor!.surveyorDate}'))
            : '';
    inspectionController.realTimeController = TextEditingController();
    inspectionController.cepController = TextEditingController();
    inspectionController.cityController.text =
        inspection.propertyId!.city != null ? inspection.propertyId!.city! : '';
    inspectionController.streetNumberController.text =
        inspection.propertyId?.roadno != null
            ? inspection.propertyId!.roadno!
            : '';
    inspectionController.stateController.text =
        inspection.propertyId!.state != null
            ? inspection.propertyId!.state!
            : '';
    inspectionController.pinCodeController.text = inspection.propertyId == null
        ? ''
        : inspection.propertyId!.pincode == null
            ? ''
            : inspection.propertyId!.pincode!;
    inspectionController.neighborhoodController.text =
        inspection.propertyId!.neighborhood != null
            ? inspection.propertyId!.neighborhood!
            : '';

    inspectionController.streetController.text =
        inspection.propertyId != null && inspection.propertyId!.street != null
            ? inspection.propertyId!.street!
            : '';
    inspectionController.complementController.text =
        inspection.propertyId != null &&
                inspection.propertyId!.complement != null
            ? inspection.propertyId!.complement!
            : '';

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.zero,
          // padding: EdgeInsets.only(
          // padding: EdgeInsets.only(
          //   left: MediaQuery.of(context).size.width * .09,
          //   right: MediaQuery.of(context).size.width * .09,
          // ),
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
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Property ID".trr,
                                    style: const TextStyle(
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
                                    decoration: InputDecoration(
                                      hintText: "Property Id".trr,
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintStyle: const TextStyle(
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
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Type".trr,
                                    style: const TextStyle(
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
                                    textDirection: ui.TextDirection.rtl,
                                    controller:
                                        inspectionController.typeController,
                                    readOnly: Constants.inspection.propertyId ==
                                            null ||
                                        Constants.inspection.propertyId!.sId ==
                                            'null',
                                    onTap: () {
                                      if (Constants.inspection.propertyId !=
                                          null) {
                                        if (Constants.inspection.propertyId!.sId !=
                                            'null') {
                                          fullScreenKeyboard(
                                              context,
                                              inspectionController
                                                  .typeController.text, (text) {
                                            inspectionController
                                                .typeController.text = text;
                                            Constants.inspection.propertyId!
                                                .type = text;
                                            Constants.myLocalDB.put(
                                                Constants.currentInspectionId,
                                                Constants.inspection);
                                          });
                                        }
                                      }
                                    },
                                    decoration: InputDecoration(
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintText: "Type".trr,
                                      hintStyle: const TextStyle(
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
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Area".trr,
                                    style: const TextStyle(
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
                                    textDirection: ui.TextDirection.rtl,
                                    controller:
                                        inspectionController.areaController,
                                    readOnly: Constants.inspection.propertyId ==
                                            null ||
                                        Constants.inspection.propertyId!.sId ==
                                            'null',
                                    onTap: () {
                                      Debug("test_property_id", [
                                        Constants.inspection.propertyId,
                                        Constants.inspection.propertyId
                                      ]);
                                      if (Constants.inspection.propertyId !=
                                          null) {
                                        if (Constants
                                                .inspection.propertyId!.sId !=
                                            'null') {
                                          fullScreenKeyboard(
                                              context,
                                              inspectionController
                                                  .areaController
                                                  .text, (text) {
                                            inspectionController
                                                .areaController.text = text;
                                            Constants.inspection.propertyId!
                                                .area = text;
                                            Constants.myLocalDB.put(
                                                Constants.currentInspectionId,
                                                Constants.inspection);
                                          });
                                        }
                                      }
                                    },
                                    decoration: InputDecoration(
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintText: "Area".trr,
                                      hintStyle: const TextStyle(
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
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Date".trr,
                                    style: const TextStyle(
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
                                    decoration: InputDecoration(
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintText: "Date".trr,
                                      hintStyle: const TextStyle(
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
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Street".trr,
                                    style: const TextStyle(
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
                                    controller:
                                        inspectionController.streetController,
                                    readOnly: Constants.inspection.propertyId ==
                                            null ||
                                        Constants.inspection.propertyId!.sId ==
                                            'null',
                                    onTap: () {
                                      if (Constants.inspection.propertyId !=
                                          null) {
                                        if (Constants
                                                .inspection.propertyId!.sId !=
                                            'null') {
                                          fullScreenKeyboard(
                                              context,
                                              inspectionController
                                                  .streetController
                                                  .text, (text) {
                                            inspectionController
                                                .streetController.text = text;
                                            Constants.inspection.propertyId!
                                                .street = text;
                                            Constants.myLocalDB.put(
                                                Constants.currentInspectionId,
                                                Constants.inspection);
                                          });
                                        }
                                      }
                                    },
                                    textDirection: ui.TextDirection.rtl,
                                    decoration: InputDecoration(
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintText: "Street".trr,
                                      hintStyle: const TextStyle(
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
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    "Complement".trr,
                                    style: const TextStyle(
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
                                    textDirection: ui.TextDirection.rtl,
                                    controller: inspectionController
                                        .complementController,
                                    readOnly: Constants.inspection.propertyId ==
                                            null ||
                                        Constants.inspection.propertyId!.sId ==
                                            'null',
                                    onTap: () {
                                      if (Constants.inspection.propertyId !=
                                          null) {
                                        if (Constants
                                                .inspection.propertyId!.sId !=
                                            'null') {
                                          fullScreenKeyboard(
                                              context,
                                              inspectionController
                                                  .complementController
                                                  .text, (text) {
                                            inspectionController
                                                .complementController.text = text;
                                            Constants.inspection.propertyId!
                                                .complement = text;
                                            Constants.myLocalDB.put(
                                                Constants.currentInspectionId,
                                                Constants.inspection);
                                          });
                                        }
                                      }
                                    },
                                    decoration: InputDecoration(
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintText: "Complement".trr,
                                      hintStyle: const TextStyle(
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
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    "City".trr,
                                    style: const TextStyle(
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
                                    textDirection: ui.TextDirection.rtl,
                                    controller:
                                        inspectionController.cityController,
                                    readOnly: Constants.inspection.propertyId ==
                                            null ||
                                        Constants.inspection.propertyId!.sId ==
                                            'null',
                                    onTap: () {
                                      if (Constants.inspection.propertyId !=
                                          null) {
                                        if (Constants
                                                .inspection.propertyId!.sId !=
                                            'null') {
                                          fullScreenKeyboard(
                                              context,
                                              inspectionController
                                                  .cityController.text, (text) {
                                            inspectionController
                                                .cityController.text = text;
                                            Constants.inspection.propertyId!
                                                .city = text;
                                            Constants.myLocalDB.put(
                                                Constants.currentInspectionId,
                                                Constants.inspection);
                                          });
                                        }
                                      }
                                    },
                                    decoration: InputDecoration(
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintText: "City".trr,
                                      hintStyle: const TextStyle(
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
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Surveyor".trr,
                                    style: const TextStyle(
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
                                    decoration: InputDecoration(
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintText: "Sao Paulo".trr,
                                      hintStyle: const TextStyle(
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
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Purpose".trr,
                                    style: const TextStyle(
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
                                    textDirection: ui.TextDirection.rtl,
                                    controller:
                                        inspectionController.purposeController,
                                    readOnly: Constants.inspection.propertyId ==
                                            null ||
                                        Constants.inspection.propertyId!.sId ==
                                            'null',
                                    onTap: () {
                                      if (Constants.inspection.propertyId !=
                                          null) {
                                        if (Constants
                                                .inspection.propertyId!.sId !=
                                            'null') {
                                          fullScreenKeyboard(
                                              context,
                                              inspectionController
                                                  .purposeController
                                                  .text, (text) {
                                            inspectionController
                                                .purposeController.text = text;
                                            Constants.inspection.propertyId!
                                                .purpose = text;
                                            Constants.myLocalDB.put(
                                                Constants.currentInspectionId,
                                                Constants.inspection);
                                          });
                                        }
                                      }
                                    },
                                    decoration: InputDecoration(
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintText: "Residential".trr,
                                      hintStyle: const TextStyle(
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
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Furnished".trr,
                                    style: const TextStyle(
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
                                    textDirection: ui.TextDirection.rtl,
                                    controller: inspectionController
                                        .furnishedController,
                                    readOnly: Constants.inspection.propertyId ==
                                            null ||
                                        Constants.inspection.propertyId!.sId ==
                                            'null',
                                    onTap: () {
                                      if (Constants.inspection.propertyId !=
                                          null) {
                                        if (Constants
                                                .inspection.propertyId!.sId !=
                                            'null') {
                                          fullScreenKeyboard(
                                              context,
                                              inspectionController
                                                  .furnishedController
                                                  .text, (text) {
                                            inspectionController
                                                .furnishedController
                                                .text = text;
                                            Constants.inspection.propertyId!
                                                .furnished = text;
                                            Constants.myLocalDB.put(
                                                Constants.currentInspectionId,
                                                Constants.inspection);
                                          });
                                        }
                                      }
                                    },
                                    decoration: InputDecoration(
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintText: "Sao Paulo".trr,
                                      hintStyle: const TextStyle(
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
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    "Area Code".trr,
                                    style: const TextStyle(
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
                                    controller:
                                        inspectionController.pinCodeController,
                                    readOnly: Constants.inspection.propertyId ==
                                            null ||
                                        Constants.inspection.propertyId!.sId ==
                                            'null',
                                    onTap: () {
                                      if (Constants.inspection.propertyId !=
                                          null) {
                                        if (Constants
                                                .inspection.propertyId!.sId !=
                                            'null') {
                                          fullScreenKeyboard(
                                              context,
                                              inspectionController
                                                  .pinCodeController
                                                  .text, (text) {
                                            inspectionController
                                                .pinCodeController.text = text;
                                            Constants.inspection.propertyId!
                                                .pincode = text;
                                            Constants.myLocalDB.put(
                                                Constants.currentInspectionId,
                                                Constants.inspection);
                                          });
                                        }
                                      }
                                    },
                                    textDirection: ui.TextDirection.rtl,
                                    decoration: InputDecoration(
                                      hintText: "Area Code".trr,
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintStyle: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      border: InputBorder.none,
                                    ),
                                  ),
                                ),
                                // Expanded(
                                //   flex: 1,
                                //   child: Padding(
                                //     padding: const EdgeInsets.only(top: 5),
                                //     child: Image.asset(
                                //       "assets/forwardbutton.png",
                                //       width: 16,
                                //       height: 16,
                                //     ),
                                //   ),
                                // ),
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
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Street No.".trr,
                                    style: const TextStyle(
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
                                    textDirection: ui.TextDirection.rtl,
                                    controller: inspectionController
                                        .streetNumberController,
                                    readOnly: Constants.inspection.propertyId ==
                                            null ||
                                        Constants.inspection.propertyId!.sId ==
                                            'null',
                                    onTap: () {
                                      if (Constants.inspection.propertyId !=
                                          null) {
                                        if (Constants
                                                .inspection.propertyId!.sId !=
                                            'null') {
                                          fullScreenKeyboard(
                                              context,
                                              inspectionController
                                                  .streetNumberController
                                                  .text, (text) {
                                            inspectionController
                                                .streetNumberController
                                                .text = text;
                                            Constants.inspection.propertyId!
                                                .roadno = text;
                                            Constants.myLocalDB.put(
                                                Constants.currentInspectionId,
                                                Constants.inspection);
                                          });
                                        }
                                      }
                                    },
                                    decoration: InputDecoration(
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintText: "Street Number".trr,
                                      hintStyle: const TextStyle(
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
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "Neighbourhood".trr,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: TextFormField(
                                    textDirection: ui.TextDirection.rtl,
                                    controller: inspectionController
                                        .neighborhoodController,
                                    readOnly: Constants.inspection.propertyId ==
                                            null ||
                                        Constants.inspection.propertyId!.sId ==
                                            'null',
                                    onTap: () {
                                      if (Constants.inspection.propertyId !=
                                          null) {
                                        if (Constants
                                                .inspection.propertyId!.sId !=
                                            'null') {
                                          fullScreenKeyboard(
                                              context,
                                              inspectionController
                                                  .stateController
                                                  .text, (text) {
                                            inspectionController
                                                .stateController.text = text;
                                            Constants.inspection.propertyId!
                                                .neighborhood = text;
                                            Constants.myLocalDB.put(
                                                Constants.currentInspectionId,
                                                Constants.inspection);
                                          });
                                        }
                                      }
                                    },
                                    decoration: InputDecoration(
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintText: "Neighbourhood".trr,
                                      hintStyle: const TextStyle(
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
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "State".trr,
                                    style: const TextStyle(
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
                                    controller:
                                        inspectionController.stateController,
                                    readOnly: Constants.inspection.propertyId ==
                                            null ||
                                        Constants.inspection.propertyId!.sId ==
                                            'null',
                                    onTap: () {
                                      if (Constants.inspection.propertyId !=
                                          null) {
                                        if (Constants
                                                .inspection.propertyId!.sId !=
                                            'null') {
                                          fullScreenKeyboard(
                                              context,
                                              inspectionController
                                                  .stateController
                                                  .text, (text) {
                                            inspectionController
                                                .stateController.text = text;
                                            Constants.inspection.propertyId!
                                                .state = text;
                                            Constants.myLocalDB.put(
                                                Constants.currentInspectionId,
                                                Constants.inspection);
                                          });
                                        }
                                      }
                                    },
                                    textDirection: ui.TextDirection.rtl,
                                    decoration: InputDecoration(
                                      hintText: "State".trr,
                                      hintTextDirection: ui.TextDirection.rtl,
                                      hintStyle: const TextStyle(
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
