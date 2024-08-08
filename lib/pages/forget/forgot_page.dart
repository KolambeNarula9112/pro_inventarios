import 'dart:math';

import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/pages/login/login_page.dart';

import 'package:fabioo/pages/otppage/otp_page.dart';
import 'package:fabioo/routes.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../theme/color.dart';
import '../../component/quarter.dart';
import 'forget_controller.dart';

class ForgetPage extends StatelessWidget {
  final ForgetPageController controller = Get.put(ForgetPageController());

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipOval(
                  clipper: QuarterCircleClipper(),
                  child: Container(
                    width: 0.12 * screenWidth,
                    height: 0.15 * screenWidth,
                    color: AppColors.primary,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 0.195 * screenWidth, top: 0),
                  child: Center(
                    child: Text(
                      "Please Enter the Email Address\nWe will Send Your Reset Information"
                          .trr,
                      textAlign: TextAlign.center,
                      style: TextConstants.bodyTextStyle3.copyWith(
                        fontSize: 0.025 * screenWidth,
                      ),
                      // style: TextStyle(
                      // fontSize: 0.025 * screenWidth,
                      //   color: AppColors.text,
                      //   fontWeight: FontWeight.w600,
                      // ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(
                  top: 0.02 * screenWidth, left: 0.32 * screenWidth),
              child: Text(
                "Your Email".trr,
                style: TextConstants.headingTextStyle3.copyWith(
                  fontSize: 0.02 * screenWidth,
                ),
                // style: TextStyle(
                // fontSize: 0.02 * screenWidth,
                //   color: AppColors.text,
                //   fontWeight: FontWeight.w600,
                // ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsets.only(top: 0, left: 0.32 * screenWidth),
              child: Row(
                children: [
                  SizedBox(
                    height: 0.05 * screenWidth,
                    width: 0.42 * screenWidth,
                    child: TextFormField(
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter your email';
                        } else if (!GetUtils.isEmail(value)) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                      controller: controller.emailController,
                      textAlignVertical: TextAlignVertical.bottom,
                      decoration: InputDecoration(
                        hintText: 'Enter Your Email Address'.trr,
                        hintStyle: TextConstants.subheadingTextStyle1.copyWith(
                            //
                            fontSize: 0.02 * screenWidth,
                            color: AppColors.text.withOpacity(0.5)),
                        prefixIcon: Image.asset(
                          'assets/mail.png',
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
                ],
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Padding(
              padding: EdgeInsets.only(top: 0, left: 0.32 * screenWidth),
              child: Container(
                height: 0.05 * screenWidth,
                width: 0.42 * screenWidth,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Bw.lightBlue,
                ),
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      controller.resetPassword();
                      // if (controller.emailController.text.isNotEmpty) {
                      //   controller.resetPassword();
                      // } else {
                      //   print('Email is empty. Please enter your email.');
                      // }
                    },
                    child: Text(
                      "Reset Password".trr,
                      style: TextConstants.headingTextStyle5.copyWith(
                          fontSize: 0.02 * screenWidth, color: Bw.pureWhite),
                      // style: TextStyle(
                      //   fontSize: 0.02 * screenWidth,
                      //   fontWeight: FontWeight.w800,
                      //   color: AppColors.text,
                      // ),
                    ),
                  ),
                ),
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        top: 0.02 * screenWidth,
                        left: 0.32 * screenWidth,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          Get.back(); // Use Get.back() to navigate back
                        },
                        child: const Icon(
                          Icons.arrow_back,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          top: 0.02 * screenWidth, left: 0.01 * screenWidth),
                      child: Text(
                        "Back to Login".trr,
                        style: TextConstants.subheadingTextStyle3.copyWith(
                          fontSize: 0.02 * screenWidth,
                        ),
                        // style: TextStyle(
                        // fontSize: 0.02 * screenWidth,
                        //   fontWeight: FontWeight.w600,
                        // ),
                      ),
                    )
                  ],
                )
              ],
            ),
            Padding(
              padding: EdgeInsets.only(
                  top: 0.01 * screenWidth, right: 0.05 * screenWidth),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Transform.translate(
                    offset: Offset(
                      0.0,
                      MediaQuery.of(context).size.shortestSide < 600
                          ? 40.0
                          : 0.0,
                    ),
                    child: Image.asset(
                      "assets/dot-rectangle.png",
                      width: 0.1 * screenWidth,
                      height: 0.052 * screenWidth,
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
