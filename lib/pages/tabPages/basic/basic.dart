import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/pages/tabPages/basic/garage.dart';
import 'package:fabioo/pages/tabPages/basic/gas.dart';
import 'package:fabioo/pages/tabPages/basic/letter_box.dart';
import 'package:fabioo/pages/tabPages/basic/updated_basic_information_data.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fabioo/pages/inspectorPage/inspection_controller.dart';
import '../../../clean_architecture/core/utils/screen_size.dart';
import 'electricity.dart';
import 'fascade.dart';
import 'keys.dart';
import 'water.dart';

class Basic extends StatefulWidget {
  final List<BasicInformation> basicinformation;
  final String id;

  const Basic({Key? key, required this.basicinformation, required this.id})
      : super(key: key);

  @override
  State<Basic> createState() => _BasicState();
}

class _BasicState extends State<Basic> with TickerProviderStateMixin {
  late TabController tabController;
  List<String> tabNames = [
    'Fascade',
    'Keys',
    'Electricity',
    'Water',
    'Gas',
    'Letter Box',
    'Garage'
  ];
  int selectedTabIndex = 0;

  final InspectorController controller = Get.put(InspectorController());

  final BasicInformationController basicInfo =
  Get.put(BasicInformationController());

  @override
  void initState() {
    super.initState();
    Constants.myLocalDB.put(
        'basicinformation', Constants.myLocalDB.get('basicinformation') ?? []);
    tabController = TabController(length: 7, vsync: this);
    tabController.addListener(() {
      setState(() {
        selectedTabIndex = tabController.index;
      });
    });
  }

  ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery
        .of(context)
        .size
        .width;
    double screenHeight = MediaQuery
        .of(context)
        .size
        .height;
    return Stack(
      children: [
    Row(
    children: [
    SizedBox(
    //width: getSize(context, 0.3, 0.05, screenWidth),
    height: 500,
      child: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            _buildTab(0),
            SizedBox(
              height: MediaQuery
                  .of(context)
                  .size
                  .shortestSide < 600
                  ? 0.01 * screenHeight
                  : 0.05 * screenHeight,
            ),
            _buildTab(1),
            SizedBox(
              height: MediaQuery
                  .of(context)
                  .size
                  .shortestSide < 600
                  ? 0.01 * screenHeight
                  : 0.05 * screenHeight,
            ),
            _buildTab(2),
            SizedBox(
              height: MediaQuery
                  .of(context)
                  .size
                  .shortestSide < 600
                  ? 0.01 * screenHeight
                  : 0.05 * screenHeight,
            ),
            _buildTab(3),
            SizedBox(
              height: MediaQuery
                  .of(context)
                  .size
                  .shortestSide < 600
                  ? 0.01 * screenHeight
                  : 0.05 * screenHeight,
            ),
            _buildTab(4),
            SizedBox(
              height: MediaQuery
                  .of(context)
                  .size
                  .shortestSide < 600
                  ? 0.01 * screenHeight
                  : 0.05 * screenHeight,
            ),
            _buildTab(5),
            SizedBox(
              height: MediaQuery
                  .of(context)
                  .size
                  .shortestSide < 600
                  ? 0.01 * screenHeight
                  : 0.05 * screenHeight,
            ),
            _buildTab(6),
            SizedBox(
              height: MediaQuery
                  .of(context)
                  .size
                  .shortestSide < 600
                  ? 0.01 * screenHeight
                  : 0.05 * screenHeight,
            ),
          ],
        ),
      ),
    ),
    SizedBox(
    width: 0.02 * screenWidth,
    ),
    Expanded(
    child: SizedBox(
    height: MediaQuery.of(context).size.shortestSide < 600
    ? 0.9 * screenHeight
        : 0.05 * screenHeight,
    // /color: Colors.blue,
    child: _buildTabViewContent(selectedTabIndex),
    ),
    ),
    ],
    ),
    Positioned(
    left: 90,
    bottom: 0,
    child: InkWell(
    onTap: () => _scrollController.animateTo(_scrollController.position.maxScrollExtent,
    duration: const Duration(milliseconds: 500), curve: Curves.ease),
    child: Container(
    height: 30,
    width: 30,
    decoration: const BoxDecoration(color: Colors.white70,shape: BoxShape.circle),
    child: const Icon(Icons.arrow_downward,color: Colors.black26)),
    )),
    ]
    ,
    );
  }

  Widget _buildTab(int index) {
    double screenWidth = MediaQuery
        .of(context)
        .size
        .width;
    double screenHeight = MediaQuery
        .of(context)
        .size
        .height;
    return InkWell(
      onTap: () {
        tabController.animateTo(index);
      },
      child: Container(
        height: MediaQuery
            .of(context)
            .size
            .shortestSide < 600
            ? 0.095 * screenHeight
            : 0.05 * screenHeight,
        width: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            color: selectedTabIndex == index ? Bw.deepBlue : Bw.borderColor,
          ),
          color: selectedTabIndex == index ? Bw.deepBlue : AppColors.container,
        ),
        child: Row(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 0.02 * screenWidth),
              child: Text(
                tabNames.isNotEmpty && index < tabNames.length
                    ? tabNames[index].trr
                    : 'Tab $index',
                style: TextStyle(
                  fontSize: 0.02 * screenWidth,
                  fontWeight: selectedTabIndex == index
                      ? FontWeight.w500
                      : FontWeight.w400,
                  color:
                  selectedTabIndex == index ? Bw.pureWhite : Bw.labelBlack,
                ),
              ),
            ),
            const Spacer(),
            Padding(
              padding: EdgeInsets.only(
                  top: 0.01 * screenHeight, right: 0.01 * screenWidth),
              child: Icon(
                Icons.arrow_forward_ios,
                size: 0.02 * screenWidth,
                color: selectedTabIndex == index
                    ? Bw.pureWhite.withOpacity(0.7)
                    : Bw.labelBlack.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabViewContent(int index) {
    if (widget.basicinformation
        .any((element) => element.metertype == 'Fascade')) {
      basicInfo.setUpdatedFascade(widget.basicinformation
          .firstWhere((element) => element.metertype == 'Fascade'));
    }
    if (widget.basicinformation.any((element) => element.metertype == 'Keys')) {
      basicInfo.setUpdatedKeys(widget.basicinformation
          .firstWhere((element) => element.metertype == 'Keys'));
    }
    if (widget.basicinformation
        .any((element) => element.metertype == 'Electricity')) {
      basicInfo.setUpdatedElectricity(widget.basicinformation
          .firstWhere((element) => element.metertype == 'Electricity'));
    }
    if (widget.basicinformation
        .any((element) => element.metertype == 'Water')) {
      basicInfo.setUpdatedWater(widget.basicinformation
          .firstWhere((element) => element.metertype == 'Water'));
    }
    if (widget.basicinformation.any((element) => element.metertype == 'Gas')) {
      basicInfo.setUpdatedGas(widget.basicinformation
          .firstWhere((element) => element.metertype == 'Gas'));
    }
    if (widget.basicinformation
        .any((element) => element.metertype == 'LetterBox')) {
      basicInfo.setUpdatedLetterBox(widget.basicinformation
          .firstWhere((element) => element.metertype == 'LetterBox'));
    }
    if (widget.basicinformation
        .any((element) => element.metertype == 'Garage')) {
      basicInfo.setUpdatedGarage(widget.basicinformation
          .firstWhere((element) => element.metertype == 'Garage'));
    }

    switch (index) {
      case 0:
      //return Text("fhkfhklfhg");
        return Fascade();

      case 1:
        return Keys();
      case 2:
        return Electricity(id: widget.id);

      case 3:
        return Water(id: widget.id);

      case 4:
        return Gas(id: widget.id);

      case 5:
        return LetterBox(id: widget.id);

      case 6:
        return Garage(id: widget.id);

      default:
        return Container(
          color: Colors.red,
        ); // Return an empty container for unknown index
    }
  }

  bool setBasicInfoId(String tab) {
    return controller.allInspections != null &&
        controller.selectedInspectionIndex != null &&
        controller.allInspections![controller.selectedInspectionIndex!]
            .basicInformation !=
            null &&
        controller.allInspections![controller.selectedInspectionIndex!]
            .basicInformation!
            .any((element) => element.metertype == tab);
  }
}
