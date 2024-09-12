import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/text.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/clean_architecture/features/template/data/model/template_model.dart';
import 'package:fabioo/clean_architecture/features/template/presentation/views/add_new.dart';
import 'package:fabioo/clean_architecture/features/template/presentation/views/characteristics_additional_details.dart';
import 'package:fabioo/clean_architecture/features/template/presentation/views/characteristics_additional_details_kv.dart';
import 'package:fabioo/clean_architecture/presentation/appbar.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/common_drawer.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';
import 'package:fabioo/widgets/drawer/drawer.dart';
import 'package:get/get.dart';
import '../../../../../component/popupmenu/popup_dependency.dart';
import '../../../../../model/dependenciesModel/dependencies_types_model.dart';
import '../../../../core/utils/dialog.dart';
import '../../../area_master/presentation/components/AddAreaDialog.dart';
import '../../../area_master/presentation/controllers/area_master_controller.dart';
import '../../../dependency_master/presentation/components/AddDependencyDialog.dart';
import '../../../dependency_master/presentation/controllers/dependency_master_controller.dart';
import '../../utility/edit_dialog.dart';
import 'add_template_characteristics.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart' as dep_model;

class Dependencies extends StatefulWidget {
  final TemplateModel template;

  const Dependencies({super.key, required this.template});

  @override
  State<Dependencies> createState() => _DependenciesState();
}

class _DependenciesState extends State<Dependencies> {
  final DependencyMasterController dependencyMasterController = Get.find();
  final AreaMasterController areaMasterController = Get.find();

  updateCheckboxListDep() {
    deleteCheckboxStatusDep = [];
    (Constants.template.dependencies ?? [])
        .map((e) => deleteCheckboxStatusDep.add(false))
        .toList();
  }

  updateCheckboxListArea(int index) {
    deleteCheckboxStatusArea = [];
    (Constants.template.dependencies?[index].areas ?? [])
        .map((e) => deleteCheckboxStatusArea.add(false))
        .toList();
  }

  List<bool> deleteCheckboxStatusDep = [];
  List<bool> deleteCheckboxStatusArea = [];
  bool deleteModeDep = false;
  bool deleteModeArea = false;

  @override
  void initState() {
    characteristics = Constants.template.dependencies != null &&
            Constants.template.dependencies!.isNotEmpty
        ? Constants.template.dependencies![currentIndex].areas != null &&
                Constants.template.dependencies![currentIndex].areas!.isNotEmpty
            ? Constants.template.dependencies![currentIndex]
                    .areas![areaCurrentIndex].characteristics ??
                []
            : []
        : [];
    super.initState();
    Debug("current_state", [Constants.template.dependencies, currentIndex]);
    updateCheckboxListDep();
    if ((Constants.template.dependencies ?? []).isNotEmpty) {
      updateCheckboxListArea(currentIndex);
    }
    Debug("characteristics", characteristics);
  }

  callbackFunction() {
    setState(() {});
  }

  callBack() {
    List<Characteristics>? tempCharacteristics;
    tempCharacteristics = Constants.template.dependencies?[currentIndex]
        .areas?[areaCurrentIndex].characteristics;
    if (tempCharacteristics != null) {
      characteristics = tempCharacteristics;
      setState(() {});
    }
  }

