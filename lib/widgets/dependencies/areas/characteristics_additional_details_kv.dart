import 'dart:convert';

import 'package:fabioo/clean_architecture/features/characteristics_master/domain/entity/characteristics_master.dart';
import 'package:fabioo/model/dependenciesModel/characteristics_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../clean_architecture/core/utils/full_screen_keyboard.dart';
import '../../../clean_architecture/features/characteristics_master/presentation/controllers/characteristics_master.dart';
import '../../../model/inspectionModel/dependencies.dart';
import '../../../utility/constants.dart';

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
      _CharacteristicsAdditionalDetailsStateKv();
}

class _CharacteristicsAdditionalDetailsStateKv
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
    //     .inspection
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
              showCursor: true,
              readOnly: true,
              controller: textEditingControllerKey,
              onTap: () {
                fullScreenKeyboard(context, textEditingControllerKey.text,
                    (text) {
                  textEditingControllerKey.text = text;
                });
              },
              cursorColor: Colors.black,
              decoration: InputDecoration(
                hintText: 'Add Characteristics',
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
              showCursor: true,
              readOnly: true,
              controller: textEditingControllerValue,
              onTap: () {
                fullScreenKeyboard(context, textEditingControllerValue.text,
                    (text) {
                  textEditingControllerValue.text = text;
                });
              },
              cursorColor: Colors.black,
              decoration: InputDecoration(
                hintText: 'Add Value',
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
            //                       .inspection
            //                       .dependencies![widget.dependencyCurrentIndex]
            //                       .areas![widget.areaCurrentIndex]
            //                       .characteristics = Constants
            //                           .inspection
            //                           .dependencies![
            //                               widget.dependencyCurrentIndex]
            //                           .areas![widget.areaCurrentIndex]
            //                           .characteristics ??
            //                       [];
            //
            //                   final charIndex = Constants
            //                       .inspection
            //                       .dependencies![widget.dependencyCurrentIndex]
            //                       .areas![widget.areaCurrentIndex]
            //                       .characteristics!
            //                       .indexWhere((element) =>
            //                           element.name == characteristic);
            //
            //                   if (charIndex == -1) {
            //                     Constants
            //                         .inspection
            //                         .dependencies?[
            //                             widget.dependencyCurrentIndex]
            //                         .areas?[widget.areaCurrentIndex]
            //                         .characteristics!
            //                         .add(Characteristics(
            //                             name: characteristic, value: e));
            //                   } else {
            //                     Constants
            //                         .inspection
            //                         .dependencies?[
            //                             widget.dependencyCurrentIndex]
            //                         .areas?[widget.areaCurrentIndex]
            //                         .characteristics![charIndex]
            //                         .value = e;
            //                   }
            //
            //                   Constants.myLocalDB.put(
            //                       Constants.currentInspectionId,
            //                       Constants.inspection.toJson());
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
            // final commonCharacteristics =
            //     Constants.myLocalDB.get(Constants.commonCharKey);
            // final List<Characteristics> commonChar = [];
            // if (commonCharacteristics != null) {
            //   final commonCharacteristicsJson =
            //       jsonDecode(commonCharacteristics);
            //   (commonCharacteristicsJson as List).map((e) {
            //     commonChar.add(Characteristics.fromJson(e));
            //   }).toList();
            // }

            Constants.inspection.dependencies![widget.dependencyCurrentIndex]
                .areas![widget.areaCurrentIndex].characteristics = Constants
                    .inspection
                    .dependencies![widget.dependencyCurrentIndex]
                    .areas![widget.areaCurrentIndex]
                    .characteristics ??
                [];

            final charIndex = Constants
                .inspection
                .dependencies![widget.dependencyCurrentIndex]
                .areas![widget.areaCurrentIndex]
                .characteristics!
                .indexWhere((element) =>
                    element.name == textEditingControllerKey.text.trim());

            final commonCharIndex = Constants.commonChar.indexWhere(
                (e) => e.name == textEditingControllerKey.text.trim());

            if (commonCharIndex == -1) {
              Constants.commonChar.add(Characteristics(
                  name: textEditingControllerKey.text,
                  value: textEditingControllerValue.text,
                  isCustom: true));
            } else {
              Constants.commonChar[commonCharIndex].value =
                  textEditingControllerValue.text;
            }

            Constants.myLocalDB.put(
                Constants.commonCharKey,
                jsonEncode(
                    Constants.commonChar.map((e) => e.toJson()).toList()));

            if (charIndex == -1) {
              Constants.inspection.dependencies?[widget.dependencyCurrentIndex]
                  .areas?[widget.areaCurrentIndex].characteristics!
                  .add(Characteristics(
                      name: textEditingControllerKey.text,
                      value: textEditingControllerValue.text,
                      isCustom: true));
            } else {
              Constants
                  .inspection
                  .dependencies?[widget.dependencyCurrentIndex]
                  .areas?[widget.areaCurrentIndex]
                  .characteristics![charIndex]
                  .value = textEditingControllerValue.text;
            }

            Constants.myLocalDB.put(
                Constants.currentInspectionId, Constants.inspection.toJson());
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
