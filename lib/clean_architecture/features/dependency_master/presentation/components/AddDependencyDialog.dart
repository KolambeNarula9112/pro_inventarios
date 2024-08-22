import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/features/dependency_master/presentation/controllers/dependency_master_controller.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../pages/tabPages/Dependencies/add_new.dart';
import '../../../../../utility/constants.dart';
import '../../../../../widgets/text_style.dart';
import '../../../../core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/features/template/presentation/views/add_new.dart' as temp;

class AddDependencyDialog extends StatefulWidget {
  final Function callback;
  final String? type;

  const AddDependencyDialog({super.key, required this.callback, this.type});

  @override
  State<AddDependencyDialog> createState() => _AddDependencyDialog();
}

class _AddDependencyDialog extends State<AddDependencyDialog> {
  TextEditingController nameController = TextEditingController();
  final DependencyMasterController dependencyMasterController = Get.find();
  int totalItems = 0;
  int itemCount = 0;
  int itemCountCd = 0;
  int totalItemsCd = 0;
  List<String> selectedDependency = [];

  selectDependency(String depName) {
    selectedDependency.contains(depName)
        ? selectedDependency.remove(depName)
        : selectedDependency.add(depName);
    setState(() {});
  }

  addDependency(String depName) {
    Dependencies dependency = Dependencies();
    dependency.name = depName;
    Constants.inspection.dependencies ??= [];
    Constants.inspection.dependencies?.add(dependency);
    Constants.myLocalDB
        .put(Constants.currentInspectionId, Constants.inspection.toJson());
  }

  addTemplateDependency(String depName) {
    Dependencies dependency = Dependencies();
    dependency.name = depName;
    Constants.template.dependencies ??= [];
    Constants.template.dependencies?.add(dependency);
    Constants.myLocalDB
        .put(Constants.currentTemplateId, Constants.template.toJson());
  }

  @override
  Widget build(BuildContext context) {
    totalItems = dependencyMasterController.depMaster.length;
    return AlertDialog(
      surfaceTintColor: Colors.white,
      scrollable: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Dependencies",
            style: TextConstants.bodyTextStyle4.copyWith(fontSize: 18),
          ),
          selectedDependency.isEmpty
              ? InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) {
                              if(widget.type != null && widget.type == 'template'){
                                return temp.AddNew(
                                  title: 'Dependencies',
                                  callback: widget.callback,
                                );
                              }else{
                                return AddNew(
                                  title: 'Dependencies',
                                  callback: widget.callback,
                                );
                              }
                            })).whenComplete(() => Get.back());

                    // showDialog(
                    //     context: context,
                    //     builder: (builder) {
                    //       return const Text("Dependency Additional Detail");
                    //     });
                  },
                  child: Icon(
                    Icons.add_circle_outline,
                    color: Colors.blue[800],
                  ))
              : SizedBox(
                  height: 25,
                  child: FilledButton(
                      style:
                          FilledButton.styleFrom(backgroundColor: Bw.lightBlue),
                      onPressed: () {
                        selectedDependency.map((e) {
                          if (widget.type != null &&
                              widget.type == 'template') {
                            addTemplateDependency(e);
                          } else {
                            addDependency(e);
                          }
                        }).toList();
                        widget.callback();
                      },
                      child: Text(
                        "Select ${selectedDependency.length}",
                        style: const TextStyle(fontSize: 17),
                      )))
        ],
      ),
      content: SizedBox(
        width: 0.75 * MediaQuery.of(context).size.width,
        child: dependencyMasterController.depMaster.isNotEmpty
            ? Column(mainAxisSize: MainAxisSize.min, children: [
                ...(Constants.commonDep.map((dep) {
                  int indexOfCommonDep = Constants.commonDep.indexOf(dep);
                  itemCountCd++;
                  return Column(children: [
                    InkWell(
                      onTap: () {
                        if (dep.name != null) {
                          selectDependency(dep.name!);
                          //addDependency(dep.name!);
                        }
                        // showDialog(
                        //     context: context,
                        //     builder: (context) {
                        //       return CommonCharacteristicsAdditionalDetails(
                        //           indexOfCharacteristics:
                        //               indexOfCommonChar,
                        //           dependencyCurrentIndex:
                        //               widget.dependencyCurrentIndex,
                        //           areaCurrentIndex:
                        //               widget.areaCurrentIndex,
                        //           callBack: widget.callBack);
                        //     });
                      },
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(dep.name ?? '',
                                style: selectedDependency.contains(dep.name)
                                    ? setTextStyle(
                                        15, FontWeight.w600, Colors.grey)
                                    : setTextStyle(15, FontWeight.w600)),
                          ),
                          // const Icon(Icons.keyboard_arrow_right_rounded)
                        ],
                      ),
                    ),
                    if (itemCountCd != totalItemsCd)
                      const Divider(
                        color: Color.fromRGBO(35, 35, 35, 0.3),
                      ),
                  ]);
                }).toList()),
                ...(dependencyMasterController.depMaster.map((e) {
                  int indexOfDependency =
                      dependencyMasterController.depMaster.indexOf(e);
                  itemCount++;
                  return Column(
                    children: [
                      InkWell(
                        onTap: () {
                          selectDependency(dependencyMasterController
                              .depMaster[indexOfDependency].name);

                          // addDependency(dependencyMasterController
                          //     .depMaster[indexOfDependency].name);
                          // Debug(
                          //     "dependencyMaster",
                          //     Dependencies(
                          //             name: dependencyMasterController
                          //                 .depMaster[indexOfDependency].name)
                          //         .toJson());

                          // Dependencies dependency = Dependencies();
                          // Debug("dependency_before_add", dependency.toJson());
                          // // dependency.name =
                          // //     '${items[i].cardName} ${items[i].count}';
                          // dependency.name = dependencyMasterController
                          //     .depMaster[indexOfDependency].name;
                          // Constants.inspection.dependencies ??= [];
                          // Constants.inspection.dependencies?.add(dependency);
                          // Debug("dependency_after_add",
                          //     Constants.inspection.dependencies?.last.toJson());
                          // Constants.myLocalDB.put(Constants.currentInspectionId,
                          //     Constants.inspection.toJson());
                          // widget.callback();

                          // showDialog(
                          //     context: context,
                          //     builder: (context) {
                          //       return Text("DependencyAdditionalDetails");
                          //     });
                        },
                        child: Row(
                          children: [
                            Expanded(
                                child: Text(e.name ?? '',
                                    style: selectedDependency.contains(e.name)
                                        ? setTextStyle(
                                            15, FontWeight.w600, Colors.grey)
                                        : setTextStyle(15, FontWeight.w600)))
                          ],
                        ),
                      ),
                      //if (itemCount != totalItems)
                      const Divider(
                        color: Color.fromRGBO(35, 35, 35, 0.3),
                      ),
                    ],
                  );
                }).toList())
              ])
            : Text(
                'Add dependency',
                style: setTextStyle(15, FontWeight.w400),
              ),
      ),
    );
  }
}
