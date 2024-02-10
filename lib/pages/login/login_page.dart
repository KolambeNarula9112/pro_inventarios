import 'package:fabioo/theme/color.dart';
import 'package:fabioo/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../theme/theme.dart';
import '../forget/forgot_page.dart';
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
    double containerWidth = screenWidth * 0.30;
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
                        color: AppColors.primary,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.shortestSide < 600
                            ? 250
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
                const SizedBox(
                  height: 5,
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.21 * screenWidth
                        : 0.2 * screenWidth,
                  ),
                  child: Row(
                    children: [
                      Column(
                        children: [
                          Container(
                            height: containerHeight,
                            width: containerWidth,
                            child: Column(
                              children: [
                                Container(
                                  height: emailContainerHeight,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                              left: MediaQuery.of(context)
                                                          .size
                                                          .shortestSide <
                                                      600
                                                  ? 0.025 * screenWidth
                                                  : 20,
                                            ),
                                            child: Text(
                                              "Your Email",
                                              style: TextConstants
                                                  .headingTextStyle5
                                                  .copyWith(
                                                fontSize: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.02 * screenWidth
                                                    : 0.03 * screenWidth,
                                              ),
                                              // style: TextStyle(
                                              // fontSize: MediaQuery.of(context)
                                              //             .size
                                              //             .shortestSide <
                                              //         600
                                              //     ? 0.02 * screenWidth
                                              //     : 0.03 * screenWidth,
                                              //   color: AppColors.text,
                                              //   fontWeight: FontWeight.w700,
                                              // ),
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
                                            // textAlignVertical:
                                            //     TextAlignVertical.center,
                                            decoration: InputDecoration(
                                              hintText:
                                                  'Enter Your Email Address',
                                              hintStyle: TextConstants
                                                  .headingTextStyle1
                                                  .copyWith(
                                                      // fontSize: 12,
                                                      fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .shortestSide <
                                                              600
                                                          ? 0.015 * screenWidth
                                                          : 0.03 * screenWidth,
                                                      color: AppColors.text
                                                          .withOpacity(0.5)),
                                              prefixIcon: Image.asset(
                                                'assets/mail.png',

                                                // width: 20,
                                                // height: 20,
                                                width: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.01 * screenWidth
                                                    : 0.2 * screenWidth,
                                                height: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.14 * screenHeight
                                                    : 0.3 * screenHeight,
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
                                Row(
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
                                            //visualDensity: VisualDensity.compact,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                        .size
                                                        .shortestSide <
                                                    600
                                                ? 0.005 * screenWidth
                                                : 20,
                                          ),
                                          child: Transform.scale(
                                            scale: 0.7,
                                            child: Checkbox(
                                              visualDensity:
                                                  VisualDensity.compact,
                                              value: false,
                                              onChanged: (value) {},
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "Remember me",
                                      style: TextConstants.subheadingTextStyle1
                                          .copyWith(
                                        fontSize: MediaQuery.of(context)
                                                    .size
                                                    .shortestSide <
                                                600
                                            ? 0.015 * screenWidth
                                            : 0.015 * screenWidth,
                                      ),
                                      // style: TextStyle(
                                      // fontSize: MediaQuery.of(context)
                                      //             .size
                                      //             .shortestSide <
                                      //         600
                                      //     ? 0.02 * screenWidth
                                      //     : 0.015 * screenWidth,
                                      //   color: AppColors.text,
                                      //   fontWeight: FontWeight.w400,
                                      // ),
                                    )
                                  ],
                                ),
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
                          Container(
                            height: containerHeight,
                            width: containerWidth,
                            child: Column(
                              children: [
                                Container(
                                  height: emailContainerHeight,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.only(left: 20),
                                            child: Text(
                                              "Password",
                                              style: TextConstants
                                                  .headingTextStyle5
                                                  .copyWith(
                                                fontSize: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.02 * screenWidth
                                                    : 0.03 * screenWidth,
                                              ),
                                              // style: TextStyle(
                                              //   fontSize: MediaQuery.of(context)
                                              //               .size
                                              //               .shortestSide <
                                              //           600
                                              //       ? 0.02 * screenWidth
                                              //       : 0.03 * screenWidth,
                                              //   color: AppColors.text,
                                              //   fontWeight: FontWeight.w700,
                                              // ),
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
                                        child: Container(
                                          width: passwordfieldContainerWidth,
                                          child: TextFormField(
                                            controller:
                                                controller.passwordController,
                                            obscureText:
                                                !controller.isPasswordVisible,
                                            textAlignVertical:
                                                TextAlignVertical.bottom,
                                            decoration: InputDecoration(
                                              suffixIcon: GestureDetector(
                                                onTap: () {
                                                  controller.isPasswordVisible =
                                                      !controller
                                                          .isPasswordVisible;
                                                },
                                                child: Icon(
                                                  controller.isPasswordVisible
                                                      ? Icons
                                                          .visibility_outlined
                                                      : Icons
                                                          .visibility_off_outlined,
                                                ),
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
                                            padding: EdgeInsets.only(
                                              top: MediaQuery.of(context)
                                                          .size
                                                          .shortestSide <
                                                      600
                                                  ? 0.015 * screenWidth
                                                  : 90,
                                            ),
                                            child: Text(
                                              "Forgot Password?",
                                              style: TextConstants
                                                  .subheadingTextStyle1
                                                  .copyWith(
                                                fontSize: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.015 * screenWidth
                                                    : 0.015 * screenWidth,
                                              ),
                                              // style: TextStyle(
                                              //   fontSize: MediaQuery.of(context)
                                              //               .size
                                              //               .shortestSide <
                                              //           600
                                              //       ? 0.02 * screenWidth
                                              //       : 0.015 * screenWidth,
                                              //   color: AppColors.text,
                                              //   fontWeight: FontWeight.w400,
                                              // ),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.35 * screenWidth
                          : 0.35 * screenWidth,
                      height: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.06 * screenWidth
                          : 0.06 * screenWidth,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.primary,
                      ),
                      child: GestureDetector(
                        onTap: controller.signIn,
                        child: Center(
                          child: Text(
                            "Sign In",
                            style: TextConstants.headingTextStyle5.copyWith(
                              fontSize:
                                  MediaQuery.of(context).size.shortestSide < 600
                                      ? 0.025 * screenWidth
                                      : 0.035 * screenWidth,
                            ),
                            // style: TextStyle(
                            // fontSize:
                            //     MediaQuery.of(context).size.shortestSide < 600
                            //         ? 0.025 * screenWidth
                            //         : 0.035 * screenWidth,
                            //   fontWeight: FontWeight.w800,
                            //   color: AppColors.text,
                            // ),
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
                      Transform.translate(
                        offset: Offset(
                          0.0,
                          MediaQuery.of(context).size.shortestSide < 600
                              ? 28.0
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
            );
          },
        ),
      ),
    );
  }
}
