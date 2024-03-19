import 'package:fabioo/model/inspections_model.dart';
import 'package:fabioo/pages/inspectorpage/inspection_controller.dart';
import 'package:fabioo/widgets/appbar.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/widgets/drawer/drawer.dart';
import 'package:fabioo/widgets/tab.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class EditScreen extends StatefulWidget {
  final String id;
  EditScreen({super.key,required this.id});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;


  final InspectorController inspectionController = Get.find();
  late Inspection inspectionData;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    print("idddd ${widget.id}");
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    inspectionData = inspectionController.allInspections!.firstWhere((element) => element.sId == widget.id);

    return Scaffold(
      drawer:  MyDrawer(),
      appBar: MyAppBar(
        title: "", inspection: inspectionData,
      ),
      drawerScrimColor: Colors.black.withOpacity(0.4),
      body: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.shortestSide < 600
                ? 1 * screenWidth
                : 1 * screenWidth,
            height: MediaQuery.of(context).size.shortestSide < 600
                ? 0.001 * screenHeight
                : 0.05 * screenHeight,
            color: AppColors.line,
          ),
          Expanded(
            child: TabContent(inspection: inspectionData,),
          )
        ],
      ),
    );
  }




}
