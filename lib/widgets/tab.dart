import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/pages/tabPages/basic/basic.dart';
import 'package:fabioo/pages/tabPages/general/general.dart';
import 'package:fabioo/pages/tabPages/nonConformities/non_conformities.dart';
import 'package:fabioo/pages/tabPages/summary/summary.dart';
import 'package:fabioo/pages/tabpages/Dependencies/dependencies.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';

class TabContent extends StatefulWidget {
  const TabContent({Key? key, required this.inspection}) : super(key: key);
  final Inspection inspection;

  @override
  _TabContentState createState() => _TabContentState();
}

class _TabContentState extends State<TabContent>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late ScrollController _scrollController;

  List<BasicInformation> basicInfo = <BasicInformation>[];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this, initialIndex: 0);
    _tabController.addListener(() {
      if (_tabController.index == 2) {
        // If scrolling towards the right and reaching index 2, skip to index 3
        _tabController.animateTo(3);
      }
    });
    Constants.myLocalDB
        .put('summary', Constants.myLocalDB.get('summary') ?? {});
  }

  // void _scrollListener() {
  //   if (_scrollController.position.pixels == 0 && _tabController.index == 0) {
  //     // If at the beginning and on index 0, prevent scrolling left
  //     _scrollController.jumpTo(1);
  //   }
  // }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    setState(() {
      if (index == 2) {
        // Navigating to the third tab/page
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => Dependencies(
                    inspection: widget.inspection,
                  )),
        ).then((_) {
          // When returning from the third page, set the tab index back to 1
          _tabController.animateTo(1);
        });
      } else {
        // For other tabs, just set the tab index
        _tabController.index = index;
      }
    });
  }

//  @override
//   void dispose() {
//     _tabController.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }
// }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    basicInfo = widget.inspection.basicInformation!;
    return DefaultTabController(
      length: 5,
      child: Padding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Column(
          // mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 10),
            Container(
              width: MediaQuery.of(context).size.shortestSide < 600
                  ? 0.83 * screenWidth
                  : 0.05 * screenWidth,
              height: (MediaQuery.of(context).size.shortestSide < 600)
                  ? 0.06 * screenWidth
                  : 0.3 * screenWidth,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Bw.skyBlue2,
                border: Border.all(color: Bw.lightBlue),
              ),
              child: GestureDetector(
                onHorizontalDragEnd: (details) {
                  if (details.primaryVelocity! < 0) {
                    // Swiped from right to left, go to index 2
                    _tabController.animateTo(3);
                  }
                },
                child: TabBar(
                  dividerColor: Colors.transparent,
                  // labelPadding: EdgeInsets.only(right: 5, left: 5),
                  padding: const EdgeInsets.only(
                      top: 5, bottom: 5, right: 10, left: 10),
                  indicatorSize: TabBarIndicatorSize.tab,
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: Bw.deepBlue,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  // indicatorPadding: const EdgeInsets.symmetric(
                  //   vertical: 5,
                  //   horizontal: 5,
                  // ),
                  //labelPadding: const EdgeInsets.symmetric(horizontal: 5),
                  labelStyle: TextConstants.headingTextStyle5.copyWith(
                    fontSize: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.014 * screenWidth
                        : 0.05 * screenWidth,
                  ),
                  unselectedLabelStyle:
                      TextConstants.headingTextStyle2.copyWith(
                    fontSize: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.014 * screenWidth
                        : 0.05 * screenWidth,
                  ),
                  // labelStyle: TextStyle(
                  // fontSize: MediaQuery.of(context).size.shortestSide < 600
                  //     ? 0.015 * screenWidth
                  //     : 0.05 * screenWidth,
                  //   fontWeight: FontWeight.w700,
                  // ),
                  // unselectedLabelStyle: TextStyle(
                  //   fontSize: MediaQuery.of(context).size.shortestSide < 600
                  //       ? 0.015 * screenWidth
                  //       : 0.05 * screenWidth,
                  //   fontWeight: FontWeight.w400,
                  // ),
                  labelColor: Bw.pureWhite,

                  unselectedLabelColor: AppColors.text,
                  onTap: _onTabTapped,
                  tabs: [
                    Tab(
                      text: "General Information".trr,
                    ),
                    Tab(
                      text: "Basics".trr,
                    ),
                    Tab(
                      text: "Dependencies".trr,
                    ),
                    Tab(
                      text: "Summary".trr,
                    ),
                    Tab(
                      text: "Non-Conformities".trr,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Flexible(
              child: TabBarView(
                controller: _tabController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  GeneralInformation(
                    inspection: widget.inspection,
                  ),
                  Basic(
                    basicinformation: basicInfo,
                    id: widget.inspection.sId.toString(),
                  ),
                  Dependencies(
                    inspection: widget.inspection,
                  ),
                  Summary(),
                  NonConformities(),
                  // Container(
                  //   alignment: Alignment.center,
                  //   child: const Text("Non-Conformities Content"),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
