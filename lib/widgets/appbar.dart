import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Inspection inspection;

  const MyAppBar({super.key, required this.title, required this.inspection});

  @override
  Size get preferredSize =>
      const Size.fromHeight(35.0); // Set your preferred height

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return AppBar(
      leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.transparent),
          onPressed: () {}),
      toolbarHeight: 35,
      // backgroundColor: Colors.green,
      title: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                Get.back(); // Use Get.back() to navigate back
              },
              child: Container(
                padding: const EdgeInsets.all(5),
                child: Image.asset(
                  "assets/back_arrow.png",
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.04 * screenWidth
                      : 0.05 * screenWidth,
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.04 * screenHeight
                      : 0.05 * screenHeight,
                ),
              ),
            ),
            // const Spacer(),
            Container(
              width: MediaQuery.of(context).size.shortestSide < 600
                  ? 0.39 * screenWidth
                  : 0.05 * screenWidth,
              height: MediaQuery.of(context).size.shortestSide < 600
                  ? 0.05 * screenHeight
                  : 0.05 * screenHeight,
              // color: Colors.green,
              child: Row(
                children: [
                  if (inspection.type == 'check-in')
                    Image.asset(
                      'assets/check_in.png',
                      height: 25,
                      // color: Colors.red,
                    ),
                  if (inspection.type == 'check-out')
                    Image.asset(
                      'assets/check_out.png',
                      height: 25,
                      // color: Colors.red,
                    ),
                  if (inspection.type == 'conference')
                    Image.asset(
                      'assets/conference.png',
                      height: 25,
                      // color: Colors.red,
                    ),
                  if (inspection.type == 'additional')
                    Image.asset(
                      'assets/additional.png',
                      height: 25,
                      // color: Colors.red,
                    ),
                  SizedBox(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.015 * screenWidth
                        : 0.05 * screenWidth,
                  ),
                  inspection.propertyId != null &&
                          inspection.propertyId?.uniqueId != 'null'
                      ? Text(
                          '${inspection.uniqueId} '
                          '${inspection.propertyId?.uniqueId}',
                          style: TextStyle(
                            fontSize:
                                MediaQuery.of(context).size.shortestSide < 600
                                    ? 0.0155 * screenWidth
                                    : 0.05 * screenWidth,
                            fontWeight: FontWeight.w700,
                          ),
                        )
                      : Text(
                          '${inspection.uniqueId} ',
                          style: TextStyle(
                            fontSize:
                                MediaQuery.of(context).size.shortestSide < 600
                                    ? 0.0155 * screenWidth
                                    : 0.05 * screenWidth,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ],
              ),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.shortestSide < 600
                  ? 0.3 * screenWidth
                  : 0.05 * screenWidth,
            ),
            SizedBox(
              width: MediaQuery.of(context).size.shortestSide < 600
                  ? 0.09 * screenWidth
                  : 0.05 * screenWidth,
            ),
            //
            // Container(
            //   width: MediaQuery.of(context).size.shortestSide < 600
            //       ? 0.09 * screenWidth
            //       : 0.05 * screenWidth,
            //   height: MediaQuery.of(context).size.shortestSide < 600
            //       ? 0.06 * screenHeight
            //       : 0.05 * screenHeight,
            //   decoration: BoxDecoration(
            //     borderRadius: BorderRadius.circular(
            //       5,
            //     ),
            //     color: AppColors.primary.withOpacity(
            //       0.2,
            //     ),
            //   ),
            //   alignment: Alignment.center,
            //   child: Text(
            //     "Finalize",
            //     style: TextStyle(
            //       fontSize: MediaQuery.of(context).size.shortestSide < 600
            //           ? 0.012 * screenWidth
            //           : 0.05 * screenWidth,
            //       fontWeight: FontWeight.w700,
            //     ),
            //   ),
            // ),
            //
            SizedBox(
              width: MediaQuery.of(context).size.shortestSide < 600
                  ? 0.01 * screenWidth
                  : 0.04 * screenWidth,
            ),
            // Icon(
            //   Icons.more_vert,
            //   size: MediaQuery.of(context).size.shortestSide < 600
            //       ? 0.035 * screenWidth
            //       : 0.05 * screenWidth,
            //   // size: 30,
            // ),
          ],
        ),
      ),
    );
  }
}