  TextEditingController nameController = TextEditingController();
  List<Characteristics> characteristics = [];
  int currentIndex = 0; // dependency current index
  int areaCurrentIndex = 0; // area current index
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: MyAppBar(
        title: widget.template.name!,
        inspection: widget.template,
      ),
      drawer: const CommonDrawer(),
      body: SafeArea(
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Stack(children: [
            Card(
                child: Container(
              color: Colors.transparent,
              // width: 180,
              width: MediaQuery.of(context).size.shortestSide < 600
                  ? 0.235 * screenWidth
                  : 0.05 * screenWidth,
              child: Column(children: [
                Padding(
                  padding: const EdgeInsets.only(left: 1),
                  child: ListTile(
                    leading: deleteModeDep == true
                        ? Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: InkWell(
                              onTap: () => PopupMenuWidget.showPopupMenu(
                                  context, (String title) {
                                switch (title) {
                                  case 'Delete':
                                    if (deleteModeDep == true) {
                                      //deleteCheckboxStatus
                                      final deleteSelected =
                                          deleteCheckboxStatusDep
                                              .where((e) => e == true);
                                      if (deleteSelected.isEmpty) {
                                        setState(() {
                                          deleteModeDep = !deleteModeDep;
                                        });
                                        Get.back();
                                        return;
                                      }

                                      Get.back();
                                      return deleteDialog(context, () {
                                        // deleteCheckboxStatus.map((e) {
                                        //   int index =
                                        //       deleteCheckboxStatus
                                        //           .indexOf(e);
                                        //   Debug("dep_index", index);
                                        //   if (deleteCheckboxStatus[
                                        //       index]) {
                                        //     updateDependencyType(
                                        //         Constants
                                        //             .inspection
                                        //             .dependencies![
                                        //                 index]
                                        //             .type!);
                                        //     Constants.inspection
                                        //         .dependencies
                                        //         ?.removeAt(index);
                                        //   }
                                        // }).toList();

                                        Constants.template.dependencies =
                                            (Constants.template.dependencies ??
                                                    [])
                                                .where((e) {
                                          final index = Constants
                                              .template.dependencies!
                                              .indexOf(e);
                                          if (deleteCheckboxStatusDep[index]) {
                                            updateDependencyType(
                                                Constants.template
                                                    .dependencies![index].type!,
                                                isTemplate: true);
                                            return false;
                                          } else {
                                            return true;
                                          }
                                        }).toList();

                                        updateCheckboxListDep();

                                        Constants.myLocalDB.put(
                                            Constants.currentTemplateId,
                                            Constants.template.toJson());
                                        setState(() {
                                          deleteModeDep = !deleteModeDep;
                                        });
                                        currentIndex = 0;
                                        areaCurrentIndex = 0;
                                      });
                                    } else {
                                      setState(() {
                                        deleteModeDep = !deleteModeDep;
                                      });
                                    }
                                    Get.back();
                                    break;
                                  case 'Duplicate':
                                    final deleteSelected =
                                        deleteCheckboxStatusDep
                                            .where((e) => e == true)
                                            .toList();
                                    if (deleteSelected.isEmpty) {
                                      setState(() {
                                        deleteModeDep = !deleteModeDep;
                                      });
                                      Get.back();
                                      return;
                                    }
                                    Constants.template.dependencies =
                                        (Constants.template.dependencies ?? [])
                                            .expand((e) {
                                      int index = Constants
                                          .template.dependencies!
                                          .indexOf(e);
                                      if (deleteCheckboxStatusDep[index]) {
                                        updateDependencyType(
                                            Constants.template
                                                .dependencies![index].type!,
                                            type: 'dependencies',
                                            isRemove: false,
                                            isTemplate: true);

                                        final cardName = Constants.template
                                            .dependencies![index].name!;
                                        final cardType = Constants.template
                                            .dependencies![index].type!;

                                        final newElement =
                                            dep_model.Dependencies(
                                          name: cardName,
                                          type: cardType,
                                        );

                                        addMasterArea(cardType, newElement.id!,
                                            areaMasterController.areaMaster);

                                        return [e, newElement];
                                      } else {
                                        return [e];
                                      }
                                    }).toList();

                                    updateCheckboxListDep();

                                    Constants.myLocalDB.put(
                                        Constants.currentTemplateId,
                                        Constants.template.toJson());
                                    setState(() {
                                      deleteModeDep = !deleteModeDep;
                                    });
                                    Get.back();
                                    break;
                                }
                              }, left: screenWidth * 0.02),
                              child: const Icon(
                                Icons.more_vert_outlined,
                                color: Bw.pureWhite,
                                size: 15,
                              ),
                            ),
                          )
                        : null,
                    tileColor: Bw.deepBlue,
                    shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(7))),
                    contentPadding: EdgeInsetsDirectional.symmetric(
                      horizontal: 0.02 * screenWidth,
                      vertical: -0.2 * screenHeight,
                    ),
                    visualDensity: const VisualDensity(
                      horizontal: 0,
                      vertical: -4,
                    ),
                    title: Text(
                      deleteModeDep == true
                          ? 'Dependencies'.trr.truncateE(max: 10, suffix: '...')
                          : 'Dependencies'.trr,
                      style: TextConstants.headingTextStyle3.copyWith(
                        fontSize: 0.015 * screenWidth,
                        color: AppColors.white,
                      ),
                    ),
                    trailing: InkWell(
                      onTap: () => setState(() {
                        deleteModeDep = !deleteModeDep;
                      }),
                      child: deleteModeDep
                          ? const Padding(
                              padding: EdgeInsets.all(6.0),
                              child: Icon(
                                Icons.check_outlined,
                                color: Bw.pureWhite,
                                size: 15,
                              ),
                            )
                          : const Padding(
                              padding: EdgeInsets.all(6.0),
                              child: Icon(
                                Icons.edit,
                                color: Bw.pureWhite,
                                size: 15,
                              ),
                            ),
                    ),
                  ),
                ),
                Expanded(
                  child: ReorderableListView(
                      physics: const ClampingScrollPhysics(),
                      shrinkWrap: true,
                      onReorder: (int oldIndex, int newIndex) {
                        setState(() {
                          if (oldIndex < newIndex) {
                            newIndex -= 1;
                          }
                          final item = Constants.template.dependencies
                              ?.removeAt(oldIndex);
                          if (item != null) {
                            Constants.template.dependencies
                                ?.insert(newIndex, item);
                          }
                          updateCheckboxListDep();
                          Constants.myLocalDB.put(Constants.currentTemplateId,
                              Constants.template.toJson());
                        });
                      },
                      children: [
                        for (int i = 0;
                            i < (Constants.template.dependencies ?? []).length;
                            i++)
                          Column(
                            key: ValueKey(i),
                            children: [
                              InkWell(
                                  onTap: () {
                                    currentIndex = i;
                                    characteristics = Constants
                                                    .template.dependencies !=
                                                null &&
                                            Constants.template.dependencies!
                                                .isNotEmpty
                                        ? Constants
                                                        .template
                                                        .dependencies![
                                                            currentIndex]
                                                        .areas !=
                                                    null &&
                                                Constants
                                                    .template
                                                    .dependencies![currentIndex]
                                                    .areas!
                                                    .isNotEmpty
                                            ? Constants
                                                    .template
                                                    .dependencies![currentIndex]
                                                    .areas![areaCurrentIndex]
                                                    .characteristics ??
                                                []
                                            : []
                                        : [];
                                    Debug(
                                        "area_area",
                                        Constants.template
                                            .dependencies?[currentIndex].areas);
                                    setState(() {});
                                    // debugPrint(
                                    //     '!@#2 ${Constants.myLocalDB.get('dependencies')[i]}');
                                    // nextScreen(
                                    //     context, DependenciesDetails(currentIndex: i));
                                  },
                                  child: Container(
                                    height: 30,
                                    margin: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                        color: i == currentIndex
                                            ? Bw.lightBlue
                                            : Colors.transparent,
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(7))),
                                    child: Row(
                                      children: <Widget>[
                                        deleteModeDep
                                            ? Checkbox(
                                                activeColor: Bw.lightBlue,
                                                value:
                                                    deleteCheckboxStatusDep[i],
                                                onChanged: (bool? newValue) =>
                                                    setState(() {
                                                  deleteCheckboxStatusDep[i] =
                                                      newValue ?? false;
                                                }),
                                              )
                                            : const SizedBox(
                                                width: 20,
                                                height: 50,
                                              ),
                                        Expanded(
                                            child: futureText(
                                          Constants.template.dependencies?[i]
                                                  .name ??
                                              '',
                                          style: TextConstants
                                              .subheadingTextStyle1
                                              .copyWith(
                                                  color: i == currentIndex
                                                      ? Bw.pureWhite
                                                      : Bw.lightBlue,
                                                  fontSize: 0.013 * screenWidth,
                                                  fontWeight: FontWeight.w700),
                                        )),
                                        deleteModeDep
                                            ? InkWell(
                                                onTap: () {},
                                                child: const Icon(
                                                  Icons.edit_outlined,
                                                  size: 20,
                                                ),
                                              )
                                            : Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 20.0),
                                                child: Icon(
                                                  Icons.arrow_forward_ios,
                                                  size: 0.015 * screenWidth,
                                                  color: Bw.lightBlue,
                                                ),
                                              ),
                                      ],
                                    ),
                                  )
/*
                                    ListTile(
                                      minTileHeight: 10,
                                      visualDensity: const VisualDensity(
                                        horizontal: 0,
                                        vertical: -4,
                                      ),
                                      title: Text(
                                        (Constants.template.dependencies?[i]
                                            .name ??
                                            '')
                                            .truncate(max: 20, suffix: '...'),
                                        style: TextConstants
                                            .subheadingTextStyle1
                                            .copyWith(
                                            color: i == currentIndex
                                                ? Bw.pureWhite
                                                : Bw.lightBlue,
                                            fontSize: 0.013 * screenWidth,
                                            fontWeight: FontWeight.w700),
                                      ),
                                      trailing: Icon(
                                        weight: 5,
                                        Icons.arrow_forward_ios,
                                        size: 0.013 * screenWidth,
                                        color: i == currentIndex
                                            ? Bw.pureWhite
                                            : Bw.lightBlue,
                                      ),
                                    ),
                                  ),
                                ),
                                if (i + 1 !=
                                    (Constants.template.dependencies ?? [])
                                        .length)
                                  Divider(
                                    color: Colors.grey[350],
                                    height: 0,
                                  )
                              ],
                            )
                        ])
*/
/*
    ListView(
      //physics: const NeverScrollableScrollPhysics(),
      //shrinkWrap: true,
      children: [
        for (int i = 0;
            i <
                (Constants.template.dependencies ?? [])
                    .length;
            i++)
          Column(
            children: [
              InkWell(
                onLongPress: () {
                  showDialog(
                      context: context,
                      builder: (context) => EditDialog(
                          type: 'dependency',
                          value: Constants.template
                                  .dependencies?[i].name ??
                              '',
                          onSave: (String updatedValue) {
                            setState(() {
                              Characteristics
                                  newCharacteristic =
                                  Characteristics.fromJson(
                                      {'name': updatedValue});
                              Constants
                                  .template
                                  .dependencies![Constants
                                      .template.dependencies!
                                      .indexWhere((element) =>
                                          element.name ==
                                          Constants
                                              .template
                                              .dependencies?[
                                                  i]
                                              .name)]
                                  .name = updatedValue;

                              Constants.myLocalDB.put(
                                  Constants.currentTemplateId,
                                  Constants.template
                                      .toJson());
                            });

                            popScreen(context);
                          }));
                },
                onTap: () {
                  currentIndex = i;
                  characteristics = Constants
                                  .template.dependencies !=
                              null &&
                          Constants.template.dependencies!
                              .isNotEmpty
                      ? Constants
                                      .template
                                      .dependencies![
                                          currentIndex]
                                      .areas !=
                                  null &&
                              Constants
                                  .template
                                  .dependencies![currentIndex]
                                  .areas!
                                  .isNotEmpty
                          ? Constants
                                  .template
                                  .dependencies![currentIndex]
                                  .areas![areaCurrentIndex]
                                  .characteristics ??
                              []
                          : []
                      : [];
                  Debug(
                      "area_area",
                      Constants.template
                          .dependencies?[currentIndex].areas);
                  setState(() {});
                  // debugPrint(
                  //     '!@#2 ${Constants.myLocalDB.get('dependencies')[i]}');
                  // nextScreen(
                  //     context, DependenciesDetails(currentIndex: i));
                },
                child: Container(
                  height: 30,
                  margin: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      color: i == currentIndex
                          ? Bw.lightBlue
                          : Colors.transparent,
                      borderRadius: const BorderRadius.all(
                          Radius.circular(7))),
                  child: ListTile(
                    minTileHeight: 10,
                    visualDensity: const VisualDensity(
                      horizontal: 0,
                      vertical: -4,
                    ),
                    title: Text(
                      (Constants.template.dependencies?[i]
                                  .name ??
                              '')
                          .truncate(max: 20, suffix: '...'),
                      style: TextConstants
                          .subheadingTextStyle1
                          .copyWith(
                              color: i == currentIndex
                                  ? Bw.pureWhite
                                  : Bw.lightBlue,
                              fontSize: 0.013 * screenWidth,
                              fontWeight: FontWeight.w700),
                    ),
                    trailing: Icon(
                      weight: 5,
                      Icons.arrow_forward_ios,
                      size: 0.013 * screenWidth,
                      color: i == currentIndex
                          ? Bw.pureWhite
                          : Bw.lightBlue,
                    ),
                  ),
                ),
              ),
              if (i + 1 !=
                  (Constants.template.dependencies ?? [])
                      .length)
                Divider(
                  color: Colors.grey[350],
                  height: 0,
                )
            ],
          ),
      ],
    ),
*/

                                  ),
                            ],
                          ),
                      ]),
                ),
              ]),
            )),
            Positioned(
              bottom: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.only(right: 20, bottom: 20),
                child: SizedBox(
                  height: 0.09 * screenHeight,
                  width: 0.045 * screenWidth,
                  child: FloatingActionButton(
                    heroTag: "dependencies",
                    onPressed: () {
                      // showDialog(
                      //     context: context,
                      //     builder: (context) {
                      //       return AddDependencyDialog(callback: () {
                      //         //updateCheckboxList();
                      //         setState(() {});
                      //         Get.back();
                      //       },type: 'template');
                      //     });
                      nextScreen(
                          context,
                          AddNew(
                            isTemplate: true,
                            title: 'Dependencies',
                            callback: () {
                              updateCheckboxListDep();
                              setState(() {});
                            },
                          ));
                    },
                    backgroundColor: Bw.lightBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100.0),
                    ),
                    child: const Icon(
                      color: Bw.pureWhite,
                      Icons.add,
                    ),
                  ),
                ),
              ),
            ),
          ]),
          const SizedBox(width: 3),

          Stack(
            children: [
              Card(
                child: Container(
                  color: Colors.transparent,
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.235 * screenWidth
                      : 0.05 * screenWidth,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 1),
                        child: ListTile(
                          leading: deleteModeArea == true
                              ? Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: InkWell(
                                    onTap: () => PopupMenuWidget.showPopupMenu(
                                        context, (String title) {
                                      switch (title) {
                                        case 'Delete':
                                          if (deleteModeArea == true) {
                                            //deleteCheckboxStatus
                                            final deleteSelected =
                                                deleteCheckboxStatusArea
                                                    .where((e) => e == true);
                                            if (deleteSelected.isEmpty) {
                                              setState(() {
                                                deleteModeArea =
                                                    !deleteModeArea;
                                              });
                                              Get.back();
                                              return;
                                            }

                                            Get.back();
                                            return deleteDialog(context, () {
                                              // deleteCheckboxStatus.map((e) {
                                              //   int index =
                                              //       deleteCheckboxStatus
                                              //           .indexOf(e);
                                              //   Debug("dep_index", index);
                                              //   if (deleteCheckboxStatus[
                                              //       index]) {
                                              //     updateDependencyType(
                                              //         Constants
                                              //             .inspection
                                              //             .dependencies![
                                              //                 index]
                                              //             .type!);
                                              //     Constants.inspection
                                              //         .dependencies
                                              //         ?.removeAt(index);
                                              //   }
                                              // }).toList();

                                              Constants
                                                  .template
                                                  .dependencies?[currentIndex]
                                                  .areas = (Constants
                                                          .template
                                                          .dependencies?[
                                                              currentIndex]
                                                          .areas ??
                                                      [])
                                                  .where((e) {
                                                final index = Constants
                                                    .template
                                                    .dependencies![currentIndex]
                                                    .areas!
                                                    .indexOf(e);
                                                Debug(
                                                    "_updateDependencyType1", [
                                                  currentIndex,
                                                  Constants
                                                      .template
                                                      .dependencies![
                                                          currentIndex]
                                                      .areas![index]
                                                      .type!,
                                                  Constants
                                                      .template
                                                      .dependencies![
                                                          currentIndex]
                                                      .type!,
                                                  deleteCheckboxStatusArea
                                                ]);
                                                if (deleteCheckboxStatusArea[
                                                    index]) {
                                                  Debug(
                                                      "_updateDependencyType", [
                                                    currentIndex,
                                                    Constants
                                                        .template
                                                        .dependencies![
                                                            currentIndex]
                                                        .areas![index]
                                                        .type!,
                                                    Constants
                                                        .template
                                                        .dependencies![
                                                            currentIndex]
                                                        .type!
                                                  ]);
                                                  updateDependencyType(
                                                      Constants
                                                          .template
                                                          .dependencies![
                                                              currentIndex]
                                                          .areas![index]
                                                          .type!,
                                                      type: Constants
                                                          .template
                                                          .dependencies![
                                                              currentIndex]
                                                          .type!,
                                                      isTemplate: true);
                                                  return false;
                                                } else {
                                                  return true;
                                                }
                                              }).toList();

                                              updateCheckboxListArea(
                                                  currentIndex);

                                              Constants.myLocalDB.put(
                                                  Constants.currentTemplateId,
                                                  Constants.template.toJson());
                                              setState(() {
                                                deleteModeArea =
                                                    !deleteModeArea;
                                              });
                                              areaCurrentIndex = 0;
                                            });
                                          } else {
                                            setState(() {
                                              deleteModeArea = !deleteModeArea;
                                            });
                                          }
                                          Get.back();
                                          break;
                                        case 'Duplicate':
                                          final deleteSelected =
                                              deleteCheckboxStatusArea
                                                  .where((e) => e == true)
                                                  .toList();
                                          if (deleteSelected.isEmpty) {
                                            setState(() {
                                              deleteModeArea = !deleteModeArea;
                                            });
                                            Get.back();
                                            return;
                                          }
                                          Constants
                                              .template
                                              .dependencies?[currentIndex]
                                              .areas = (Constants
                                                      .template
                                                      .dependencies?[
                                                          currentIndex]
                                                      .areas ??
                                                  [])
                                              .expand((e) {
                                            int index = Constants
                                                .template
                                                .dependencies![currentIndex]
                                                .areas!
                                                .indexOf(e);
                                            if (deleteCheckboxStatusArea[
                                                index]) {
                                              updateDependencyType(
                                                  Constants
                                                      .template
                                                      .dependencies![
                                                          currentIndex]
                                                      .areas![index]
                                                      .type!,
                                                  type: Constants
                                                      .template
                                                      .dependencies![
                                                          currentIndex]
                                                      .type!,
                                                  isRemove: false,
                                                  isTemplate: true);

                                              final cardName = Constants
                                                  .template
                                                  .dependencies![currentIndex]
                                                  .areas![index]
                                                  .name!;
                                              final cardType = Constants
                                                  .template
                                                  .dependencies![currentIndex]
                                                  .areas![index]
                                                  .type!;
                                              final newElement =
                                                  dep_model.Areas(
                                                      name: cardName,
                                                      type: cardType);
                                              return [e, newElement];
                                            } else {
                                              return [e];
                                            }
                                          }).toList();

                                          updateCheckboxListArea(currentIndex);

                                          Constants.myLocalDB.put(
                                              Constants.currentTemplateId,
                                              Constants.template.toJson());
                                          setState(() {
                                            deleteModeArea = !deleteModeArea;
                                          });
                                          Get.back();
                                          break;
                                      }
                                    }, left: 0.265 * screenWidth),
                                    child: const Icon(
                                      Icons.more_vert_outlined,
                                      color: Bw.pureWhite,
                                      size: 15,
                                    ),
                                  ),
                                )
                              : null,
                          tileColor: Bw.deepBlue,
                          shape: const RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(7))),
                          contentPadding: EdgeInsetsDirectional.symmetric(
                            horizontal: 0.02 * screenWidth,
                            vertical: -0.2 * screenHeight,
                          ),
                          visualDensity: const VisualDensity(
                            horizontal: 0,
                            vertical: -4,
                          ),
                          title: Text(
                            'Areas'.trr,
                            style: TextConstants.headingTextStyle3.copyWith(
                              fontSize: 0.015 * screenWidth,
                              color: AppColors.white,
                            ),
                          ),
                          trailing: InkWell(
                            onTap: () => setState(() {
                              deleteModeArea = !deleteModeArea;
                            }),
                            child: deleteModeArea
                                ? const Padding(
                                    padding: EdgeInsets.all(6.0),
                                    child: Icon(
                                      Icons.check_outlined,
                                      color: Bw.pureWhite,
                                      size: 15,
                                    ),
                                  )
                                : const Padding(
                                    padding: EdgeInsets.all(6.0),
                                    child: Icon(
                                      Icons.edit,
                                      color: Bw.pureWhite,
                                      size: 15,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: ReorderableListView(
                          physics: const ClampingScrollPhysics(),
                          shrinkWrap: true,
                          onReorder: (int oldIndex, int newIndex) {
                            setState(() {
                              if (oldIndex < newIndex) {
                                newIndex -= 1;
                              }
                              final item = Constants
                                  .template.dependencies?[currentIndex].areas
                                  ?.removeAt(oldIndex);
                              if (item != null) {
                                Constants
                                    .template.dependencies![currentIndex].areas
                                    ?.insert(newIndex, item);
                              }
                              updateCheckboxListArea(currentIndex);
                              Constants.myLocalDB.put(
                                  Constants.currentTemplateId,
                                  Constants.template.toJson());
                            });
                          },
                          children: [
                            for (int i = 0;
                                (Constants.template.dependencies ?? [])
                                        .isNotEmpty &&
                                    i <
                                        (Constants
                                                    .template
                                                    .dependencies?[currentIndex]
                                                    .areas ??
                                                [])
                                            .length;
                                i++)
                              Column(
                                key: ValueKey(i),
                                children: [
                                  InkWell(
                                      onTap: () {
                                        areaCurrentIndex = i;

                                        setState(() {});
                                        characteristics = Constants
                                                .template
                                                .dependencies?[currentIndex]
                                                .areas?[areaCurrentIndex]
                                                .characteristics ??
                                            [];
                                        // nextScreen(
                                        //     context,
                                        //     AreasDetail(
                                        //         dependencyCurrentIndex: currentIndex,
                                        //         areaCurrentIndex: i));
                                      },
                                      child: Container(
                                        height: 30,
                                        margin: const EdgeInsets.all(5),
                                        decoration: BoxDecoration(
                                            color: i == areaCurrentIndex
                                                ? Bw.lightBlue
                                                : Colors.transparent,
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(7))),
                                        child: Row(
                                          children: <Widget>[
                                            deleteModeArea
                                                ? Checkbox(
                                                    activeColor: Bw.lightBlue,
                                                    value:
                                                        deleteCheckboxStatusArea[
                                                            i],
                                                    onChanged:
                                                        (bool? newValue) =>
                                                            setState(() {
                                                      deleteCheckboxStatusArea[
                                                              i] =
                                                          newValue ?? false;
                                                    }),
                                                  )
                                                : const SizedBox(
                                                    width: 20,
                                                    height: 50,
                                                  ),
                                            Expanded(
                                                child: futureText(
                                              (Constants
                                                          .template
                                                          .dependencies?[
                                                              currentIndex]
                                                          .areas?[i]
                                                          .name ??
                                                      '')
                                                  .truncate(
                                                      max: 25, suffix: '...'),
                                              style: TextConstants
                                                  .subheadingTextStyle1
                                                  .copyWith(
                                                      color:
                                                          i == areaCurrentIndex
                                                              ? Bw.pureWhite
                                                              : Bw.lightBlue,
                                                      fontSize:
                                                          0.013 * screenWidth,
                                                      fontWeight:
                                                          FontWeight.w700),
                                            )),
                                            deleteModeArea
                                                ? InkWell(
                                                    onTap: () {},
                                                    child: const Icon(
                                                      Icons.edit_outlined,
                                                      size: 20,
                                                    ),
                                                  )
                                                : Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            right: 20.0),
                                                    child: Icon(
                                                      Icons.arrow_forward_ios,
                                                      size: 0.015 * screenWidth,
                                                      color: Bw.lightBlue,
                                                    ),
                                                  ),
                                          ],
                                        ),
                                      )
/*
                                    ListTile(
                                      minTileHeight: 10,
                                      visualDensity: const VisualDensity(
                                        horizontal: 0,
                                        vertical: -4,
                                      ),
                                      title: Text(
                                        (Constants.template.dependencies?[i]
                                            .name ??
                                            '')
                                            .truncate(max: 20, suffix: '...'),
                                        style: TextConstants
                                            .subheadingTextStyle1
                                            .copyWith(
                                            color: i == currentIndex
                                                ? Bw.pureWhite
                                                : Bw.lightBlue,
                                            fontSize: 0.013 * screenWidth,
                                            fontWeight: FontWeight.w700),
                                      ),
                                      trailing: Icon(
                                        weight: 5,
                                        Icons.arrow_forward_ios,
                                        size: 0.013 * screenWidth,
                                        color: i == currentIndex
                                            ? Bw.pureWhite
                                            : Bw.lightBlue,
                                      ),
                                    ),
                                  ),
                                ),
                                if (i + 1 !=
                                    (Constants.template.dependencies ?? [])
                                        .length)
                                  Divider(
                                    color: Colors.grey[350],
                                    height: 0,
                                  )
                              ],
                            )
                        ])
*/
/*
    ListView(
      //physics: const NeverScrollableScrollPhysics(),
      //shrinkWrap: true,
      children: [
        for (int i = 0;
            i <
                (Constants.template.dependencies ?? [])
                    .length;
            i++)
          Column(
            children: [
              InkWell(
                onLongPress: () {
                  showDialog(
                      context: context,
                      builder: (context) => EditDialog(
                          type: 'dependency',
                          value: Constants.template
                                  .dependencies?[i].name ??
                              '',
                          onSave: (String updatedValue) {
                            setState(() {
                              Characteristics
                                  newCharacteristic =
                                  Characteristics.fromJson(
                                      {'name': updatedValue});
                              Constants
                                  .template
                                  .dependencies![Constants
                                      .template.dependencies!
                                      .indexWhere((element) =>
                                          element.name ==
                                          Constants
                                              .template
                                              .dependencies?[
                                                  i]
                                              .name)]
                                  .name = updatedValue;

                              Constants.myLocalDB.put(
                                  Constants.currentTemplateId,
                                  Constants.template
                                      .toJson());
                            });

                            popScreen(context);
                          }));
                },
                onTap: () {
                  currentIndex = i;
                  characteristics = Constants
                                  .template.dependencies !=
                              null &&
                          Constants.template.dependencies!
                              .isNotEmpty
                      ? Constants
                                      .template
                                      .dependencies![
                                          currentIndex]
                                      .areas !=
                                  null &&
                              Constants
                                  .template
                                  .dependencies![currentIndex]
                                  .areas!
                                  .isNotEmpty
                          ? Constants
                                  .template
                                  .dependencies![currentIndex]
                                  .areas![areaCurrentIndex]
                                  .characteristics ??
                              []
                          : []
                      : [];
                  Debug(
                      "area_area",
                      Constants.template
                          .dependencies?[currentIndex].areas);
                  setState(() {});
                  // debugPrint(
                  //     '!@#2 ${Constants.myLocalDB.get('dependencies')[i]}');
                  // nextScreen(
                  //     context, DependenciesDetails(currentIndex: i));
                },
                child: Container(
                  height: 30,
                  margin: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      color: i == currentIndex
                          ? Bw.lightBlue
                          : Colors.transparent,
                      borderRadius: const BorderRadius.all(
                          Radius.circular(7))),
                  child: ListTile(
                    minTileHeight: 10,
                    visualDensity: const VisualDensity(
                      horizontal: 0,
                      vertical: -4,
                    ),
                    title: Text(
                      (Constants.template.dependencies?[i]
                                  .name ??
                              '')
                          .truncate(max: 20, suffix: '...'),
                      style: TextConstants
                          .subheadingTextStyle1
                          .copyWith(
                              color: i == currentIndex
                                  ? Bw.pureWhite
                                  : Bw.lightBlue,
                              fontSize: 0.013 * screenWidth,
                              fontWeight: FontWeight.w700),
                    ),
                    trailing: Icon(
                      weight: 5,
                      Icons.arrow_forward_ios,
                      size: 0.013 * screenWidth,
                      color: i == currentIndex
                          ? Bw.pureWhite
                          : Bw.lightBlue,
                    ),
                  ),
                ),
              ),
              if (i + 1 !=
                  (Constants.template.dependencies ?? [])
                      .length)
                Divider(
                  color: Colors.grey[350],
                  height: 0,
                )
            ],
          ),
      ],
    ),
*/

                                      ),
                                ],
                              ),
                          ],
                        ),

                        /*
                        child: ListView(
                          physics: const ClampingScrollPhysics(),
                          shrinkWrap: true,
                          children: [
                            for (int i = 0;
                                (Constants.template.dependencies ?? [])
                                        .isNotEmpty &&
                                    i <
                                        (Constants
                                                    .template
                                                    .dependencies?[currentIndex]
                                                    .areas ??
                                                [])
                                            .length;
                                i++)
                              Column(
                                children: [
                                  InkWell(
                                    onLongPress: () {
                                      showDialog(
                                          context: context,
                                          builder: (context) => EditDialog(
                                              type: 'area',
                                              value: Constants
                                                      .template
                                                      .dependencies?[i]
                                                      .areas?[areaCurrentIndex]
                                                      .name ??
                                                  '',
                                              onSave: (String updatedValue) {
                                                setState(() {
                                                  Characteristics
                                                      newCharacteristic =
                                                      Characteristics.fromJson({
                                                    'name': updatedValue
                                                  });
                                                  Constants
                                                      .template
                                                      .dependencies?[i]
                                                      .areas?[Constants
                                                          .template
                                                          .dependencies![i]
                                                          .areas!
                                                          .indexWhere((element) =>
                                                              element.name ==
                                                              Constants
                                                                  .template
                                                                  .dependencies?[
                                                                      i]
                                                                  .areas?[
                                                                      areaCurrentIndex]
                                                                  .name)]
                                                      .name = updatedValue;

                                                  Constants.myLocalDB.put(
                                                      Constants
                                                          .currentTemplateId,
                                                      Constants.template
                                                          .toJson());
                                                });

                                                popScreen(context);
                                              }));
                                    },
                                    onTap: () {
                                      areaCurrentIndex = i;
                                      setState(() {});
                                      characteristics = Constants
                                              .template
                                              .dependencies?[currentIndex]
                                              .areas?[areaCurrentIndex]
                                              .characteristics ??
                                          [];
                                      // nextScreen(
                                      //     context,
                                      //     AreasDetail(
                                      //         dependencyCurrentIndex: currentIndex,
                                      //         areaCurrentIndex: i));
                                    },
                                    child: Container(
                                        height: 30,
                                        margin: const EdgeInsets.all(5),
                                        decoration: BoxDecoration(
                                            color: i == areaCurrentIndex
                                                ? Bw.lightBlue
                                                : Colors.transparent,
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(7))),
                                        child: Row(
                                          children: <Widget>[
                                            const SizedBox(
                                              width: 20,
                                              height: 50,
                                            ),
                                            Expanded(
                                              child: Text(
                                                (Constants
                                                            .template
                                                            .dependencies?[
                                                                currentIndex]
                                                            .areas?[i]
                                                            .name ??
                                                        '')
                                                    .truncate(
                                                        max: 25, suffix: '...'),
                                                style: TextConstants
                                                    .subheadingTextStyle1
                                                    .copyWith(
                                                        color: i ==
                                                                areaCurrentIndex
                                                            ? Bw.pureWhite
                                                            : Bw.lightBlue,
                                                        fontSize:
                                                            0.013 * screenWidth,
                                                        fontWeight:
                                                            FontWeight.w700),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 20.0),
                                              child: Icon(
                                                Icons.arrow_forward_ios,
                                                size: 0.015 * screenWidth,
                                                color: Bw.lightBlue,
                                              ),
                                            ),
                                          ],
                                        )

                                        // ListTile(
                                        //   minTileHeight: 10,
                                        //   visualDensity: const VisualDensity(
                                        //     horizontal: 0,
                                        //     vertical: -4,
                                        //   ),
                                        //   title: Text(
                                        //     //(
                                        //         Constants
                                        //                 .template
                                        //                 .dependencies?[
                                        //                     currentIndex]
                                        //                 .areas?[i]
                                        //                 .name ??
                                        //             '',
                                        //     // )
                                        //     //     .truncate(max: 20, suffix: '...'),
                                        //     style: TextConstants
                                        //         .subheadingTextStyle1
                                        //         .copyWith(
                                        //             color: i == areaCurrentIndex
                                        //                 ? Bw.pureWhite
                                        //                 : Bw.lightBlue,
                                        //             fontSize: 0.013 * screenWidth,
                                        //             fontWeight: FontWeight.w700),
                                        //   ),
                                        //   trailing: Icon(
                                        //     weight: 5,
                                        //     Icons.arrow_forward_ios,
                                        //     size: 0.013 * screenWidth,
                                        //     color: i == areaCurrentIndex
                                        //         ? Bw.pureWhite
                                        //         : Bw.lightBlue,
                                        //   ),
                                        // ),
                                        ),
                                  ),
                                  if (i + 1 !=
                                      (Constants
                                                  .template
                                                  .dependencies?[currentIndex]
                                                  .areas ??
                                              [])
                                          .length)
                                    Divider(
                                      color: Colors.grey[350],
                                      height: 0,
                                    ),
                                ],
                              ),
                          ],
                        ),
                      */
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.only(right: 20, bottom: 20),
                  child: SizedBox(
                    height: 0.09 * screenHeight,
                    width: 0.045 * screenWidth,
                    child: FloatingActionButton(
                      heroTag: "areas",
                      onPressed: () {
                        // showDialog(
                        //     context: context,
                        //     builder: (context) {
                        //       return AddAreaDialog(
                        //         type: 'template',
                        //           callback: () {
                        //             setState(() {});
                        //             Get.back();
                        //           },
                        //           dependencyCurrentIndex: currentIndex);
                        //     });
                        nextScreen(
                            context,
                            AddNew(
                                isTemplate: true,
                                callback: () {
                                  updateCheckboxListArea(currentIndex);
                                  setState(() {});
                                },
                                title: Constants.template.dependencies ==
                                            null ||
                                        Constants.template.dependencies!.isEmpty
                                    ? ''
                                    : Constants.template
                                            .dependencies![currentIndex].type ??
                                        '',
                                parentId: Constants.template.dependencies ==
                                            null ||
                                        Constants.template.dependencies!.isEmpty
                                    ? null
                                    : Constants.template
                                        .dependencies![currentIndex].id,
                                currentIndex: currentIndex));
                      },
                      backgroundColor: Bw.lightBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100.0),
                      ),
                      child: const Icon(
                        color: Bw.pureWhite,
                        Icons.add,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Column(
          //   crossAxisAlignment: CrossAxisAlignment.stretch,
          //   children: [
          //     Text("data"),
          //     // Expanded(child: Text("fdjhjkhg")),
          //   ],
          // ),

          Column(
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 20, top: 11),
                child: Text(
                  "Characteristics",
                  style: black12w500,
                ),
              ),
              //
              // SingleChildScrollView(
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Container(
              //         width: MediaQuery.of(context).size.shortestSide < 600
              //             ? 0.5 * screenWidth
              //             : 0.5 * screenWidth,
              //         height: MediaQuery.of(context).size.shortestSide < 600
              //             ? 0.001 * screenHeight
              //             : 0.05 * screenHeight,
              //         color: AppColors.line,
              //       ),
              //       Container(
              //         height: MediaQuery.of(context).size.height - 210,
              //         width: MediaQuery.of(context).size.shortestSide < 600
              //             ? 0.555 * screenWidth
              //             : 0.555 * screenWidth,
              //         padding: const EdgeInsets.only(left: 20, top: 15),
              //         child: Wrap(
              //           alignment: WrapAlignment.start,
              //           spacing: 10,
              //           runSpacing: 15,
              //           children: [
              //             GestureDetector(
              //               onTap: () {
              //                 String dependencyName = Constants.template
              //                         .dependencies?[currentIndex].name ??
              //                     '';
              //                 String areaName = Constants
              //                                 .template
              //                                 .dependencies![currentIndex]
              //                                 .areas !=
              //                             null &&
              //                         Constants
              //                             .template
              //                             .dependencies![currentIndex]
              //                             .areas!
              //                             .isNotEmpty
              //                     ? Constants
              //                         .template
              //                         .dependencies![currentIndex]
              //                         .areas![areaCurrentIndex]
              //                         .name!
              //                     : '';
              //                 areaName.isEmpty
              //                     ? Get.dialog(const AlertDialog(
              //                         content: Text(
              //                         "Please select an area to create characteristics",
              //                         style: black12w500,
              //                       )))
              //                     : showDialog(
              //                         context: context,
              //                         builder: (context) => AlertDialog(
              //                               scrollable: true,
              //                               surfaceTintColor: Colors.white,
              //                               shape: RoundedRectangleBorder(
              //                                   borderRadius:
              //                                       BorderRadius.circular(
              //                                           10)),
              //                               content: Column(
              //                                 mainAxisAlignment:
              //                                     MainAxisAlignment.start,
              //                                 crossAxisAlignment:
              //                                     CrossAxisAlignment.start,
              //                                 children: [
              //                                   Text(
              //                                     'Enter characteristics name',
              //                                     style: setTextStyle(
              //                                         14, FontWeight.w500),
              //                                   ),
              //                                   const SizedBox(height: 10),
              //                                   SizedBox(
              //                                     width: 260,
              //                                     child: TextFormField(
              //                                       controller:
              //                                           nameController,
              //                                       cursorColor: Colors.black,
              //                                       decoration:
              //                                           InputDecoration(
              //                                         hintText: 'Enter',
              //                                         hintStyle: setTextStyle(
              //                                           16,
              //                                           FontWeight.w400,
              //                                           Colors.black
              //                                               .withOpacity(0.3),
              //                                         ),
              //                                         contentPadding:
              //                                             const EdgeInsets
              //                                                 .symmetric(
              //                                                 horizontal: 10),
              //                                         enabledBorder: OutlineInputBorder(
              //                                             borderRadius:
              //                                                 BorderRadius
              //                                                     .circular(
              //                                                         5),
              //                                             borderSide:
              //                                                 const BorderSide(
              //                                                     width: 0.5,
              //                                                     color: Color
              //                                                         .fromRGBO(
              //                                                             166,
              //                                                             166,
              //                                                             166,
              //                                                             1))),
              //                                         focusedBorder: OutlineInputBorder(
              //                                             borderRadius:
              //                                                 BorderRadius
              //                                                     .circular(
              //                                                         5),
              //                                             borderSide:
              //                                                 const BorderSide(
              //                                                     width: 0.5,
              //                                                     color: Color
              //                                                         .fromRGBO(
              //                                                             166,
              //                                                             166,
              //                                                             166,
              //                                                             1))),
              //                                       ),
              //                                     ),
              //                                   ),
              //                                   const SizedBox(height: 10),
              //                                   Align(
              //                                     alignment:
              //                                         AlignmentDirectional
              //                                             .centerEnd,
              //                                     child: GestureDetector(
              //                                       onTap: () {
              //                                         setState(() {
              //                                           Characteristics
              //                                               newCharacteristic =
              //                                               Characteristics
              //                                                   .fromJson({
              //                                             'name':
              //                                                 nameController
              //                                                     .text
              //                                           });
              //                                           characteristics.add(
              //                                               newCharacteristic);
              //                                           Constants
              //                                                   .template
              //                                                   .dependencies?[
              //                                                       currentIndex]
              //                                                   .areas?[
              //                                                       areaCurrentIndex]
              //                                                   .characteristics =
              //                                               characteristics;
              //
              //                                           Constants.myLocalDB.put(
              //                                               Constants
              //                                                   .currentTemplateId,
              //                                               Constants.template
              //                                                   .toJson());
              //                                         });
              //
              //                                         popScreen(context);
              //                                       },
              //                                       child: Text(
              //                                         'Save',
              //                                         style: setTextStyle(
              //                                             15,
              //                                             FontWeight.w700,
              //                                             AppColors.primary),
              //                                       ),
              //                                     ),
              //                                   )
              //                                 ],
              //                               ),
              //                             )).whenComplete(() {
              //                         nameController.clear();
              //                       });
              //               },
              //               child: Container(
              //                 width: 100,
              //                 height: 80,
              //                 color: Colors.black,
              //                 child: Center(
              //                   child: Container(
              //                     height: 40,
              //                     width: 40,
              //                     decoration: const BoxDecoration(
              //                       color:
              //                           Colors.blue, // Change color as needed
              //                       shape: BoxShape.circle,
              //                     ),
              //                     child: const Icon(
              //                       Icons.add,
              //                       size: 25,
              //                     ),
              //                   ),
              //                 ),
              //               ),
              //             ),
              //             for (int i = 0; i < characteristics.length; i++)
              //               Stack(
              //                 children: [
              //                   GestureDetector(
              //                     onLongPress: () {
              //                       showDialog(
              //                           context: context,
              //                           builder: (context) => TemplateDialog(
              //                               type: 'characteristics',
              //                               value:
              //                                   characteristics[i].name ?? '',
              //                               onSave: (String updatedValue) {
              //                                 setState(() {
              //                                   Characteristics
              //                                       newCharacteristic =
              //                                       Characteristics.fromJson({
              //                                     'name': updatedValue
              //                                   });
              //                                   characteristics[characteristics
              //                                           .indexWhere((element) =>
              //                                               element.name ==
              //                                               characteristics[i]
              //                                                   .name)] =
              //                                       newCharacteristic;
              //                                   // characteristics.add(
              //                                   //     newCharacteristic);
              //                                   Constants
              //                                           .template
              //                                           .dependencies?[
              //                                               currentIndex]
              //                                           .areas?[areaCurrentIndex]
              //                                           .characteristics =
              //                                       characteristics;
              //
              //                                   Constants.myLocalDB.put(
              //                                       Constants
              //                                           .currentTemplateId,
              //                                       Constants.template
              //                                           .toJson());
              //                                 });
              //
              //                                 popScreen(context);
              //                               }));
              //                     },
              //                     child: Container(
              //                       width: 100,
              //                       height: 80,
              //                       decoration: BoxDecoration(
              //                         border: Border.all(color: Colors.grey),
              //                       ),
              //                       child: Center(
              //                           child: Text(
              //                         characteristics[i].name!,
              //                         style: black12w500,
              //                       )),
              //                     ),
              //                   ),
              //                 ],
              //               )
              //           ],
              //         ),
              //       ),
              //       const SizedBox(height: 15)
              //     ],
              //   ),
              // ),
              //
              Container(
                padding: const EdgeInsets.only(right: 15, left: 15),
                height: screenWidth * 0.3,
                width: screenWidth * 0.5,
                child: Stack(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          if (characteristics.isEmpty)
                            Padding(
                              padding:
                                  EdgeInsets.only(top: screenHeight * 0.15),
                              child: Center(
                                child: Text(
                                  'No Data Available'.trr,
                                  style: TextConstants.headingTextStyle1
                                      .copyWith(
                                          fontSize: 34,
                                          color: const Color.fromRGBO(
                                              35, 35, 35, 0.2)),
                                ),
                              ),
                            )
                          else
                            for (Characteristics item in characteristics)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: InkWell(
                                  onLongPress: () {
                                    //Debug("character_item", [item.toJson()]);

                                    if (item.isCustom != null &&
                                        item.isCustom == true) {
                                      showDialog(
                                          context: context,
                                          builder: (context) {
                                            return CharacteristicsAdditionalDetailsKv(
                                                dependencyCurrentIndex:
                                                    currentIndex,
                                                areaCurrentIndex:
                                                    areaCurrentIndex,
                                                callBack: callBack,
                                                initKey: item.name,
                                                initValue: item.value);
                                          });
                                    } else if (item.isCustom != null &&
                                        item.isCustom == false &&
                                        item.charMasterIndex != null) {
                                      showDialog(
                                          context: context,
                                          builder: (context) {
                                            return CharacteristicsAdditionalDetails(
                                                isEdit: true,
                                                indexOfCharacteristics:
                                                    item.charMasterIndex!,
                                                dependencyCurrentIndex:
                                                    currentIndex,
                                                areaCurrentIndex:
                                                    areaCurrentIndex,
                                                callBack: callBack);
                                          });
                                    }
                                    // showDialog(
                                    //     context: context,
                                    //     builder: (context) {
                                    //       return EditNonConformities(
                                    //         nonConf: item,
                                    //         dependencyCurrentIndex:
                                    //         dependencyCurrentIndex,
                                    //         areaCurrentIndex:
                                    //         areaCurrentIndex,
                                    //       );
                                    //     }).whenComplete(() {
                                    //   setState(() {});
                                    // });
                                  },
                                  child: Container(
                                      decoration: BoxDecoration(
                                          color: const Color.fromRGBO(
                                              166, 166, 166, 0.1),
                                          border: Border.all(
                                              color: Colors.transparent)),
                                      padding: const EdgeInsets.all(5),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              const Icon(
                                                Icons.check,
                                                size: 15,
                                              ),
                                              const SizedBox(width: 5),
                                              Text(
                                                item.name!,
                                                style: black14w500,
                                              )
                                            ],
                                          ),
                                          Row(children: [
                                            Text(
                                              item.value!,
                                              style: black14w200,
                                            ),
                                            InkWell(
                                              onTap: () {
                                                deleteDialog(context, () {
                                                  characteristics = (Constants
                                                              .template
                                                              .dependencies?[
                                                                  currentIndex]
                                                              .areas?[
                                                                  areaCurrentIndex]
                                                              .characteristics ??
                                                          [])
                                                      .where((e) =>
                                                          e.id != item.id)
                                                      .toList();

                                                  Constants
                                                          .template
                                                          .dependencies?[
                                                              currentIndex]
                                                          .areas?[areaCurrentIndex]
                                                          .characteristics =
                                                      characteristics;

                                                  Constants.myLocalDB.put(
                                                      Constants
                                                          .currentTemplateId,
                                                      Constants.template
                                                          .toJson());

                                                  setState(() {});
                                                });
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Image.asset(
                                                  height: 15,
                                                  width: 15,
                                                  "assets/delete.png",
                                                ),
                                              ),
                                            )
                                          ])
                                        ],
                                      )),
                                ),
                              ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 10,
                      left: screenWidth * 0.10,
                      right: screenWidth * 0.10,
                      child: MaterialButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AddTemplateCharacteristics(
                                  templateDependencyName: Constants.template
                                          .dependencies?[currentIndex].name ??
                                      '',
                                  templateAreaName: Constants
                                          .template
                                          .dependencies?[currentIndex]
                                          .areas?[areaCurrentIndex]
                                          .name ??
                                      '',
                                  templateDependencyCurrentIndex: currentIndex,
                                  templateAreaCurrentIndex: areaCurrentIndex,
                                  callBack: () {
                                    characteristics = Constants
                                            .template
                                            .dependencies?[currentIndex]
                                            .areas?[areaCurrentIndex]
                                            .characteristics ??
                                        [];
                                    setState(() {});
                                  });
                            },
                          );
                        },
                        color: Bw.lightBlue,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5)),
                        // padding: const EdgeInsets.symmetric(
                        //     horizontal: 60, vertical: 10),
                        child: Text(
                          'Add',
                          style: TextConstants.bodyTextStyle4
                              .copyWith(fontSize: 18, color: Bw.pureWhite),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              //
              // Column(
              //   children: [
              //     characteristics!.isNotEmpty
              //         ? Container(
              //             padding:
              //                 const EdgeInsets.only(right: 15, left: 15),
              //             height: screenWidth * 0.47,
              //             width: screenWidth * 0.5,
              //             child: ListView.builder(
              //                 shrinkWrap: true,
              //                 itemCount: characteristics!.length,
              //                 itemBuilder: (context, index) {
              //                   return Row(
              //                     mainAxisAlignment:
              //                         MainAxisAlignment.spaceBetween,
              //                     children: [
              //                       Row(
              //                         children: [
              //                           const Icon(
              //                             Icons.check,
              //                             size: 15,
              //                           ),
              //                           const SizedBox(width: 5),
              //                           Text(
              //                             characteristics![index].name!,
              //                             style: black14w500,
              //                           )
              //                         ],
              //                       ),
              //                       Text(
              //                         characteristics![index].value!,
              //                         style: black14w200,
              //                       )
              //                     ],
              //                   );
              //                 }))
              //         : SizedBox(
              //             height: screenHeight * 0.40,
              //             width: screenWidth * 0.5,
              //             child: Center(
              //               child: Text(
              //                 'No Data Available',
              //                 style: TextConstants.headingTextStyle1
              //                     .copyWith(
              //                         fontSize: 34,
              //                         color: const Color.fromRGBO(
              //                             35, 35, 35, 0.2)),
              //               ),
              //             ),
              //           ),
              //     MaterialButton(
              //       onPressed: () {
              //         String dependencyName = Constants
              //                 .template.dependencies?[currentIndex].name ??
              //             '';
              //         if (dependencyName.isEmpty) {
              //           Get.dialog(const AlertDialog(
              //               content: Text(
              //             "Please add a dependency to create characteristics",
              //             style: black12w500,
              //           )));
              //           return;
              //         }
              //         String areaName = Constants.template
              //                         .dependencies![currentIndex].areas !=
              //                     null &&
              //                 Constants.template.dependencies![currentIndex]
              //                     .areas!.isNotEmpty
              //             ? Constants.template.dependencies![currentIndex]
              //                 .areas![areaCurrentIndex].name!
              //             : '';
              //         areaName.isEmpty
              //             ? Get.dialog(const AlertDialog(
              //                 content: Text(
              //                 "Please add an area to create characteristics",
              //                 style: black12w500,
              //               )))
              //             : showDialog(
              //                 context: context,
              //                 builder: (context) {
              //                   return AddTemplateCharacteristics(
              //                       templateDependencyName: Constants
              //                               .template
              //                               .dependencies?[currentIndex]
              //                               .name ??
              //                           '',
              //                       templateAreaName: Constants
              //                               .template
              //                               .dependencies?[currentIndex]
              //                               .areas?[areaCurrentIndex]
              //                               .name ??
              //                           '',
              //                       templateDependencyCurrentIndex:
              //                           currentIndex,
              //                       templateAreaCurrentIndex:
              //                           areaCurrentIndex,
              //                       callBack: () {
              //                         characteristics = Constants
              //                                 .template
              //                                 .dependencies?[currentIndex]
              //                                 .areas?[areaCurrentIndex]
              //                                 .characteristics ??
              //                             [];
              //                         setState(() {});
              //                       });
              //                 },
              //               );
              //       },
              //       color: Bw.lightBlue,
              //       elevation: 0,
              //       shape: RoundedRectangleBorder(
              //           borderRadius: BorderRadius.circular(5)),
              //       padding: const EdgeInsets.symmetric(
              //           horizontal: 60, vertical: 10),
              //       child: Text(
              //         'Add',
              //         style: TextConstants.bodyTextStyle4
              //             .copyWith(fontSize: 18, color: Bw.pureWhite),
              //       ),
              //     ),
              //     const SizedBox(height: 10)
              //   ],
              // ),
              //
            ],
          )
        ]),
      ),
    );
  }
}
