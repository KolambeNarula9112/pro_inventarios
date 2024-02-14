import 'package:fabioo/widgets/appbar.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/widgets/drawer/drawer.dart';
import 'package:fabioo/widgets/tab.dart';
import 'package:flutter/material.dart';

class EditScreen extends StatefulWidget {
  const EditScreen({super.key});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      drawer:  MyDrawer(),
      appBar: const MyAppBar(
        title: "",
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
          const Expanded(
            child: TabContent(),
          )
        ],
      ),
    );
  }
}
