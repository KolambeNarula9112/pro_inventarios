import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

import '../../../theme/theme.dart';

class NonConformities extends StatefulWidget {
  const NonConformities({super.key});

  @override
  State<NonConformities> createState() => _NonConformitiesState();
}

class _NonConformitiesState extends State<NonConformities> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(
          top: 0.02 * screenHeight,
          left: 0.095 * screenWidth,
        ),
        // padding: const EdgeInsets.only(
        //   left: 77,
        //   top: 5,
        // ),
        child: Container(
          // width: 675,
          //height: 55,
          width: MediaQuery.of(context).size.shortestSide < 600
              ? 0.83 * screenWidth
              : 0.05 * screenWidth,
          height: MediaQuery.of(context).size.shortestSide < 600
              ? 0.14 * screenHeight
              : 0.05 * screenHeight,
          color: AppColors.divider.withOpacity(
            0.1,
          ),
          child: Padding(
            padding: EdgeInsets.only(
              left: 0.015 * screenWidth,
              top: 0.005 * screenHeight,
              bottom: 0.005 * screenHeight,
            ),
            child: Row(
              children: [
                Container(
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.06 * screenWidth
                      : 0.05 * screenWidth,
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.12 * screenHeight
                      : 0.05 * screenHeight,
                  // width: 46,
                  // height: 46,
                  color: Colors.red,
                ),
                SizedBox(
                  width: 0.01 * screenWidth,
                ),
                Container(
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.06 * screenWidth
                      : 0.05 * screenWidth,
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.12 * screenHeight
                      : 0.05 * screenHeight,
                  color: Colors.red,
                ),
                SizedBox(
                  width: 0.01 * screenWidth,
                ),
                Container(
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.6 * screenWidth
                      : 0.05 * screenWidth,
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.5 * screenHeight
                      : 0.05 * screenHeight,
                  // color: Colors.red,
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: 0.02 * screenHeight,
                      left: 0.005 * screenWidth,
                    ),
                    child: Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut consectetur adipiscing elit, sed do eiusmod tempor incididunt ut",
                      style: TextConstants.subheadingTextStyle1.copyWith(
                        color: AppColors.text,
                        fontSize: 0.013 * screenWidth,
                        //fontSize: 10
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
