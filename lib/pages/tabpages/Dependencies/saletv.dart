import 'dart:math';

import 'package:flutter/material.dart';

import '../../../component/camera/camera_modeule.dart';
import '../../../component/popupmenu/popup_dependency.dart';
import '../../../theme/color.dart';
import 'dart:math' as math;

class SaleTVPage extends StatefulWidget {
  const SaleTVPage({Key? key}) : super(key: key);

  @override
  State<SaleTVPage> createState() => _SaleTVPageState();
}

class _SaleTVPageState extends State<SaleTVPage> {
  String selectedItem = '';

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Row(
        children: [
          Column(
            children: [
              Container(
                color: AppColors.dependency,
                width: 191,
                height: 410,
                child: ListView(
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 12,
                        vertical: -10,
                      ),
                      visualDensity: const VisualDensity(
                        horizontal: 0,
                        vertical: -4,
                      ),
                      title: const Text(
                        'Dependencies',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      trailing: Image.asset(
                        "assets/navigation.png",
                        height: 32,
                        width: 32,
                      ),
                    ),
                    const Divider(
                      color: Colors.white,
                      height: 0,
                    ),
                    buildListItem('Sale TV'),
                    Divider(
                      color: AppColors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildListItem('Bedroom 2'),
                    Divider(
                      color: AppColors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildListItem('Kitchen'),
                    Divider(
                      color: AppColors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildListItem('Bathroom 1'),
                    Divider(
                      color: AppColors.white.withOpacity(0.5),
                      height: 0,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 70,
                width: 460,
                color: Colors.amber,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 20,
                        top: 18,
                      ),
                      child: Image.asset(
                        "assets/backarrow.png",
                        height: 18,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(
                      width: 150,
                    ),
                    const Padding(
                      padding: EdgeInsets.only(
                        // left: 20,
                        top: 20,
                      ),
                      child: Text(
                        "Photos",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 150,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        // left: 20,
                        top: 20,
                      ),
                      child: Image.asset(
                        "assets/attachment.png",
                        height: 20,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Container(
                    width: 460,
                    height: 340,
                    //color: Colors.red,
                    child: DefaultTabController(
                      length: 2, // Number of tabs
                      child: Column(
                        children: [
                          const TabBar(
                            indicatorColor: AppColors.primary,
                            tabs: [
                              Tab(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.camera_alt),
                                    SizedBox(width: 5),
                                    Text('Camera'),
                                  ],
                                ),
                              ),
                              Tab(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.camera_alt),
                                    SizedBox(width: 5),
                                    Text('Non-Conformities'),
                                  ],
                                ),
                              ),
                            ],
                            labelColor:
                                AppColors.primary, // Color of selected tab text
                          ),
                          Expanded(
                            child: TabBarView(
                              children: [
                                ListView(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(
                                            left: 0.02 * screenWidth,
                                          ),
                                          child: Text(
                                            "Description",
                                            style: TextStyle(
                                              fontSize: 0.015 * screenWidth,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(
                                            left: 0.02 * screenWidth,
                                            top: 10,
                                          ),
                                          child: Stack(
                                            children: [
                                              Container(
                                                width: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.55 * screenWidth
                                                    : 0.05 * screenWidth,
                                                height: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.18 * screenHeight
                                                    : 0.05 * screenHeight,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  border: Border.all(
                                                    color: AppColors.divider
                                                        .withOpacity(0.5),
                                                  ),
                                                ),
                                                child: TextField(
                                                  maxLines: 4,
                                                  minLines: 3,
                                                  decoration: InputDecoration(
                                                    hintText:
                                                        'Write Description',
                                                    hintStyle: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: AppColors.text
                                                          .withOpacity(0.3),
                                                    ),
                                                    border: InputBorder.none,
                                                    contentPadding:
                                                        const EdgeInsets.only(
                                                      left: 10,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 15),
                                          child: CameraModule(),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const Center(
                                  child: Text(
                                    'Content for Tab 2',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            children: [
              Container(
                color: AppColors.dependency,
                width: 163,
                height: 410,
                child: ListView(
                  children: [
                    ListTile(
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
                      trailing: Image.asset(
                        "assets/navigation.png",
                        height: 32,
                        width: 32,
                      ),
                    ),
                    const Divider(
                      color: Colors.white,
                      height: 0,
                    ),
                    buildListItem('Floor'),
                    Divider(
                      color: AppColors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildListItem('Wall'),
                    Divider(
                      color: AppColors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildListItem('Ceiling'),
                    Divider(
                      color: AppColors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildListItem("Condition"),
                    Divider(
                      color: AppColors.white.withOpacity(0.5),
                      height: 0,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
       floatingActionButton: SizedBox(
        height: 34,
        width: 34,
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: AppColors.primary,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.0),
          ),
          child: const Icon(Icons.add), // Set the desired color
        ),
      ),
    );
  }

  Widget buildListItem(String item) {
    bool isSelected = selectedItem == item;
    return ListTile(
      visualDensity: const VisualDensity(
        horizontal: 0,
        vertical: -4,
      ),
      title: GestureDetector(
        onTap: () {
          setState(() {
            selectedItem = item;
          });
        },
        child: Text(
          item,
          style: TextStyle(
              color: isSelected ? AppColors.primary : AppColors.white,
              fontSize: 14, // Change font size to 20 if selected
              fontWeight: isSelected
                  ? FontWeight.w700
                  : FontWeight.w400 //FontWeight.w700,
              ),
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 12,
        color: isSelected ? AppColors.primary : AppColors.white,
      ),
    );
  }
}
