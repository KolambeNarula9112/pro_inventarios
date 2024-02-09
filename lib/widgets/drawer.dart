import 'dart:convert';

import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../routes.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({Key? key});

  Future<List<Map<String, dynamic>>> _loadItems() async {
    String jsonString = await rootBundle.loadString('assets/navigation.json');
    List<Map<String, dynamic>> items =
        List<Map<String, dynamic>>.from(json.decode(jsonString)['items']);
    return items;
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Drawer(
      width: 0.2 * screenWidth,
      child: FutureBuilder(
        future: _loadItems(),
        builder: (context, AsyncSnapshot<List<Map<String, dynamic>>> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Container();
          } else if (snapshot.hasError) {
            print("Error loading data: ${snapshot.error}");
            return const Text('Error loading data');
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Text('No data available');
          }

          List<Map<String, dynamic>> items = snapshot.data!;

          return Column(
            children: [
              Container(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.2 * screenWidth
                    : 0.05 * screenWidth,
                height: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.21 * screenHeight
                    : 0.05 * screenHeight,
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        top: 0.035 * screenWidth,
                      ),
                      child: CircleAvatar(
                        radius: 0.018 * screenWidth,
                        backgroundImage:
                            const AssetImage("assets/profile_pic.png"),
                      ),
                    ),
                    SizedBox(
                      height: 0.003 * screenWidth,
                    ),
                    Text(
                      'Daniel Christiania',
                      style: TextConstants.headingTextStyle4.copyWith(
                        fontSize: 0.0135 * screenWidth,
                      ),
                      // style: TextStyle(
                      //   color: AppColors.text,
                      //   fontSize: 0.0135 * screenWidth,
                      //   fontWeight: FontWeight.w700,
                      // ),
                    ),
                  ],
                ),
              ),
              Divider(
                color: AppColors.line.withOpacity(0.3),
                height: 0,
              ),
              for (var item in items)
                Column(
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            left: 0.035 * screenWidth,
                            top: 0.017 * screenWidth,
                            bottom: 0.01 * screenWidth,
                          ),
                          child: _getIconData(
                            item['icon'],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            left: 0.012 * screenWidth,
                            top: 0.017 * screenWidth,
                            bottom: 0.01 * screenWidth,
                          ),
                          child: GestureDetector(
                            onTap: () {
                              Get.toNamed(item['route']);
                            },
                            child: Text(
                              item['name'],
                              style: TextConstants.headingTextStyle2.copyWith(
                                fontSize: 0.015 * screenWidth,
                              ),
                              // style: TextStyle(
                              //   fontWeight: FontWeight.w500,
                              //   fontSize: 0.015 * screenWidth,
                              // ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      color: AppColors.line.withOpacity(0.3),
                      height: 0,
                      indent: 20,
                      endIndent: 20,
                    ),
                  ],
                ),
              SizedBox(
                height: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.03 * screenHeight
                    : 0.05 * screenHeight,
              ),
              Container(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.125 * screenWidth
                    : 0.05 * screenWidth,
                height: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.09 * screenHeight
                    : 0.05 * screenHeight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '1.5 GB',
                          style: TextConstants.headingTextStyle2.copyWith(
                            fontSize: 0.011 * screenWidth,
                          ),
                          // style: TextStyle(
                          //   fontSize: 0.011 * screenWidth,
                          //   fontWeight: FontWeight.w500,
                          // ),
                        ),
                        Text(
                          '7 GB',
                          style: TextConstants.headingTextStyle2.copyWith(
                            fontSize: 0.011 * screenWidth,
                          ),
                        ),
                      ],
                    ),
                    // SizedBox(
                    //   height: MediaQuery.of(context).size.shortestSide < 600
                    //       ? 0.01 * screenHeight
                    //       : 0.05 * screenHeight,
                    // ),
                    Container(
                      width: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.125 * screenWidth
                          : 0.05 * screenWidth,
                      height: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.014 * screenHeight
                          : 0.05 * screenHeight,
                      child: LinearProgressIndicator(
                        borderRadius: BorderRadius.circular(5),
                        value: 0.4,
                        backgroundColor: AppColors.lineargradient,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.primary,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.01 * screenHeight
                          : 0.05 * screenHeight,
                    ),
                    Text(
                      'Utilization',
                      style: TextConstants.subheadingTextStyle1.copyWith(
                        fontSize: 0.009 * screenWidth,
                      ),
                      // style: TextStyle(
                      //   fontWeight: FontWeight.w400,
                      //   //fontSize: 7
                      //   fontSize: 0.009 * screenWidth,
                      // ),
                    ),
                  ],
                ),
              ),
              // SizedBox(
              //   height: MediaQuery.of(context).size.shortestSide < 600
              //       ? 0.0 * screenHeight
              //       : 0.05 * screenHeight,
              // ),
              Padding(
                padding: EdgeInsets.only(
                  left: 0.035 * screenWidth,
                  top: 0.02 * screenWidth,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Image.asset(
                        'assets/logout.png',
                        height: 0.02 * screenWidth,
                        width: 0.03 * screenWidth,
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.005 * screenWidth
                          : 0.05 * screenWidth,
                    ),
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: Text(
                            "Log Out",
                            style: TextConstants.headingTextStyle4.copyWith(
                              fontSize: 0.013 * screenWidth,
                              color: AppColors.primary,
                            ),
                            // style: TextStyle(
                            //   fontSize: 0.013 * screenWidth,
                            //   fontWeight: FontWeight.w700,
                            //   color: AppColors.primary,
                            // ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

Widget _getIconData(String iconName) {
  switch (iconName) {
    case 'assignment':
      return Image.asset('assets/inspection_search.png', width: 16, height: 16);
    case 'calendar_today':
      return Image.asset('assets/calendar.png', width: 16, height: 16);
    case 'headset':
      return Image.asset('assets/support.png', width: 16, height: 16);
    case 'settings':
      return Image.asset('assets/settings.png', width: 16, height: 16);
    case 'lock_open':
      return Image.asset('assets/resetpassword.png', width: 16, height: 16);
    default:
      return Image.asset('assets/error_icon.png', width: 16, height: 16);
  }
}
