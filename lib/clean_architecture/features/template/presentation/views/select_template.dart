import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/features/template/data/model/template_model.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectTemplate extends StatefulWidget {
  final List<TemplateModel> templateList;
  const SelectTemplate({super.key, required this.templateList});

  @override
  State<SelectTemplate> createState() =>
      _CharacteristicsAdditionalDetailsState();
}

class _CharacteristicsAdditionalDetailsState extends State<SelectTemplate> {
  TextEditingController textEditingController = TextEditingController();
  List<Map<String, dynamic>> templateSelectionStatusList = [];
  @override
  void initState() {
    widget.templateList
        .map((e) => templateSelectionStatusList
            .add({"templateId": e.id!, "name": e.name, "status": false}))
        .toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      surfaceTintColor: Colors.white,
      scrollable: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      title: Text(
        'Select Template',
        style: TextConstants.bodyTextStyle4.copyWith(fontSize: 18),
      ),
      content: SizedBox(
        width: 0.75 * MediaQuery.of(context).size.width,
        child: Column(
            children: templateSelectionStatusList
                .map(
                  (e) => Row(
                    children: [
                      Checkbox(
                          visualDensity: const VisualDensity(horizontal: -4),
                          value: e['status'],
                          onChanged: (bool? val) {
                            e['status'] = val!;
                            setState(() {});
                          }),
                      const SizedBox(width: 10),
                      Text(e['name'], style: setTextStyle(15, FontWeight.w600))
                    ],
                  ),
                )
                .toList()),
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
            templateSelectionStatusList.map((e) {
              if (e['status']) {
                dynamic temp = Constants.myLocalDB.get(e['templateId']);
                Debug("template_to_be_assigned", temp);
                if (temp != null) {
                  temp['id'] = e['id'];
                  temp['name'] = e['name'];
                  temp['addedAt'] = DateTime
                      .now(); // dummy date just for null hack not in use
                  Constants.template = TemplateModel.fromMap(temp);
                  if (Constants.template.dependencies != null ||
                      Constants.template.dependencies!.isNotEmpty) {
                    List<Dependencies> dependencyList = [];
                    Constants.template.dependencies!
                        .map((e) => dependencyList.add(e))
                        .toList();
                    Constants.inspection.dependencies ??= [];
                    Constants.inspection.dependencies!.addAll(dependencyList);
                    Constants.myLocalDB.put(Constants.currentInspectionId,
                        Constants.inspection.toJson());
                    Debug("assigned_template",
                        [Constants.inspection, dependencyList]);
                    Get.back();
                    Get.dialog(const AlertDialog(
                      title: Text(
                        "Template Assigned Successfully",
                        style: TextStyle(fontSize: 14),
                      ),
                    ));
                  }
                } else {
                  Get.dialog(const AlertDialog(
                    title: Text(
                      "Empty Template",
                      style: TextStyle(fontSize: 14),
                    ),
                  ));
                }
              }
            }).toList();
          },
          child: Text(
            'Assign',
            style: setTextStyle(15, FontWeight.w700, AppColors.primary),
          ),
        ),
      ],
    );
  }
}
