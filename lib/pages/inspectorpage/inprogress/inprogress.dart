import 'package:fabioo/component/popupmenu/popupmenu.dart';
import 'package:fabioo/routes.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/color.dart';

class Inprogress extends StatefulWidget {
  const Inprogress({super.key});

  @override
  State<Inprogress> createState() => _InprogressState();
}

class _InprogressState extends State<Inprogress> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: ListView.builder(
        shrinkWrap: true,
        itemCount: 5,
        itemBuilder: (context, index) {
          bool isEvenIndex = index % 2 == 0;
          return Padding(
            padding: EdgeInsets.only(
              left: 0.095 * screenWidth,
              top: 0.01 * screenWidth,
              right: 0.075 * screenWidth,
              bottom: 0.01 * screenWidth,
            ),
            child: Container(
              width: MediaQuery.of(context).size.shortestSide < 600
                  ? 0.83 * screenWidth
                  : 0.05 * screenWidth,
              height: (MediaQuery.of(context).size.shortestSide < 600)
                  ? 0.12 * screenWidth
                  : 0.2 * screenWidth,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: AppColors.searchfield,
                ),
                color: AppColors.container,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              left: 0.025 * screenWidth,
                              top: 0.01 * screenWidth,
                            ),
                            child: Image.asset(
                              'assets/blueindex.png',
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Row(
                            children: [
                              Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(
                                      left: 0.01 * screenWidth,
                                      top: 0.01 * screenWidth,
                                    ),
                                    child: Text(
                                      "INV 001 - POP001 - Mahipal Khandari Haridwar",
                                      style: TextConstants.headingTextStyle4
                                          .copyWith(
                                        fontSize: MediaQuery.of(context)
                                                    .size
                                                    .shortestSide <
                                                600
                                            ? 0.014 * screenWidth
                                            : 0.05 * screenWidth,
                                      ),
                                      // style: TextStyle(
                                      // fontSize: MediaQuery.of(context)
                                      //             .size
                                      //             .shortestSide <
                                      //         600
                                      //     ? 0.015 * screenWidth
                                      //     : 0.05 * screenWidth,
                                      //   fontWeight: FontWeight.w700,
                                      // ),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: EdgeInsets.only(
                                  left: 0.419 * screenWidth,
                                  top: 0.005 * screenWidth,
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    showPopupMenu(context);
                                  },
                                  child: const Icon(
                                    Icons.more_vert,
                                    size: 20,
                                  ),
                                ),

                                //   ),
                                // ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              left: 0.025 * screenWidth,
                              top: 0.01 * screenWidth,
                            ),
                            child: Image.asset(
                              'assets/calendartick.png',
                              width: 17,
                              height: 17,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              left: 0.01 * screenWidth,
                              top: 0.01 * screenWidth,
                            ),
                            child: Text(
                              "10, Oct, 2023",
                              // style: TextStyle(
                              // fontSize:
                              //     MediaQuery.of(context).size.shortestSide <
                              //             600
                              //         ? 0.015 * screenWidth
                              //         : 0.05 * screenWidth,
                              //   fontWeight: FontWeight.w400,
                              // ),
                              style:
                                  TextConstants.subheadingTextStyle1.copyWith(
                                fontSize:
                                    MediaQuery.of(context).size.shortestSide <
                                            600
                                        ? 0.014 * screenWidth
                                        : 0.05 * screenWidth,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              left: 0.025 * screenWidth,
                              top: 0.001 * screenWidth,
                            ),
                            child: Image.asset(
                              'assets/location.png',
                              width: 17,
                              height: 17,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              left: 0.01 * screenWidth,
                              top: 0.01 * screenWidth,
                            ),
                            child: Row(
                              children: [
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                          text:
                                              "Mahipal Khandari, near Haridwar, India\n",
                                          style: TextConstants.headingTextStyle1
                                              .copyWith(
                                            fontSize: MediaQuery.of(context)
                                                        .size
                                                        .shortestSide <
                                                    600
                                                ? 0.014 * screenWidth
                                                : 0.05 * screenWidth,
                                          )
                                          // style: TextStyle(
                                          // fontSize: MediaQuery.of(context)
                                          //             .size
                                          //             .shortestSide <
                                          //         600
                                          //     ? 0.015 * screenWidth
                                          //     : 0.05 * screenWidth,
                                          //   fontWeight: FontWeight.w400,
                                          //   color: AppColors.text,
                                          // ),
                                          ),
                                      TextSpan(
                                          text: "Uttar Pradesh, India",
                                          style: TextConstants.headingTextStyle1
                                              .copyWith(
                                            fontSize: MediaQuery.of(context)
                                                        .size
                                                        .shortestSide <
                                                    600
                                                ? 0.014 * screenWidth
                                                : 0.05 * screenWidth,
                                          )
                                          // style: TextStyle(
                                          //   fontSize: MediaQuery.of(context)
                                          //               .size
                                          //               .shortestSide <
                                          //           600
                                          //       ? 0.015 * screenWidth
                                          //       : 0.05 * screenWidth,
                                          //   fontWeight: FontWeight.w400,
                                          //   color: AppColors.text,
                                          // ),
                                          ),
                                      WidgetSpan(
                                        child: Container(width: 10),
                                      ),
                                      TextSpan(
                                          text: "View to Map",
                                          // style: TextStyle(
                                          // fontSize: MediaQuery.of(context)
                                          //             .size
                                          //             .shortestSide <
                                          //         600
                                          //     ? 0.01 * screenWidth
                                          //     : 0.05 * screenWidth,
                                          // fontWeight: FontWeight.w600,
                                          // color: AppColors.primary,
                                          // ),
                                          style: TextConstants
                                              .subheadingTextStyle3
                                              .copyWith(
                                            fontSize: MediaQuery.of(context)
                                                        .size
                                                        .shortestSide <
                                                    600
                                                ? 0.01 * screenWidth
                                                : 0.05 * screenWidth,
                                            color: AppColors.primary,
                                          )),
                                    ],
                                  ),
                                ),
                                // Adjustments for item counts 2 and 4
                                if (isEvenIndex)
                                  Padding(
                                    padding: EdgeInsets.only(
                                      left: 0.19 * screenWidth,
                                      right: 0.02 * screenWidth,
                                    ),
                                    child: Row(
                                      children: [
                                        const SizedBox(width: 10),
                                        Container(
                                          width: MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600
                                              ? 0.1 * screenWidth
                                              : 0.05 * screenWidth,
                                          height: (MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600)
                                              ? 0.03 * screenWidth
                                              : 0.2 * screenWidth,
                                          // width: 91,
                                          // height: 24,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            color: AppColors.primary
                                                .withOpacity(0.1),
                                          ),
                                          child: Center(
                                            child: Text(
                                              "View Summary",
                                              style: TextConstants
                                                  .subheadingTextStyle4
                                                  .copyWith(
                                                fontSize: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.012 * screenWidth
                                                    : 0.05 * screenWidth,
                                              ),
                                              // style: TextStyle(
                                              //   // fontSize: 10,
                                              // fontSize: MediaQuery.of(context)
                                              //             .size
                                              //             .shortestSide <
                                              //         600
                                              //     ? 0.012 * screenWidth
                                              //     : 0.05 * screenWidth,
                                              //   fontWeight: FontWeight.w400,
                                              // ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Container(
                                          width: MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600
                                              ? 0.08 * screenWidth
                                              : 0.05 * screenWidth,
                                          height: (MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600)
                                              ? 0.03 * screenWidth
                                              : 0.2 * screenWidth,
                                          // width: 70,
                                          // height: 24,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            color: AppColors.reject
                                                .withOpacity(0.1),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Center(
                                                child: Image.asset(
                                                  'assets/reject.png',
                                                ),
                                              ),
                                              const SizedBox(width: 5),
                                              Text(
                                                "Reject",
                                                style: TextConstants
                                                    .subheadingTextStyle4
                                                    .copyWith(
                                                        fontSize: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .shortestSide <
                                                                600
                                                            ? 0.012 *
                                                                screenWidth
                                                            : 0.05 *
                                                                screenWidth,
                                                        color:
                                                            AppColors.reject),
                                                // style: TextStyle(
                                                //   fontSize: MediaQuery.of(
                                                //                   context)
                                                //               .size
                                                //               .shortestSide <
                                                //           600
                                                //       ? 0.012 * screenWidth
                                                //       : 0.05 * screenWidth,
                                                //   fontWeight: FontWeight.w400,
                                                //   color: AppColors.reject,
                                                // ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Container(
                                          width: MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600
                                              ? 0.08 * screenWidth
                                              : 0.05 * screenWidth,
                                          height: (MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600)
                                              ? 0.03 * screenWidth
                                              : 0.2 * screenWidth,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            color: AppColors.accept
                                                .withOpacity(0.1),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Center(
                                                child: Image.asset(
                                                  'assets/accept.png',
                                                ),
                                              ),
                                              const SizedBox(width: 5),
                                              Text(
                                                "Accept",
                                                  style: TextConstants
                                                  .subheadingTextStyle4
                                                  .copyWith(
                                                fontSize: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.012 * screenWidth
                                                    : 0.05 * screenWidth,
                                                    color: AppColors.accept,
                                              ),
                                                // style: TextStyle(
                                                //   fontSize: MediaQuery.of(
                                                //                   context)
                                                //               .size
                                                //               .shortestSide <
                                                //           600
                                                //       ? 0.012 * screenWidth
                                                //       : 0.05 * screenWidth,
                                                //   fontWeight: FontWeight.w400,
                                                //   color: AppColors.accept,
                                                // ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                if (!isEvenIndex) // Widgets for odd indices
                                  Padding(
                                    padding: EdgeInsets.only(
                                      left: 0.29 * screenWidth,
                                      right: 0.02 * screenWidth,
                                    ),
                                    child: Row(
                                      children: [
                                        const SizedBox(width: 10),
                                        Container(
                                          width: MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600
                                              ? 0.1 * screenWidth
                                              : 0.05 * screenWidth,
                                          height: (MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600)
                                              ? 0.03 * screenWidth
                                              : 0.2 * screenWidth,
                                          // width: 91,
                                          // height: 24,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            color: AppColors.primary
                                                .withOpacity(0.1),
                                          ),
                                          child: Center(
                                            child: Text(
                                              "Finalize",
                                                style: TextConstants
                                                  .headingTextStyle5
                                                  .copyWith(
                                                fontSize: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.011 * screenWidth
                                                    : 0.05 * screenWidth,
                                               
                                              ),
                                              // style: TextStyle(
                                              //   // fontSize: 10,
                                              //   fontSize: MediaQuery.of(context)
                                              //               .size
                                              //               .shortestSide <
                                              //           600
                                              //       ? 0.012 * screenWidth
                                              //       : 0.05 * screenWidth,
                                              //   fontWeight: FontWeight.w700,
                                              // ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Container(
                                          // Widgets for odd indices
                                          width: MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600
                                              ? 0.07 * screenWidth
                                              : 0.05 * screenWidth,
                                          height: (MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600)
                                              ? 0.03 * screenWidth
                                              : 0.2 * screenWidth,
                                          // width: 50,
                                          // height: 24,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            color:
                                                AppColors.edit.withOpacity(0.2),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  Get.toNamed(
                                                      RoutesClass.editscreen);
                                                },
                                                child: Text(
                                                  "Edit",
                                                   style: TextConstants
                                                  .headingTextStyle5
                                                  .copyWith(
                                                fontSize: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.01 * screenWidth
                                                    : 0.05 * screenWidth,
                                               
                                              ),
                                                  // style: TextStyle(
                                                  //   fontSize: MediaQuery.of(
                                                  //                   context)
                                                  //               .size
                                                  //               .shortestSide <
                                                  //           600
                                                  //       ? 0.01 * screenWidth
                                                  //       : 0.05 * screenWidth,
                                                  //   fontWeight: FontWeight.w700,
                                                  //   color: AppColors.text,
                                                  // ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
