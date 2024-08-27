import 'dart:convert';
import 'dart:io';
import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/clean_architecture/features/area_master/presentation/components/AddAreaDialog.dart';
import 'package:fabioo/component/camera/camera_module.dart';
import 'package:fabioo/component/camera/imagepreview.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
import 'package:fabioo/component/attachment_view.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart';
import 'package:fabioo/pages/tabPages/Dependencies/add_new.dart';
import 'package:fabioo/pages/tabPages/dependencies/areas.dart' as areas;
import 'package:fabioo/pages/tabPages/view_gallery.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/dependencies/areas/add_non_conformities.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../clean_architecture/core/utils/debugger.dart';
import '../../../clean_architecture/core/utils/dialog.dart';
import '../../../clean_architecture/core/utils/full_screen_keyboard.dart';
import '../../../clean_architecture/features/dependency/edit_non_conformities.dart';
import '../../../clean_architecture/features/template/utility/edit_dialog.dart';
import '../../../model/dependenciesModel/dependencies_types_model.dart';

const testData = {
  "surveyor": {
    "userId": {
      "_id": "664b0c324c770376074bf577",
      "name": null,
      "email": "abhishek@gmail.com"
    },
    "surveyordate": "2024-06-23",
    "surveyorcomments": "Assigned to Abhishek"
  },
  "accessinformation": {
    "removalkeys": "At the Property",
    "returnkeys": "Same",
    "comment1": "test comment parties involved"
  },
  "accompanyinspection": {
    "going": "No",
    "name": null,
    "date": null,
    "contact": null,
    "time": null,
    "email1": null,
    "comment2": null
  },
  "_id": "66715fb908edadf9ba2f1f71",
  "type": "conference",
  "approvalstatus": "Approved",
  "uniqueId": "INV0049",
  "isdelete": false,
  "status": "Accepted",
  "people": [
    {
      "clientId": {
        "_id": "661dc5beb7fabee1dcc6a91e",
        "name": "FABIO",
        "cpf": "700.442.041-83"
      },
      "role": "Lessor",
      "addToReport": false,
      "_id": "664ae96f4c770376074bf43b"
    }
  ],
  "entityId": "34ade5d6-c6cb-4b6b-9b76-acd74a2fa320",
  "basicinformation": [
    {
      "metertype": "Fascade",
      "reading1": null,
      "reading2": null,
      "notabletoaccess": null,
      "description": "Test Fascade test uplaod",
      "basic_photos": [
        "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111295_file_1718190373234_file_CAP4041614991283358253.jpg"
      ],
      "_id": "66698126a0d2de0ed968493b"
    },
    {
      "metertype": "Electricity",
      "reading1": "123",
      "reading2": "456",
      "notabletoaccess": true,
      "description": "test observation",
      "basic_photos": [
        "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111297_file_1718190373236_file_CAP3810409537977532252.jpg"
      ],
      "_id": "66698126a0d2de0ed968493c"
    },
    {
      "metertype": "Water",
      "reading1": "test water reading",
      "reading2": "Id of equip",
      "notabletoaccess": true,
      "description": "test water observation",
      "basic_photos": [
        "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111297_file_1718190373237_file_CAP8849338122079876236.jpg"
      ],
      "_id": "66698126a0d2de0ed968493d"
    },
    {
      "metertype": null,
      "reading1": null,
      "reading2": null,
      "notabletoaccess": null,
      "description": "Test Keys",
      "basic_photos": null,
      "_id": "66698126a0d2de0ed968493e"
    },
    {
      "metertype": null,
      "reading1": null,
      "reading2": null,
      "notabletoaccess": null,
      "description": "Test Keys",
      "basic_photos": null,
      "_id": "66698126a0d2de0ed968493f"
    },
    {
      "metertype": null,
      "reading1": null,
      "reading2": null,
      "notabletoaccess": null,
      "description": "Test Keys",
      "basic_photos": null,
      "_id": "66698126a0d2de0ed9684940"
    },
    {
      "metertype": null,
      "reading1": null,
      "reading2": null,
      "notabletoaccess": null,
      "description": "Test Keys",
      "basic_photos": null,
      "_id": "66698126a0d2de0ed9684941"
    },
    {
      "metertype": null,
      "reading1": null,
      "reading2": null,
      "notabletoaccess": null,
      "description": "Test Keys",
      "basic_photos": null,
      "_id": "66698126a0d2de0ed9684942"
    },
    {
      "metertype": null,
      "reading1": null,
      "reading2": null,
      "notabletoaccess": null,
      "description": "Test Keys",
      "basic_photos": null,
      "_id": "66698126a0d2de0ed9684943"
    },
    {
      "metertype": null,
      "reading1": null,
      "reading2": null,
      "notabletoaccess": null,
      "description": "Test Keys",
      "basic_photos": null,
      "_id": "66698126a0d2de0ed9684944"
    },
    {
      "metertype": null,
      "reading1": null,
      "reading2": null,
      "notabletoaccess": null,
      "description": "Test Keys",
      "basic_photos": null,
      "_id": "66698126a0d2de0ed9684945"
    },
    {
      "metertype": null,
      "reading1": null,
      "reading2": null,
      "notabletoaccess": null,
      "description": "Test Keys",
      "basic_photos": null,
      "_id": "66698126a0d2de0ed9684946"
    },
    {
      "metertype": "Keys",
      "reading1": null,
      "reading2": null,
      "notabletoaccess": null,
      "description": "test key desc",
      "basic_photos": [
        "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111298_file_1718190373237_file_CAP8047533837406653818.jpg"
      ],
      "_id": "66698126a0d2de0ed9684947"
    },
    {
      "metertype": "Gas",
      "reading1": "water reading 1",
      "reading2": "id of equipment",
      "notabletoaccess": true,
      "description": "test observation",
      "basic_photos": [
        "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111300_file_1718190373237_file_CAP2410388757664736799.jpg"
      ],
      "_id": "66698126a0d2de0ed9684948"
    },
    {
      "metertype": "LetterBox",
      "reading1": null,
      "reading2": null,
      "notabletoaccess": null,
      "description": "test letter box",
      "basic_photos": [
        "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111302_file_1718190373238_file_CAP3347490816650219590.jpg"
      ],
      "_id": "66698126a0d2de0ed9684949"
    },
    {
      "metertype": "Garage",
      "reading1": null,
      "reading2": null,
      "notabletoaccess": null,
      "description": "test garage",
      "basic_photos": [
        "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111303_file_1718190373239_file_CAP135453250996018330.jpg"
      ],
      "_id": "66698126a0d2de0ed968494a"
    }
  ],
  "dependencydescription": "dependency description test ",
  "dependencyphotos": [],
  "dependencies": [
    {
      "name": "test dep 1 1",
      "priorityorder": null,
      "description": "dep photo test",
      "dependencies_photos": [],
      "nonconformities": [
        {
          "dependencies_conformities_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111305_file_1718190373241_file_CAP7323803920078417384.jpg"
          ],
          "description": "non conf",
          "checkout": false,
          "resolved": true
        },
        {
          "dependencies_conformities_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111312_file_1718190373242_file_CAP4843870238478765035.jpg"
          ],
          "description": "non conf 2",
          "checkout": false,
          "resolved": null
        },
        {
          "dependencies_conformities_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111314_file_1718190373247_file_CAP4173471039038318852.jpg"
          ],
          "description": "non conf 1 ",
          "checkout": false,
          "resolved": null
        },
        {
          "dependencies_conformities_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111316_file_1718190373247_file_CAP6716767286284418263.jpg"
          ],
          "description": "test desc",
          "checkout": false,
          "resolved": null
        },
        {
          "dependencies_conformities_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111318_file_1718190373248_file_CAP6091000589478180766.jpg"
          ],
          "description": "test non conf",
          "checkout": false,
          "resolved": null
        },
        {
          "dependencies_conformities_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111320_file_1718190373249_file_CAP6708199727979434825.jpg",
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111322_file_1718190373250_file_CAP3984857577629094980.jpg"
          ],
          "description": "test desc",
          "checkout": false,
          "resolved": null
        },
        {
          "dependencies_conformities_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111324_file_1718190373251_file_CAP4174972308790445963.jpg"
          ],
          "description": "test desc",
          "checkout": false,
          "resolved": null
        },
        {
          "dependencies_conformities_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111326_file_1718190373253_file_CAP2184517365663686967.jpg"
          ],
          "description": "ghhfhf",
          "checkout": false,
          "resolved": null
        },
        {
          "dependencies_conformities_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111327_file_1718190373254_file_CAP5636521697651256025.jpg"
          ],
          "description": "ffhgj",
          "checkout": false,
          "resolved": null
        },
        {
          "dependencies_conformities_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111330_file_1718190373255_file_CAP6248675938557353104.jpg"
          ],
          "description": "gjgjghjg",
          "checkout": false,
          "resolved": null
        },
        {
          "dependencies_conformities_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111332_file_1718190373264_file_CAP938235297902638890.jpg"
          ],
          "description": "area desc",
          "checkout": false,
          "resolved": null
        },
        {
          "dependencies_conformities_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111333_file_1718190373268_file_CAP3815424056720329738.jpg"
          ],
          "description": "depen des",
          "checkout": false,
          "resolved": null
        },
        {
          "dependencies_conformities_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111335_file_1718190373270_file_CAP5960920468975356449.jpg"
          ],
          "description": "aaaaa nonconf",
          "checkout": false,
          "resolved": null
        }
      ],
      "areas": [
        {
          "name": "test area 1",
          "condition": "New",
          "description": "test area camera 1",
          "areas_photos": [
            "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111337_file_1718190373272_file_CAP6696549822571800115.jpg"
          ],
          "characteristics": [
            {"name": "Tiles", "value": "Blue"}
          ],
          "nonconformities": [
            {
              "dependencies_conformities_photos": null,
              "description": "test non conf",
              "checkout": false,
              "resolved": null
            },
            {
              "dependencies_conformities_photos": null,
              "description": "test desc",
              "checkout": false,
              "resolved": null
            },
            {
              "dependencies_conformities_photos": null,
              "description": "test desc",
              "checkout": false,
              "resolved": null
            },
            {
              "dependencies_conformities_photos": null,
              "description": null,
              "checkout": false,
              "resolved": null
            },
            {
              "dependencies_conformities_photos": null,
              "description": "123",
              "checkout": false,
              "resolved": null
            }
          ]
        }
      ]
    },
    {
      "name": "test dep 2 1",
      "priorityorder": null,
      "description": null,
      "dependencies_photos": [
        "/data/user/0/com.example.fabioo/app_flutter/66715fb908edadf9ba2f1f71/1718366111341_file_1718190373285_file_CAP3147462746086227154.jpg"
      ],
      "nonconformities": [],
      "areas": []
    }
  ],
  "summary": null,
  "createdAt": "2024-06-18T10:21:45.141Z",
  "updatedAt": "2024-06-18T10:43:22.149Z",
  "__v": 0,
  "attachment": "1716185438572-Screenshot_1715575741.png",
  "comment": "test comment",
  "propertyId": {
    "_id": "664aea404c770376074bf4e2",
    "uniqueId": "Ed. Bora do centro - AP 804",
    "type": {
      "_id": "65efedcadb5f62aabe7d31a2",
      "name": "LOFT",
      "status": "active"
    },
    "purpose": {
      "_id": "65efee12db5f62aabe7d31ac",
      "name": "RESIDENCIAL",
      "status": "active"
    },
    "area": "100",
    "furnished": "SEMI FURNISHED",
    "rooms": 4,
    "pincode": "205001",
    "city": "Mainpuri",
    "street": "ff",
    "state": "Uttar Pradesh",
    "neighborhood": "fggf",
    "complement": "hfh",
    "roadno": "fhf",
    "entityId": "34ade5d6-c6cb-4b6b-9b76-acd74a2fa320",
    "createdAt": "2024-05-20T06:14:24.565Z"
  }
};

