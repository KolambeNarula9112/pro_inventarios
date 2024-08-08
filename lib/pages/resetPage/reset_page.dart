import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/routes.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../clean_architecture/core/theme/blue_white.dart';
import '../../theme/color.dart';
import '../../component/quarter.dart';
import 'reset_controller.dart';

class ResetPage extends StatelessWidget {
  final ResetPageController controller = Get.put(ResetPageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            double screenWidth = MediaQuery.of(context).size.width;
            double screenHeight = MediaQuery.of(context).size.height;
            double passwordfieldContainerwidth = screenWidth * 0.5;
            double passwordfieldContainerheight = screenHeight * 0.1;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ClipOval(
                      clipper: QuarterCircleClipper(),
                      child: Container(
                        width: (MediaQuery.of(context).size.shortestSide < 600)
                            ? 0.15 * screenWidth
                            : 0.2 * screenWidth,
                        height: (MediaQuery.of(context).size.shortestSide < 600)
                            ? 0.15 * screenWidth
                            : 0.2 * screenWidth,
                        color: Bw.deepBlue,
                      ),
                    ),
                    SizedBox(
                      width: (MediaQuery.of(context).size.shortestSide < 600)
                          ? 0.01 * screenWidth
                          : 0.2 * screenWidth,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Image.asset(
                        "assets/back_arrow.png",
                        width: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.1 * screenWidth
                            : 0.2 * screenWidth,
                        height: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.04 * screenHeight
                            : 0.2 * screenHeight,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.shortestSide < 600
                            ? 100
                            : 0.25 * screenWidth,
                        //top: screenHeight < 600 ? 0.04 : 0.005 * screenHeight,
                      ),
                      child: Text(
                        "Change Password".trr,
                        style: TextConstants.bodyTextStyle3.copyWith(
                          fontSize:
                              MediaQuery.of(context).size.shortestSide < 600
                                  ? 0.025 * screenWidth
                                  : 0.02 * screenWidth,
                        ),
                        // style: TextStyle(
                        // fontSize: MediaQuery.of(context).size.shortestSide < 600
                        //     ? 0.026 * screenWidth
                        //     : 0.03 * screenWidth,
                        //   fontWeight: FontWeight.w600,
                        // ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        right: MediaQuery.of(context).size.shortestSide < 600
                            ? 205
                            : 0.25 * screenWidth,
                      ),
                      child: Transform.translate(
                        offset: Offset(
                          0.0,
                          MediaQuery.of(context).size.shortestSide < 600
                              ? -30.0
                              : 0.0,
                        ),
                        child: Text(
                          "New Password".trr,
                          style: TextConstants.headingTextStyle3.copyWith(
                            fontSize:
                                MediaQuery.of(context).size.shortestSide < 600
                                    ? 0.018 * screenWidth
                                    : 0.03 * screenWidth,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 3,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.shortestSide < 600
                            ? 55
                            : 0.25 * screenWidth,
                        top: MediaQuery.of(context).size.shortestSide < 600
                            ? 5
                            : 0.25 * screenWidth,
                      ),
                      child: Transform.translate(
                        offset: Offset(
                          0.0,
                          MediaQuery.of(context).size.shortestSide < 600
                              ? -30.0
                              : 0.0,
                        ),
                        child: SizedBox(
                          width: passwordfieldContainerwidth - 30,
                          height: passwordfieldContainerheight,
                          child: TextFormField(
                            controller: controller.newPasswordController,
                            obscureText: !controller.isPasswordVisible,
                            textAlignVertical: TextAlignVertical.bottom,
                            decoration: InputDecoration(
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  controller.isPasswordVisible =
                                      !controller.isPasswordVisible;
                                },
                                child: Icon(
                                  controller.isPasswordVisible
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                ),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal:
                                    MediaQuery.of(context).size.shortestSide <
                                            600
                                        ? 0.02 * screenWidth
                                        : 0.03 * screenWidth,
                                vertical:
                                    MediaQuery.of(context).size.shortestSide <
                                            600
                                        ? 0.02 * screenWidth
                                        : 0.03 * screenWidth,
                              ),
                              hintText: "New Password".trr,
                              hintStyle:
                                  TextConstants.headingTextStyle1.copyWith(
                                color: AppColors.text.withOpacity(
                                  0.5,
                                ),
                                fontSize:
                                    MediaQuery.of(context).size.shortestSide <
                                            600
                                        ? 0.02 * screenWidth
                                        : 0.03 * screenWidth,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                  color: AppColors.text,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        right: MediaQuery.of(context).size.shortestSide < 600
                            ? 140
                            : 0.25 * screenWidth,
                        top: MediaQuery.of(context).size.shortestSide < 600
                            ? 5
                            : 0.25 * screenWidth,
                      ),
                      child: Transform.translate(
                        offset: Offset(
                          0.0,
                          MediaQuery.of(context).size.shortestSide < 600
                              ? -30.0
                              : 0.0,
                        ),
                        child: Text(
                          "Confirm New Password".trr,
                          style: TextConstants.headingTextStyle3.copyWith(
                            fontSize:
                                MediaQuery.of(context).size.shortestSide < 600
                                    ? 0.018 * screenWidth
                                    : 0.03 * screenWidth,
                          ),
                          // style: TextStyle(
                          //   fontSize: MediaQuery.of(context).size.shortestSide < 600
                          //       ? 0.015 * screenWidth
                          //       : 0.03 * screenWidth,
                          //   fontWeight: FontWeight.w600,
                          // ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 3,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.shortestSide < 600
                            ? 55
                            : 0.25 * screenWidth,
                        top: MediaQuery.of(context).size.shortestSide < 600
                            ? 5
                            : 0.25 * screenWidth,
                      ),
                      child: Transform.translate(
                        offset: Offset(
                          0.0,
                          MediaQuery.of(context).size.shortestSide < 600
                              ? -30.0
                              : 0.0,
                        ),
                        child: Container(
                          width: passwordfieldContainerwidth - 30,
                          height: passwordfieldContainerheight + 10,
                          child: TextFormField(
                            controller: controller.confirmPasswordController,
                            obscureText: !controller.isPasswordVisible,
                            textAlignVertical: TextAlignVertical.bottom,
                            decoration: InputDecoration(
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  controller.isPasswordVisible =
                                      !controller.isPasswordVisible;
                                },
                                child: Icon(
                                  controller.isPasswordVisible
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                ),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal:
                                    MediaQuery.of(context).size.shortestSide <
                                            600
                                        ? 0.01 * screenWidth
                                        : 0.03 * screenWidth,
                                vertical:
                                    MediaQuery.of(context).size.shortestSide <
                                            600
                                        ? 0.02 * screenWidth
                                        : 0.03 * screenWidth,
                              ),
                              hintText: 'Confirm Password'.trr,
                              hintStyle:
                                  TextConstants.headingTextStyle1.copyWith(
                                color: AppColors.text.withOpacity(
                                  0.5,
                                ),
                                fontSize:
                                    MediaQuery.of(context).size.shortestSide <
                                            600
                                        ? 0.02 * screenWidth
                                        : 0.03 * screenWidth,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                  color: AppColors.text,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.shortestSide < 600
                            ? 60
                            : 0.25 * screenWidth,
                        top: MediaQuery.of(context).size.shortestSide < 600
                            ? 20
                            : 0.25 * screenWidth,
                      ),
                      child: Transform.translate(
                        offset: Offset(
                          0.0,
                          MediaQuery.of(context).size.shortestSide < 600
                              ? -30.0
                              : 0.0,
                        ),
                        child: Container(
                          width: passwordfieldContainerwidth - 30,
                          height: passwordfieldContainerheight + 10,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Bw.lightBlue,
                          ),
                          child: GestureDetector(
                            onTap: controller.resetPassword,
                            child: Center(
                              child: Text(
                                "Change Password".trr,
                                style: TextConstants.headingTextStyle5.copyWith(
                                    fontSize: MediaQuery.of(context)
                                                .size
                                                .shortestSide <
                                            600
                                        ? 0.023 * screenWidth
                                        : 0.035 * screenWidth,
                                    color: Bw.pureWhite),
                                // style: TextStyle(
                                // fontSize:
                                //     MediaQuery.of(context).size.shortestSide < 600
                                //         ? 0.023 * screenWidth
                                //         : 0.035 * screenWidth,
                                //   fontWeight: FontWeight.w700,
                                //   color: AppColors.text,
                                // ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                // Row(
                //   children: [
                //     Container(
                //       width: 140,
                //       height: 24,
                //       color: Colors.blue,
                //       child: Stack(
                //         children: [
                //           Positioned(
                //             top: 0,
                //             child: GestureDetector(
                //               onTap: () {
                //                 Navigator.of(context).pop();
                //               },
                //               child: const Icon(
                //                 Icons.arrow_back,
                //               ),
                //             ),
                //           ),
                //           Positioned(
                //             left: 24, // Adjust the left position as needed
                //             child: Text(
                //               "Back to Login",
                //               style: TextConstants.subheadingTextStyle3.copyWith(
                //                 fontSize: 0.02 * screenWidth,
                //               ),
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ],
                // ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        //top: 0.02 * screenWidth,
                        left: 0.3 * screenWidth,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: const Icon(
                          Icons.arrow_back,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        //top: 0.02 * screenWidth,
                        left: 0.01 * screenWidth,
                      ),
                      child: Text(
                        "Back to Login".trr,
                        style: TextConstants.subheadingTextStyle3.copyWith(
                          fontSize: 0.02 * screenWidth,
                        ),
                        // style: TextStyle(
                        //   fontSize: 0.02 * screenWidth,
                        //   fontWeight: FontWeight.w600,
                        // ),
                      ),
                    ),
                    const SizedBox(
                      width: 330,
                    ),
                    Transform.translate(
                      offset: Offset(
                        0.0,
                        MediaQuery.of(context).size.shortestSide < 600
                            ? 3.0
                            : 0.0,
                      ),
                      child: Image.asset(
                        "assets/dot-rectangle.png",
                        width: 0.1 * screenWidth,
                        height: 0.05 * screenWidth,
                      ),
                    )
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
