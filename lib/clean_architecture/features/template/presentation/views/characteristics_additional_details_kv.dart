import 'dart:convert';

import 'package:fabioo/clean_architecture/features/characteristics_master/domain/entity/characteristics_master.dart';
import 'package:fabioo/model/dependenciesModel/characteristics_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../clean_architecture/features/characteristics_master/presentation/controllers/characteristics_master.dart';
import '../../../../../model/inspectionModel/dependencies.dart';
import '../../../../../utility/constants.dart';
import '../../../../core/utils/debugger.dart';

class CharacteristicsAdditionalDetailsKv extends StatefulWidget {
  final int dependencyCurrentIndex, areaCurrentIndex;
  final String? initKey, initValue;
  final Function callBack;

  const CharacteristicsAdditionalDetailsKv(
      {super.key,
      required this.dependencyCurrentIndex,
      required this.areaCurrentIndex,
      required this.callBack,
      this.initKey,
      this.initValue});

  @override
  State<CharacteristicsAdditionalDetailsKv> createState() =>
      _CharacteristicsAdditionalDetailsKv();
}

class _CharacteristicsAdditionalDetailsKv
    extends State<CharacteristicsAdditionalDetailsKv> {
  TextEditingController textEditingControllerKey = TextEditingController();
  TextEditingController textEditingControllerValue = TextEditingController();
  final CharacteristicsMasterController charMasterController = Get.find();
  int totalSize = 0;
  String selectedValue = '';
  String characteristic = '';
  late CharacteristicsMaster charMaster;

  @override
  void initState() {
    textEditingControllerKey.text = widget.initKey ?? '';
    textEditingControllerValue.text = widget.initValue ?? '';
    // characteristic =
    //     charMasterController.charMaster[widget.indexOfCharacteristics].name;
    // charMaster = charMasterController.charMaster[widget.indexOfCharacteristics];
    // totalSize = charMaster.values.length;
    //
    // final charList = Constants
    //     .template
    //     .dependencies?[widget.dependencyCurrentIndex]
    //     .areas?[widget.areaCurrentIndex]
    //     .characteristics;
    // if (charList != null && charList.isNotEmpty) {
    //   charList.map((e) {
    //     if (e.name == characteristic) {
    //       selectedValue = e.value!;
    //     }
    //   }).toList();
    // }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      surfaceTintColor: Colors.white,
      scrollable: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      title: Text(
        'Additional Details',
        style: TextConstants.bodyTextStyle4.copyWith(fontSize: 18),
      ),
      content: SizedBox(
        width: 0.75 * MediaQuery.of(context).size.width,
        child: Column(
          children: [
            TextFormField(
              controller: textEditingControllerKey,
              cursorColor: Colors.black,
              decoration: InputDecoration(
                hintText: 'Add Characteristic',
                hintStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Colors.black.withOpacity(0.3),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: const BorderSide(
                        width: 0.5, color: Color.fromRGBO(166, 166, 166, 1))),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: const BorderSide(
                        width: 0.5, color: Color.fromRGBO(166, 166, 166, 1))),
              ),
              // onFieldSubmitted: (val) {
              //   charMaster.values.add(val);
              //   totalSize++;
              //   debugPrint('on submit $val');
              //   // CharacteristicsModel()
              //   //     .characteristics[widget.indexOfCharacteristics]
              //   //     .characteristicsDetails
              //   //     .add({val: false});
              //   // textEditingController.clear();
              //   setState(() {});
              // },
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: textEditingControllerValue,
              cursorColor: Colors.black,
              decoration: InputDecoration(
                hintText: 'Add Detail',
                hintStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Colors.black.withOpacity(0.3),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: const BorderSide(
                        width: 0.5, color: Color.fromRGBO(166, 166, 166, 1))),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: const BorderSide(
                        width: 0.5, color: Color.fromRGBO(166, 166, 166, 1))),
              ),
              // onFieldSubmitted: (val) {
              //   charMaster.values.add(val);
              //   totalSize++;
              //   debugPrint('on submit $val');
              //   // CharacteristicsModel()
              //   //     .characteristics[widget.indexOfCharacteristics]
              //   //     .characteristicsDetails
              //   //     .add({val: false});
              //   // textEditingController.clear();
              //   setState(() {});
              // },
            ),
            //
            // Column(
            //   children: charMaster.values.map((e) {
            //     int indexOfAdditionalDetails = charMaster.values.indexOf(e);
            //     return Column(
            //       children: [
            //         Row(
            //           children: [
            //             Checkbox(
            //                 visualDensity: const VisualDensity(horizontal: -4),
            //                 value: selectedValue == e,
            //                 onChanged: (bool? val) {
            //                   selectedValue = e;
            //                   setState(() {});
            //
            //                   Constants
            //                       .template
            //                       .dependencies![widget.dependencyCurrentIndex]
            //                       .areas![widget.areaCurrentIndex]
            //                       .characteristics = Constants
            //                           .template
            //                           .dependencies![
            //                               widget.dependencyCurrentIndex]
            //                           .areas![widget.areaCurrentIndex]
            //                           .characteristics ??
            //                       [];
            //
            //                   final charIndex = Constants
            //                       .template
            //                       .dependencies![widget.dependencyCurrentIndex]
            //                       .areas![widget.areaCurrentIndex]
            //                       .characteristics!
            //                       .indexWhere((element) =>
            //                           element.name == characteristic);
            //
            //                   if (charIndex == -1) {
            //                     Constants
            //                         .template
            //                         .dependencies?[
            //                             widget.dependencyCurrentIndex]
            //                         .areas?[widget.areaCurrentIndex]
            //                         .characteristics!
            //                         .add(Characteristics(
            //                             name: characteristic, value: e));
            //                   } else {
            //                     Constants
            //                         .template
            //                         .dependencies?[
            //                             widget.dependencyCurrentIndex]
            //                         .areas?[widget.areaCurrentIndex]
            //                         .characteristics![charIndex]
            //                         .value = e;
            //                   }
            //
            //                   Constants.myLocalDB.put(
            //                       Constants.currentTemplateId,
            //                       Constants.template.toJson());
            //                   textEditingController.text = "";
            //                   Debug("template_character", [
            //                     Constants.currentTemplateId,
            //                     Constants.template.toJson()
            //                   ]);
            //                   Get.back();
            //                   Get.back();
            //                   widget.callBack.call();
            //                 }),
            //             const SizedBox(width: 10),
            //             Text(e, style: setTextStyle(15, FontWeight.w600))
            //           ],
            //         ),
            //         if (indexOfAdditionalDetails + 1 != totalSize)
            //           const Divider(height: 1)
            //       ],
            //     );
            //   }).toList(),
            // ),
            //
          ],
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () {
            popScreen(context);
          },
          child: Text(
            'Cancel',
            style: setTextStyle(15, FontWeight.w400),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () {
            Constants.template.dependencies![widget.dependencyCurrentIndex]
                .areas![widget.areaCurrentIndex].characteristics = Constants
                    .template
                    .dependencies![widget.dependencyCurrentIndex]
                    .areas![widget.areaCurrentIndex]
                    .characteristics ??
                [];

            final charIndex = Constants
                .template
                .dependencies![widget.dependencyCurrentIndex]
                .areas![widget.areaCurrentIndex]
                .characteristics!
                .indexWhere(
                    (element) => element.name == textEditingControllerKey.text);

            if (charIndex == -1) {
              Constants.template.dependencies?[widget.dependencyCurrentIndex]
                  .areas?[widget.areaCurrentIndex].characteristics!
                  .add(Characteristics(
                      name: textEditingControllerKey.text,
                      value: textEditingControllerValue.text,
                      isCustom: true));
            } else {
              Constants
                  .template
                  .dependencies?[widget.dependencyCurrentIndex]
                  .areas?[widget.areaCurrentIndex]
                  .characteristics![charIndex]
                  .value = textEditingControllerValue.text;
            }

            Constants.myLocalDB
                .put(Constants.currentTemplateId, Constants.template.toJson());
            textEditingControllerKey.text = "";
            textEditingControllerValue.text = "";
            Debug("template_character",
                [Constants.currentTemplateId, Constants.template.toJson()]);
            if (widget.initKey == null) Get.back();
            Get.back();
            widget.callBack.call();
          },
          child: Text(
            'Save',
            style: setTextStyle(15, FontWeight.w700, AppColors.primary),
          ),
        ),
      ],
    );
  }
}
