import 'package:fabioo/pages/tabpages/basic/garage.dart';
import 'package:fabioo/pages/tabpages/basic/gas.dart';
import 'package:fabioo/pages/tabpages/basic/letter_box.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

import 'electricity.dart';
import 'fascade.dart';
import 'keys.dart';
import 'water.dart';

class Basic extends StatefulWidget {
  const Basic({Key? key}) : super(key: key);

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

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 7, vsync: this);
    tabController.addListener(() {
      setState(() {
        selectedTabIndex = tabController.index;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Row(
      children: [
        Container(
          // width: 250,
          width: MediaQuery.of(context).size.shortestSide < 600
              ? 0.3 * screenWidth
              : 0.05 * screenWidth,
          height: 500,
          //color: Colors.black45,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildTab(0),
                SizedBox(
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.01 * screenHeight
                      : 0.05 * screenHeight,
                ),
                _buildTab(1),
                SizedBox(
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.01 * screenHeight
                      : 0.05 * screenHeight,
                ),
                _buildTab(2),
                SizedBox(
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.01 * screenHeight
                      : 0.05 * screenHeight,
                ),
                _buildTab(3),
                SizedBox(
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.01 * screenHeight
                      : 0.05 * screenHeight,
                ),
                _buildTab(4),
                SizedBox(
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.01 * screenHeight
                      : 0.05 * screenHeight,
                ),
                _buildTab(5),
                SizedBox(
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.01 * screenHeight
                      : 0.05 * screenHeight,
                ),
                _buildTab(6),
                SizedBox(
                  height: MediaQuery.of(context).size.shortestSide < 600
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
          child: Container(
             height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.9 * screenHeight
                      : 0.05 * screenHeight,
            // /color: Colors.blue,
            child: _buildTabViewContent(selectedTabIndex),
          ),
        ),
      ],
    );
  }

  Widget _buildTab(int index) {
      double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return InkWell(
      onTap: () {
        tabController.animateTo(index);
      },
      child: Padding(
        padding: const EdgeInsets.only(left: 78),
        child: Container(
          height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.095 * screenHeight
                      : 0.05 * screenHeight,
          width: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border: Border.all(
              color: selectedTabIndex == index
                  ? AppColors.primary
                  : AppColors.container,
            ),
            color: selectedTabIndex == index
                ? AppColors.primary
                : AppColors.container,
          ),
          child: Row(
            children: [
              Padding(
                padding:  EdgeInsets.only(left: 0.02*screenWidth),
                child: Text(
                  tabNames.isNotEmpty && index < tabNames.length
                      ? tabNames[index]
                      : 'Tab $index',
                  style: TextStyle(
                    fontSize: 0.02*screenWidth,
                    fontWeight: selectedTabIndex == index
                        ? FontWeight.w700
                        : FontWeight.w400,
                    color: AppColors.text,
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding:  EdgeInsets.only(top: 0.01*screenHeight, right: 0.01*screenWidth),
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 0.02*screenWidth,
                  color: Colors.black.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabViewContent(int index) {
    switch (index) {
      case 0:
        return const Fascade();
      case 1:
        return const Keys();
      case 2:
        return const Electricity();
      case 3:
        return const Water();
      case 4:
        return const Gas();
      case 5:
        return const LetterBox();
      case 6:
        return const Garage();
      default:
        return Container(); // Return an empty container for unknown index
    }
  }
}