class DependenciesDetails extends StatefulWidget {
  final int currentIndex;

  const DependenciesDetails({required this.currentIndex, Key? key})
      : super(key: key);

  @override
  State<DependenciesDetails> createState() => _DependenciesDetailsState();
}

class _DependenciesDetailsState extends State<DependenciesDetails>
    with TickerProviderStateMixin {
  List<String> selectedItems = [];
  late int currentIndex;
  int tabIndex = 0;
  String? selectedItem;
  String selectedValue = '';
  late TabController tabController;
  TextEditingController cameraDescriptionController = TextEditingController();
  TextEditingController nonConformitiesDescriptionController =
      TextEditingController();

  callbackFunction() {
    updateCheckboxList();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    currentIndex = widget.currentIndex;
    initializeControllers();

    tabController.addListener(() {
      tabIndex = tabController.index;
      setState(() {});
    });
    updateCheckboxList();
    //initCommonAreas();
  }

  // void initCommonAreas() {
  //   final commonAreas = Constants.myLocalDB.get(Constants.commonAreaKey);
  //   final List<Areas> commonArea = [];
  //   if (commonAreas != null) {
  //     final commonAreasJson = jsonDecode(commonAreas);
  //     (commonAreasJson as List).map((e) {
  //       commonArea.add(Areas.fromJson(e));
  //     }).toList();
  //   }
  //   Constants.commonArea = commonArea;
  // }

  initializeControllers() {
    cameraDescriptionController.clear();
    if (Constants.inspection.dependencies?[currentIndex].description != null) {
      cameraDescriptionController = TextEditingController(
          text: Constants.inspection.dependencies?[currentIndex].description);
    }
  }

  String? attachment;

  updateCheckboxList() {
    deleteCheckboxStatus = [];
    (Constants.inspection.dependencies?[widget.currentIndex].areas ?? [])
        .map((e) => deleteCheckboxStatus.add(false))
        .toList();
  }

  List<bool> deleteCheckboxStatus = [];
  bool deleteMode = false;

  @override
  Widget build(BuildContext context) {
    // debugPrint(
    //     'inside dependency details: ${jsonEncode(Constants.inspection.dependencies?[currentIndex])}');
    // debugPrint(
    //     'inside dependency details 2: ${(Constants.inspection.dependencies?[currentIndex].toJson())}');
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Container(
                color: Colors.transparent,
                // width: 180,
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.235 * screenWidth
                    : 0.05 * screenWidth,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 1),
                      child: ListTile(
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
                          'Dependencies',
                          style: TextConstants.headingTextStyle3.copyWith(
                            fontSize: 0.018 * screenWidth,
                            color: AppColors.white,
                          ),
                        ),
                        trailing: Image.asset(
                          color: Bw.deepBlue,
                          "assets/navigation.png",
                          height: 0.1 * screenHeight,
                          width: 0.02 * screenWidth,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        // shrinkWrap: true,
                        children: [
                          for (int i = 0;
                              i <
                                  (Constants.inspection.dependencies ?? [])
                                      .length;
                              i++)
                            Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    currentIndex = i;
                                    initializeControllers();
                                    setState(() {});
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
                                        Constants.inspection.dependencies?[i]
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
                                // if (i + 1 !=
                                //     (Constants.inspection.dependencies ?? []).length)
                                Divider(
                                  color: Colors.grey[350],
                                  height: 0,
                                )
                              ],
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: NestedScrollView(
                headerSliverBuilder:
                    (BuildContext context, bool innerBoxIsScrolled) => [],
                body: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        IconButton(
                            onPressed: () {
                              popScreen(context);
                            },
                            icon: Image.asset(
                              "assets/back_arrow.png",
                              height: 0.04 * screenHeight,
                              color: AppColors.text,
                            )),
                        const Expanded(child: SizedBox()),
                        Text(
                          'Photos',
                          style: TextConstants.bodyTextStyle4.copyWith(
                            fontSize: 0.02 * screenWidth,
                          ),
                        ),
                        const Expanded(child: SizedBox()),
                        IconButton(
                            onPressed: () {
                              showDialog(
                                  context: context,
                                  builder: (context) {
                                    return const AttachmentView();
                                  });
                            },
                            icon: Image.asset(
                              "assets/attachment.png",
                              height: 0.045 * screenHeight,
                            ))
                      ],
                    ),
                    const Divider(height: 1),
                    TabBar(
                      controller: tabController,
                      dividerHeight: 0,
                      labelColor: Bw.deepBlue,
                      indicatorColor: Bw.deepBlue,
                      labelStyle: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700),
                      unselectedLabelStyle: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w400),
                      tabs: const [
                        Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.camera_alt,
                                size: 25,
                              ),
                              SizedBox(width: 5),
                              Text('Camera'),
                            ],
                          ),
                        ),
                        Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.note_alt,
                                size: 25,
                              ),
                              // tabIndex == 1
                              //     ? Image.asset(
                              //         "assets/non_conformities_selected.png",
                              //         scale: 2.2,
                              //       )
                              //     : Image.asset(
                              //         "assets/non_conformities_unselected.png",
                              //         scale: 2.2,
                              //       ),
                              SizedBox(width: 5),
                              Text('Non-Conformities'),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Flexible(
                      child: Padding(
                        padding: EdgeInsets.only(
                            left: 20,
                            right: 20,
                            bottom: MediaQuery.of(context).viewInsets.bottom,
                            top: 10),
                        child: TabBarView(
                          controller: tabController,
                          children: [
                            SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Description',
                                    style: TextConstants.headingTextStyle1
                                        .copyWith(
                                      fontSize: 0.015 * screenWidth,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  TextFormField(
                                    controller: cameraDescriptionController,
                                    cursorColor: Colors.black,
                                    minLines: 4,
                                    maxLines: 4,
                                    showCursor: true,
                                    readOnly: true,
                                    onTap: () {
                                      fullScreenKeyboard(context,
                                          cameraDescriptionController.text,
                                          (text) {
                                        cameraDescriptionController.text = text;
                                        Constants
                                            .inspection
                                            .dependencies?[currentIndex]
                                            .description = text;
                                        Constants.myLocalDB.put(
                                            Constants.currentInspectionId,
                                            Constants.inspection.toJson());
                                      });
                                    },
                                    decoration: InputDecoration(
                                      hintText: 'Write Description'.trr,
                                      hintStyle: TextStyle(
                                        fontSize: 0.015 * screenWidth,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black.withOpacity(0.3),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 5),
                                      enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          borderSide: const BorderSide(
                                              width: 0.5,
                                              color: Color.fromRGBO(
                                                  166, 166, 166, 1))),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          borderSide: const BorderSide(
                                              width: 0.5,
                                              color: Color.fromRGBO(
                                                  166, 166, 166, 1))),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: <Widget>[
                                        CameraModule(
                                          tabName: 'DependencyCamera',
                                          dependencyCurrentIndex: currentIndex,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                ],
                              ),
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      if ((Constants
                                                  .inspection
                                                  .dependencies?[currentIndex]
                                                  .nonConformities ??
                                              [])
                                          .isEmpty)
                                        Center(
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                                top: screenHeight * 0.10),
                                            child: Text(
                                              'No Data Available'.trr,
                                              style: TextConstants
                                                  .headingTextStyle1
                                                  .copyWith(
                                                      fontSize: 34,
                                                      color:
                                                          const Color.fromRGBO(
                                                              35, 35, 35, 0.2)),
                                            ),
                                          ),
                                        )
                                      else
                                        for (NonConformities item in Constants
                                            .inspection
                                            .dependencies![currentIndex]
                                            .nonConformities!)
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                bottom: 10),
                                            child: InkWell(
                                              onLongPress: () {
                                                showDialog(
                                                    context: context,
                                                    builder: (context) {
                                                      return EditNonConformities(
                                                        nonConf: item,
                                                        dependencyCurrentIndex:
                                                            currentIndex,
                                                      );
                                                    }).whenComplete(() {
                                                  setState(() {});
                                                });
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                    color: const Color.fromRGBO(
                                                        166, 166, 166, 0.1),
                                                    border: Border.all(
                                                        color: Colors
                                                            .transparent)),
                                                padding:
                                                    const EdgeInsets.all(5),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    // if (Constants
                                                    //         .inspection.type ==
                                                    //     "conference")
                                                    //   Checkbox(
                                                    //       visualDensity:
                                                    //           const VisualDensity(
                                                    //               horizontal:
                                                    //                   -4),
                                                    //       value:
                                                    //           item.resolved ??
                                                    //               false,
                                                    //       onChanged:
                                                    //           (bool? val) {
                                                    //         final index = Constants
                                                    //             .inspection
                                                    //             .dependencies![
                                                    //                 currentIndex]
                                                    //             .nonConformities!
                                                    //             .indexOf(item);
                                                    //
                                                    //         // Constants.inspection
                                                    //         //             .dependencies![currentIndex].nonConformities![
                                                    //         //         index] =
                                                    //         //     NonConformities(
                                                    //         //         dependenciesConformitiesPhotos:
                                                    //         //             item
                                                    //         //                 .dependenciesConformitiesPhotos,
                                                    //         //         description: item
                                                    //         //             .description,
                                                    //         //         type: item.type,
                                                    //         //         cost: item.cost,
                                                    //         //         resolved:
                                                    //         //             item.resolved ==
                                                    //         //                     null
                                                    //         //                 ? true
                                                    //         //                 : !item
                                                    //         //                     .resolved!,
                                                    //         //         checkout: item
                                                    //         //             .checkout);
                                                    //
                                                    //         Constants
                                                    //             .inspection
                                                    //             .dependencies![
                                                    //                 currentIndex]
                                                    //             .nonConformities![
                                                    //                 index]
                                                    //             .resolved = item
                                                    //                     .resolved ==
                                                    //                 null
                                                    //             ? true
                                                    //             : !item
                                                    //                 .resolved!;
                                                    //
                                                    //         Constants.myLocalDB
                                                    //             .put(
                                                    //                 Constants
                                                    //                     .currentInspectionId,
                                                    //                 Constants
                                                    //                     .inspection
                                                    //                     .toJson())
                                                    //             .then((value) =>
                                                    //                 setState(
                                                    //                     () {}))
                                                    //             .onError((error,
                                                    //                     stackTrace) =>
                                                    //                 Debug(
                                                    //                     "dependency_non_conformity_resolved_save_error",
                                                    //                     error));
                                                    //       }),
                                                    //
                                                    if ((item.dependenciesConformitiesPhotos ??
                                                            [])
                                                        .isNotEmpty)
                                                      Row(
                                                        children: [
                                                          SizedBox(
                                                            width: 70,
                                                            height: 70,
                                                            child: item
                                                                    .dependenciesConformitiesPhotos![
                                                                        0]
                                                                    .image!
                                                                    .endsWith(
                                                                        '.mp4')
                                                                ? GestureDetector(
                                                                    onTap: () {
                                                                      Navigator
                                                                          .push(
                                                                        context,
                                                                        MaterialPageRoute(
                                                                          builder: (context) =>
                                                                              VideoPlayerWidget(
                                                                            videoPath:
                                                                                item.dependenciesConformitiesPhotos![0].image!,
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                    child:
                                                                        Stack(
                                                                      children: [
                                                                        VideoPlayerWidget(
                                                                          videoPath: item
                                                                              .dependenciesConformitiesPhotos![0]
                                                                              .image!,
                                                                          aspectRatio:
                                                                              1.0,
                                                                        ),
                                                                        const Center(
                                                                          child:
                                                                              Icon(
                                                                            Icons.play_arrow,
                                                                            size:
                                                                                50,
                                                                            color:
                                                                                Colors.white,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )
                                                                : GestureDetector(
                                                                    onTap: () {
                                                                      Navigator
                                                                          .push(
                                                                        context,
                                                                        MaterialPageRoute(
                                                                          builder: (context) =>
                                                                              ImagePreview(
                                                                            imagePath:
                                                                                item.dependenciesConformitiesPhotos![0].image!,
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                    child: Image
                                                                        .file(
                                                                      File(item
                                                                          .dependenciesConformitiesPhotos![
                                                                              0]
                                                                          .image!),
                                                                      fit: BoxFit
                                                                          .cover,
                                                                    ),
                                                                  ),
                                                          ),
                                                          const SizedBox(
                                                              width: 5),
                                                        ],
                                                      ),
                                                    if ((item.dependenciesConformitiesPhotos ??
                                                                [])
                                                            .length ==
                                                        2)
                                                      SizedBox(
                                                        width: 70,
                                                        height: 70,
                                                        child: item
                                                                .dependenciesConformitiesPhotos![
                                                                    1]
                                                                .image!
                                                                .endsWith(
                                                                    '.mp4')
                                                            ? GestureDetector(
                                                                onTap: () {
                                                                  Navigator
                                                                      .push(
                                                                    context,
                                                                    MaterialPageRoute(
                                                                      builder:
                                                                          (context) =>
                                                                              VideoPlayerWidget(
                                                                        videoPath: item
                                                                            .dependenciesConformitiesPhotos![1]
                                                                            .image!,
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                                child: Stack(
                                                                  children: [
                                                                    VideoPlayerWidget(
                                                                      videoPath: item
                                                                          .dependenciesConformitiesPhotos![
                                                                              1]
                                                                          .image!,
                                                                      aspectRatio:
                                                                          1.0,
                                                                    ),
                                                                    const Center(
                                                                      child:
                                                                          Icon(
                                                                        Icons
                                                                            .play_arrow,
                                                                        size:
                                                                            50,
                                                                        color: Colors
                                                                            .white,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              )
                                                            : GestureDetector(
                                                                onTap: () {
                                                                  Navigator
                                                                      .push(
                                                                    context,
                                                                    MaterialPageRoute(
                                                                      builder:
                                                                          (context) =>
                                                                              ImagePreview(
                                                                        imagePath: item
                                                                            .dependenciesConformitiesPhotos![1]
                                                                            .image!,
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                                child:
                                                                    Image.file(
                                                                  File(item
                                                                      .dependenciesConformitiesPhotos![
                                                                          1]
                                                                      .image!),
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                      )
                                                    else if ((item.dependenciesConformitiesPhotos ??
                                                                [])
                                                            .length >
                                                        2)
                                                      GestureDetector(
                                                        onTap: () {
                                                          List<String> img = [];
                                                          item.dependenciesConformitiesPhotos!
                                                              .map((e) {
                                                            if (e.image != null)
                                                              img.add(e.image!);
                                                          }).toList();
                                                          nextScreen(
                                                              context,
                                                              ViewGallery(
                                                                  galleryPaths:
                                                                      img));
                                                        },
                                                        child: Stack(
                                                          alignment:
                                                              Alignment.center,
                                                          children: [
                                                            SizedBox(
                                                              width: 70,
                                                              height: 70,
                                                              child: Opacity(
                                                                opacity: 0.3,
                                                                child: item
                                                                        .dependenciesConformitiesPhotos![
                                                                            1]
                                                                        .image!
                                                                        .endsWith(
                                                                            '.mp4')
                                                                    ? Stack(
                                                                        children: [
                                                                          VideoPlayerWidget(
                                                                            videoPath:
                                                                                item.dependenciesConformitiesPhotos![1].image!,
                                                                            aspectRatio:
                                                                                1.0,
                                                                          ),
                                                                          const Center(
                                                                            child:
                                                                                Icon(
                                                                              Icons.play_arrow,
                                                                              size: 50,
                                                                              color: Colors.white,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      )
                                                                    : Image
                                                                        .file(
                                                                        File(item
                                                                            .dependenciesConformitiesPhotos![1]
                                                                            .image!),
                                                                        fit: BoxFit
                                                                            .cover,
                                                                      ),
                                                              ),
                                                            ),
                                                            Text(
                                                              '+ ${(item.dependenciesConformitiesPhotos ?? []).length - 1}',
                                                              style:
                                                                  setTextStyle(
                                                                      22,
                                                                      FontWeight
                                                                          .w700),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    Flexible(
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 5),
                                                        child: Text(
                                                          item.description ??
                                                              '',
                                                          style: setTextStyle(
                                                              screenWidth *
                                                                  0.018,
                                                              FontWeight.w400),
                                                          maxLines: 4,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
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
                                            return AddNonConformities(
                                              dependencyCurrentIndex:
                                                  currentIndex,
                                            );
                                          }).whenComplete(() {
                                        setState(() {});
                                      });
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
                                          .copyWith(
                                              fontSize: 18,
                                              color: Bw.pureWhite),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            Card(
              child: Container(
                color: Colors.transparent,
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.235 * screenWidth
                    : 0.05 * screenWidth,
                child: ListView(
                  children: [
                    ListTile(
                      tileColor: Bw.deepBlue,
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(7))),
                      contentPadding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 12,
                        vertical: -10,
                      ),
                      visualDensity: const VisualDensity(
                        horizontal: 0,
                        vertical: -4,
                      ),
                      title: const Padding(
                        padding: EdgeInsets.only(left: 30),
                        child: Center(
                          child: Text(
                            'Items',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      trailing: InkWell(
                        onTap: () {
                          if (deleteMode == true) {
                            final deleteSelected =
                                deleteCheckboxStatus.where((e) => e == true);
                            if (deleteSelected.isEmpty) {
                              setState(() {
                                deleteMode = !deleteMode;
                              });
                              return;
                            }
                            deleteDialog(context, () {
                              deleteCheckboxStatus.map((e) {
                                int index = deleteCheckboxStatus.indexOf(e);
                                Debug("dep_index", index);
                                if (deleteCheckboxStatus[index]) {
                                  updateDependencyType(
                                      Constants.inspection.dependencies![index]
                                          .type!,
                                      type: (Constants
                                              .inspection
                                              .dependencies?[currentIndex]
                                              .name) ??
                                          '');
                                  Constants.inspection
                                      .dependencies?[currentIndex].areas
                                      ?.removeAt(index);
                                }
                              }).toList();

                              updateCheckboxList();

                              Constants.myLocalDB.put(
                                  Constants.currentInspectionId,
                                  Constants.inspection.toJson());
                              setState(() {
                                deleteMode = !deleteMode;
                              });
                            });
                          } else {
                            setState(() {
                              deleteMode = !deleteMode;
                            });
                          }
                        },
                        child: deleteMode
                            ? const Icon(
                                Icons.delete,
                                color: Bw.pureWhite,
                                size: 15,
                              )
                            : const Icon(
                                Icons.edit,
                                color: Bw.pureWhite,
                                size: 15,
                              ),
                      ),
                    ),
                    SizedBox(
                      height: screenHeight * 0.62,
                      child: ReorderableListView(
                          physics: const ClampingScrollPhysics(),
                          shrinkWrap: true,
                          children: [
                            for (int i = 0;
                                i <
                                    (Constants
                                                .inspection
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
                                      nextScreen(
                                          context,
                                          areas.Areas(
                                              dependencyCurrentIndex:
                                                  currentIndex,
                                              areaCurrentIndex: i));
                                    },
                                    child: SizedBox(
                                      height: 40,
                                      child: Row(
                                        children: <Widget>[
                                          deleteMode
                                              ? Checkbox(
                                                  activeColor: Bw.lightBlue,
                                                  value:
                                                      deleteCheckboxStatus[i],
                                                  onChanged: (bool? newValue) =>
                                                      setState(() {
                                                    deleteCheckboxStatus[i] =
                                                        newValue ?? false;
                                                  }),
                                                )
                                              : const SizedBox(
                                                  width: 20,
                                                  height: 50,
                                                ),
                                          Expanded(
                                              child: Text(
                                            Constants
                                                    .inspection
                                                    .dependencies?[currentIndex]
                                                    .areas?[i]
                                                    .name ??
                                                '',
                                            style: TextConstants
                                                .subheadingTextStyle1
                                                .copyWith(
                                                    fontWeight: FontWeight.w700,
                                                    color: Bw.lightBlue,
                                                    fontSize:
                                                        0.013 * screenWidth),
                                          )),
                                          deleteMode
                                              ? InkWell(
                                                  onTap: () {
                                                    showDialog(
                                                        context: context,
                                                        builder: (context) =>
                                                            EditDialog(
                                                                type: 'area',
                                                                value: Constants
                                                                        .inspection
                                                                        .dependencies?[
                                                                            currentIndex]
                                                                        .areas?[
                                                                            i]
                                                                        .name ??
                                                                    '',
                                                                onSave: (String
                                                                    updatedValue) {
                                                                  setState(() {
                                                                    Characteristics
                                                                        newCharacteristic =
                                                                        Characteristics
                                                                            .fromJson({
                                                                      'name':
                                                                          updatedValue
                                                                    });
                                                                    Constants
                                                                        .inspection
                                                                        .dependencies?[
                                                                            currentIndex]
                                                                        .areas?[Constants
                                                                            .inspection
                                                                            .dependencies![
                                                                                currentIndex]
                                                                            .areas!
                                                                            .indexWhere((element) =>
                                                                                element.name ==
                                                                                Constants.inspection.dependencies?[currentIndex].areas?[i].name)]
                                                                        .name = updatedValue;

                                                                    Constants.myLocalDB.put(
                                                                        Constants
                                                                            .currentInspectionId,
                                                                        Constants
                                                                            .inspection
                                                                            .toJson());
                                                                    deleteMode =
                                                                        false;
                                                                  });

                                                                  popScreen(
                                                                      context);
                                                                }));
                                                  },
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
                                    ),
                                  ),

                                  //
                                  // GestureDetector(
                                  //   onLongPress: () {
                                  //     showDialog(
                                  //         context: context,
                                  //         builder: (context) => EditDialog(
                                  //             type: 'area',
                                  //             value: Constants
                                  //                     .inspection
                                  //                     .dependencies?[
                                  //                         currentIndex]
                                  //                     .areas?[i]
                                  //                     .name ??
                                  //                 '',
                                  //             onSave: (String updatedValue) {
                                  //               setState(() {
                                  //                 Characteristics
                                  //                     newCharacteristic =
                                  //                     Characteristics.fromJson({
                                  //                   'name': updatedValue
                                  //                 });
                                  //                 Constants
                                  //                     .inspection
                                  //                     .dependencies?[
                                  //                         currentIndex]
                                  //                     .areas?[Constants
                                  //                         .inspection
                                  //                         .dependencies![
                                  //                             currentIndex]
                                  //                         .areas!
                                  //                         .indexWhere((element) =>
                                  //                             element.name ==
                                  //                             Constants
                                  //                                 .inspection
                                  //                                 .dependencies?[
                                  //                                     currentIndex]
                                  //                                 .areas?[i]
                                  //                                 .name)]
                                  //                     .name = updatedValue;
                                  //
                                  //                 Constants.myLocalDB.put(
                                  //                     Constants
                                  //                         .currentInspectionId,
                                  //                     Constants.inspection
                                  //                         .toJson());
                                  //               });
                                  //
                                  //               popScreen(context);
                                  //             }));
                                  //   },
                                  //   onTap: () {
                                  //     nextScreen(
                                  //         context,
                                  //         areas.Areas(
                                  //             dependencyCurrentIndex:
                                  //                 currentIndex,
                                  //             areaCurrentIndex: i));
                                  //   },
                                  //   child: Container(
                                  //     margin: const EdgeInsets.all(10),
                                  //     decoration: const BoxDecoration(
                                  //         // color: i == currentIndex
                                  //         //     ? Bw.lightBlue
                                  //         //     : Colors.transparent,
                                  //         borderRadius: BorderRadius.all(
                                  //             Radius.circular(7))),
                                  //     child: ListTile(
                                  //       minTileHeight: 10,
                                  //       visualDensity: const VisualDensity(
                                  //         horizontal: 0,
                                  //         vertical: -4,
                                  //       ),
                                  //       title: Text(
                                  //         Constants
                                  //                 .inspection
                                  //                 .dependencies?[currentIndex]
                                  //                 .areas?[i]
                                  //                 .name ??
                                  //             '',
                                  //         style: TextConstants
                                  //             .subheadingTextStyle1
                                  //             .copyWith(
                                  //                 color: Bw.lightBlue,
                                  //                 fontSize: 0.015 * screenWidth,
                                  //                 fontWeight: FontWeight.w700),
                                  //       ),
                                  //       trailing: Icon(
                                  //         Icons.arrow_forward_ios,
                                  //         size: 0.015 * screenWidth,
                                  //         color: Bw.lightBlue,
                                  //       ),
                                  //     ),
                                  //   ),
                                  // ),
                                  //

                                  if (i + 1 !=
                                      (Constants
                                                  .inspection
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
                          onReorder: (int oldIndex, int newIndex) {
                            setState(() {
                              if (oldIndex < newIndex) {
                                newIndex -= 1;
                              }
                              final item = Constants
                                  .inspection.dependencies?[currentIndex].areas
                                  ?.removeAt(oldIndex);

                              if (item != null) {
                                Constants.inspection.dependencies?[currentIndex]
                                    .areas
                                    ?.insert(newIndex, item);
                              }
                              updateCheckboxList();
                              Constants.myLocalDB.put(
                                  Constants.currentInspectionId,
                                  Constants.inspection.toJson());
                            });
                          }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: SizedBox(
        height: 40,
        width: 40,
        child: FloatingActionButton(
          onPressed: () {

            //updateDependencyType("Floor",type: "Kitchen");
            nextScreen(
                context,
                AddNew(
                    callback: callbackFunction,
                    title:
                        Constants.inspection.dependencies?[currentIndex].name ??
                            '',
                    currentIndex: currentIndex));

            // showDialog(
            //     context: context,
            //     builder: (context) {
            //       return AddAreaDialog(
            //           callback: () {
            //             setState(() {});
            //             Get.back();
            //           },
            //           dependencyCurrentIndex: currentIndex);
            //     });
          },
          backgroundColor: Bw.lightBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.0),
          ),
          child: const Icon(
            size: 35,
            Icons.add,
            color: Bw.pureWhite,
          ), // Set the desired color
        ),
      ),
    );
  }
}
