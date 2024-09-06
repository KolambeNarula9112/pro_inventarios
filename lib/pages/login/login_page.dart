import 'dart:ffi';

import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/routes.dart';
import 'package:fabioo/widgets/tags.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../clean_architecture/core/theme/blue_white.dart';
import '../../component/quarter.dart';
import 'login_controller.dart';

class LoginPage extends StatelessWidget {
  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    double emailContainerHeight = screenHeight * 0.10;
    double emailfieldContainerHeight = screenHeight * 0.25;
    double emailfieldContainerWidth = screenWidth * 0.48;
    double containerWidth = screenWidth * 0.40;
    double containerHeight = screenHeight * 0.40;

    double passwordfieldContainerWidth = screenWidth * 0.2;
    double passwordfieldContainerHeight = screenHeight * 0.22;

    return Scaffold(
      body: SingleChildScrollView(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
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
                    Padding(
                      padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.shortestSide < 600
                            ? 210
                            : 0.25 * screenWidth,
                        top: screenHeight < 600 ? 0.05 : 0.01 * screenHeight,
                      ),
                      child: Image.asset(
                        "assets/logo.png",
                        width: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.2 * screenWidth
                            : 0.2 * screenWidth,
                        height: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.2 * screenHeight
                            : 0.3 * screenHeight,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
                vGap(5),
                Padding(
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.07 * screenWidth
                        : 0.2 * screenWidth,
                  ),
                  child: Row(
                    children: [
                      Column(
                        children: [
                          SizedBox(
                            height: containerHeight,
                            width: containerWidth,
                            child: Column(
                              children: [
                                Container(
                                  height: emailContainerHeight,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(left: 20),
                                          child: Text(
                                            "Your Email".trr,
                                            style: TextStyle(
                                              fontSize: MediaQuery.of(context)
                                                          .size
                                                          .shortestSide <
                                                      600
                                                  ? 0.02 * screenWidth
                                                  : 0.03 * screenWidth,
                                              color: AppColors.text,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600
                                              ? 0.02 * screenWidth
                                              : 20,
                                        ),
                                        child: Container(
                                          width: emailfieldContainerWidth,
                                          child: TextFormField(
                                            controller:
                                                controller.emailController,
                                            textAlignVertical:
                                                TextAlignVertical.bottom,
                                            decoration: InputDecoration(
                                              hintText:
                                                  'Enter Your Email Address'
                                                      .trr,
                                              prefixIcon: Image.asset(
                                                'assets/mail.png',
                                              ),
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                horizontal:
                                                    MediaQuery.of(context)
                                                                .size
                                                                .shortestSide <
                                                            600
                                                        ? 0.01 * screenWidth
                                                        : 0.03 * screenWidth,
                                                vertical: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.02 * screenWidth
                                                    : 0.03 * screenWidth,
                                              ),
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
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
                                Obx(
                                  () => Row(
                                    children: [
                                      Flexible(
                                        child: Theme(
                                          data: ThemeData(
                                            checkboxTheme:
                                                const CheckboxThemeData(
                                              shape: RoundedRectangleBorder(
                                                side: BorderSide(
                                                  color: AppColors.text,
                                                ),
                                              ),
                                            ),
                                          ),
                                          child: Checkbox(
                                            value: controller.rememberMe.value,
                                            onChanged: (value) {
                                              controller.rememberMe.value =
                                                  value ?? false;
                                            },
                                          ),
                                        ),
                                      ),
                                      Text(
                                        "Remember me",
                                        style: TextStyle(
                                          fontSize: MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600
                                              ? 0.02 * screenWidth
                                              : 0.015 * screenWidth,
                                          color: AppColors.text,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        width: 30,
                      ),
                      Column(
                        children: [
                          SizedBox(
                            height: containerHeight,
                            width: containerWidth,
                            child: Column(
                              children: [
                                SizedBox(
                                  height: emailContainerHeight,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(left: 20),
                                          child: Text(
                                            "Password".trr,
                                            style: TextStyle(
                                              fontSize: MediaQuery.of(context)
                                                          .size
                                                          .shortestSide <
                                                      600
                                                  ? 0.02 * screenWidth
                                                  : 0.03 * screenWidth,
                                              color: AppColors.text,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                        .size
                                                        .shortestSide <
                                                    600
                                                ? 0.02 * screenWidth
                                                : 20),
                                        child: SizedBox(
                                          width: passwordfieldContainerWidth,
                                          child: Obx(
                                            () => TextFormField(
                                              controller:
                                                  controller.passwordController,
                                              obscureText: !controller
                                                  .isPasswordVisible.value,
                                              textAlignVertical:
                                                  TextAlignVertical.bottom,
                                              decoration: InputDecoration(
                                                suffixIcon: GestureDetector(
                                                  onTap: () {
                                                    controller.isPasswordVisible
                                                            .value =
                                                        !controller
                                                            .isPasswordVisible
                                                            .value;
                                                  },
                                                  child: Icon(
                                                    controller.isPasswordVisible
                                                            .value
                                                        ? Icons
                                                            .visibility_outlined
                                                        : Icons
                                                            .visibility_off_outlined,
                                                  ),
                                                ),
                                                contentPadding:
                                                    EdgeInsets.symmetric(
                                                  horizontal: MediaQuery.of(
                                                                  context)
                                                              .size
                                                              .shortestSide <
                                                          600
                                                      ? 0.01 * screenWidth
                                                      : 0.03 * screenWidth,
                                                  vertical: MediaQuery.of(
                                                                  context)
                                                              .size
                                                              .shortestSide <
                                                          600
                                                      ? 0.02 * screenWidth
                                                      : 0.03 * screenWidth,
                                                ),
                                                hintText: '  * * * * * * * *',
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  borderSide: const BorderSide(
                                                    color: AppColors.text,
                                                  ),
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
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Column(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            Get.toNamed(RoutesClass.forgetPage);
                                          },
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.only(top: 10),
                                            child: Text(
                                              "Forgot Password?".trr,
                                              style: TextStyle(
                                                fontSize: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.02 * screenWidth
                                                    : 0.015 * screenWidth,
                                                color: AppColors.text,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Obx(() => controller.errorMessage.value.isEmpty
                    ? const SizedBox()
                    : Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Center(
                            child: Text(
                          controller.errorMessage.value,
                          style: const TextStyle(color: Colors.red),
                        )),
                      )),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    controller.isSignInLoad.value
                        ? const CircularProgressIndicator(color: Bw.lightBlue)
                        : GestureDetector(
                            onTap: controller.signIn,
                            child: Container(
                              width:
                                  MediaQuery.of(context).size.shortestSide < 600
                                      ? 0.37 * screenWidth
                                      : 0.37 * screenWidth,
                              height:
                                  MediaQuery.of(context).size.shortestSide < 600
                                      ? 0.07 * screenWidth
                                      : 0.07 * screenWidth,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Bw.lightBlue,
                              ),
                              child: Center(
                                child: Text(
                                  "Sign In".trr,
                                  style: TextStyle(
                                    fontSize: MediaQuery.of(context)
                                                .size
                                                .shortestSide <
                                            600
                                        ? 0.025 * screenWidth
                                        : 0.035 * screenWidth,
                                    fontWeight: FontWeight.w800,
                                    color: Bw.pureWhite,
                                  ),
                                ),
                              ),
                            ),
                          ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(
                    right: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.02 * screenWidth
                        : 20,
                    top: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.005 * screenWidth
                        : 90,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Image.asset(
                        "assets/dot-rectangle.png",
                        width: 0.1 * screenWidth,
                        height: 0.052 * screenWidth,
                      )
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
