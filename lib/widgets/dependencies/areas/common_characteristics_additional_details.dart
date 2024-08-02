import 'package:fabioo/model/inspectionModel/dependencies.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class CommonCharacteristicsAdditionalDetails extends StatefulWidget {
  final bool isEdit;
  final int indexOfCharacteristics, dependencyCurrentIndex, areaCurrentIndex;
  final Function callBack;

  const CommonCharacteristicsAdditionalDetails(
      {super.key,
      this.isEdit = false,
      required this.indexOfCharacteristics,
      required this.dependencyCurrentIndex,
      required this.areaCurrentIndex,
      required this.callBack});
  @override
  State<CommonCharacteristicsAdditionalDetails> createState() =>
      _CommonCharacteristicsAdditionalDetails();
}

class _CommonCharacteristicsAdditionalDetails
    extends State<CommonCharacteristicsAdditionalDetails> {
  TextEditingController textEditingController = TextEditingController();
  int totalSize = 0;
  String selectedValue = '';
  String characteristic = '';
  late Characteristics commonCharacteristics;
  @override
  void initState() {
    commonCharacteristics = Constants.commonChar[widget.indexOfCharacteristics];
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
              controller: textEditingController,
              cursorColor: Colors.black,
              decoration: InputDecoration(
                hintText: 'Add New',
                hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.black.withOpacity(0.3)),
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
              onFieldSubmitted: (val) {
                setState(() {});
              },
            ),
            const SizedBox(height: 10),
            Column(
              children: [
                Row(
                  children: [
                    Checkbox(
                        visualDensity: const VisualDensity(horizontal: -4),
                        value: selectedValue == commonCharacteristics.value,
                        onChanged: (bool? val) {
                          selectedValue = commonCharacteristics.value!;
                          setState(() {});

                          Constants
                              .inspection
                              .dependencies![widget.dependencyCurrentIndex]
                              .areas![widget.areaCurrentIndex]
                              .characteristics = Constants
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
                              .indexWhere(
                                  (e) => e.name == commonCharacteristics.name);

                          if (charIndex == -1) {
                            Constants
                                .inspection
                                .dependencies?[widget.dependencyCurrentIndex]
                                .areas?[widget.areaCurrentIndex]
                                .characteristics!
                                .add(Characteristics(
                                    name: commonCharacteristics.name,
                                    value: commonCharacteristics.value,
                                    charMasterIndex:
                                        widget.indexOfCharacteristics,
                                    isCommon: true));
                          } else {
                            Constants
                                .inspection
                                .dependencies?[widget.dependencyCurrentIndex]
                                .areas?[widget.areaCurrentIndex]
                                .characteristics![charIndex]
                                .value = commonCharacteristics.value;
                          }
                          Constants.myLocalDB.put(Constants.currentInspectionId,
                              Constants.inspection.toJson());
                          if (widget.isEdit == false) Get.back();
                          Get.back();
                          widget.callBack.call();
                        }),
                    const SizedBox(width: 10),
                    Text(
                      commonCharacteristics.value ?? '',
                      style: setTextStyle(15, FontWeight.w600),
                    )
                  ],
                )
              ],
            )
            // if (inde + 1 != totalSize)
            //   const Divider(height: 1)
          ],
        ),
      ),
    );
  }
}
