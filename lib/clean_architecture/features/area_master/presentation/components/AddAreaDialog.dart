import 'package:fabioo/clean_architecture/features/area_master/presentation/controllers/area_master_controller.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../pages/tabPages/Dependencies/add_new.dart';
import '../../../../../utility/constants.dart';
import '../../../../core/utils/debugger.dart';

class AddAreaDialog extends StatefulWidget {
  final int dependencyCurrentIndex;
  final Function callback;

  const AddAreaDialog(
      {super.key,
      required this.callback,
      required this.dependencyCurrentIndex});

  @override
  State<AddAreaDialog> createState() => _AddAreaDialog();
}

class _AddAreaDialog extends State<AddAreaDialog> {
  TextEditingController nameController = TextEditingController();
  final AreaMasterController areaMasterController = Get.find();
  int totalItems = 0;
  int itemCount = 0;
  int itemCountCa = 0;
  int totalItemsCa = 0;
  addArea(String areaName) {
    Areas area = Areas();
    Debug("area_before_add", area.toJson());
    area.name = areaName;
    Constants.inspection.dependencies![widget.dependencyCurrentIndex].areas ??=
        [];
    Constants.inspection.dependencies![widget.dependencyCurrentIndex].areas
        ?.add(area);
    Debug(
        "area_after_add",
        Constants
            .inspection.dependencies![widget.dependencyCurrentIndex].areas?.last
            .toJson());
    Constants.myLocalDB
        .put(Constants.currentInspectionId, Constants.inspection.toJson());
    widget.callback();
  }

  @override
  Widget build(BuildContext context) {
    totalItems = areaMasterController.areaMaster.length;
    return AlertDialog(
      surfaceTintColor: Colors.white,
      scrollable: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Areas",
            style: TextConstants.bodyTextStyle4.copyWith(fontSize: 18),
          ),
          InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => AddNew(
                          callback: widget.callback,
                          title: Constants
                                  .inspection
                                  .dependencies?[widget.dependencyCurrentIndex]
                                  .name ??
                              '',
                          currentIndex:
                              widget.dependencyCurrentIndex))).whenComplete(
                  () => Get.back());
              // nextScreen(
              //     context,
              //     AddNew(
              //         callback: callbackFunction,
              //         title:
              //             Constants.inspection.dependencies?[currentIndex].name ??
              //                 '',
              //         currentIndex: currentIndex));
            },
            child: Icon(
              Icons.add_circle_outline,
              color: Colors.blue[800],
            ),
          )
        ],
      ),
      content: SizedBox(
        width: 0.75 * MediaQuery.of(context).size.width,
        child: areaMasterController.areaMaster.isNotEmpty
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ...(Constants.commonArea.map((area) {
                    int indexOfCommonArea = Constants.commonArea.indexOf(area);
                    itemCountCa++;
                    return Column(children: [
                      InkWell(
                        onTap: () {
                          if (area.name != null) {
                            addArea(area.name!);
                          }
                        },
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                area.name ?? '',
                                style: setTextStyle(15, FontWeight.w600),
                              ),
                            ),
                            // const Icon(Icons.keyboard_arrow_right_rounded)
                          ],
                        ),
                      ),
                      if (itemCountCa != totalItemsCa)
                        const Divider(
                          color: Color.fromRGBO(35, 35, 35, 0.3),
                        ),
                    ]);
                  }).toList()),
                  ...(areaMasterController.areaMaster.map((e) {
                    int indexOfArea =
                        areaMasterController.areaMaster.indexOf(e);
                    itemCount++;
                    return Column(
                      children: [
                        InkWell(
                          onTap: () {
                            addArea(areaMasterController
                                .areaMaster[indexOfArea].name);
                          },
                          child: Row(
                            children: [
                              Expanded(
                                  child: Text(e.name ?? '',
                                      style: setTextStyle(15, FontWeight.w600)))
                            ],
                          ),
                        ),
                        //if (itemCount != totalItems)
                        const Divider(
                          color: Color.fromRGBO(35, 35, 35, 0.3),
                        ),
                      ],
                    );
                  }).toList()),
                ],
              )
            : Text(
                'Add area',
                style: setTextStyle(15, FontWeight.w400),
              ),
      ),
    );
  }
}
