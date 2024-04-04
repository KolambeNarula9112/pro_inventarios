import 'package:fabioo/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../theme/color.dart';
import '../../component/quarter.dart';
import '../../routes.dart';
import 'otp_controller.dart';

class OtpPagState extends StatelessWidget {
  final OtpPageController controller = Get.put(OtpPageController());

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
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
              GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Image.asset(
                  "assets/back_arrow.png",
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.1 * screenWidth
                      : 0.2 * screenWidth,
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.05 * screenHeight
                      : 0.3 * screenHeight,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 0.1 * screenWidth, top: 0),
                child: Center(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text:
                              "       Enter the Verification code we\n just to sent you on your ",
                          style: TextConstants.bodyTextStyle1.copyWith(
                            fontSize: 0.025 * screenWidth,
                          ),
                          // style: TextStyle(
                          //   fontSize: 0.025 * screenWidth,
                          //   color: AppColors.text,
                          //   fontWeight: FontWeight.w400,
                          // ),
                        ),
                        TextSpan(
                          text: "email address",
                          style: TextConstants.bodyTextStyle4.copyWith(
                            fontSize: 0.025 * screenWidth,
                          ),
                          // style: TextStyle(
                          //   fontSize: 0.025 * screenWidth,
                          //   color: AppColors.text,
                          //   fontWeight: FontWeight.w700,
                          // ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
              top: 0.02 * screenWidth,
              left: 0.32 * screenWidth,
            ),
            child: Text(
              "OTP",
              style: TextConstants.headingTextStyle3.copyWith(
                fontSize: 0.02 * screenWidth,
              ),
              // style: TextStyle(
              //   fontSize: 0.02 * screenWidth,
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
                Container(
                  height: 0.05 * screenWidth,
                  width: 0.45 * screenWidth,
                  child: TextFormField(
                    controller: controller.otpController,
                    decoration: InputDecoration(
                      hintText: 'Enter Your Otp',
                      hintStyle: TextConstants.subheadingTextStyle1.copyWith(
                          //fontSize: 14,
                          fontSize: 0.018 * screenWidth,
                          color: AppColors.text.withOpacity(0.5)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: AppColors.text,
                        ),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 0.159 * screenWidth,
                          vertical: 0.005 * screenWidth),
                      alignLabelWithHint: true,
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
              width: 0.45 * screenWidth,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.primary,
              ),
              child: GestureDetector(
                onTap: () {
                  Get.toNamed(RoutesClass.resetPage);
                },
                child: Center(
                  child: Text(
                    "Verify",
                    style: TextConstants.bodyTextStyle5.copyWith(
                      fontSize: 0.02 * screenWidth,
                    ),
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
                        Get.back();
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
                      "Back to Login",
                      style: TextConstants.subheadingTextStyle3.copyWith(
                        fontSize: 0.02 * screenWidth,
                      ),
                      // style: TextStyle(
                      //   fontSize: 0.02 * screenWidth,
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
                    MediaQuery.of(context).size.shortestSide < 600 ? 40.0 : 0.0,
                  ),
                  child: Image.asset(
                    "assets/dot-rectangle.png",
                    width: 0.1 * screenWidth,
                    height: 0.052 * screenWidth,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
