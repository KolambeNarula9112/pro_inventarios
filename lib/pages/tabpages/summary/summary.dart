import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;

class Summary extends StatefulWidget {
  const Summary({super.key});

  @override
  State<Summary> createState() => _SummaryState();
}

class _SummaryState extends State<Summary> {
  @override
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            left: 0.099 * screenWidth,
          ),
          child: Row(
            children: [
              Column(
                children: [
                  // Container(
                  //   // width: 320,
                  //   width: MediaQuery.of(context).size.shortestSide < 600
                  //       ? 0.4 * screenWidth
                  //       : 0.05 * screenWidth,
                  //   height: MediaQuery.of(context).size.shortestSide < 600
                  //       ? 0.14 * screenHeight
                  //       : 0.05 * screenHeight,
                  //   // height: 60,
                  //   //color: Colors.green,
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Padding(
                  //         padding: EdgeInsets.only(
                  //           top: 0.02 * screenHeight,
                  //           left: 0.02 * screenWidth,
                  //         ),
                  //         child: Row(
                  //           children: [
                  //             Text(
                  //               "Bedroom ",
                  //               style: TextConstants.bodyTextStyle3.copyWith(
                  //                 fontSize: 0.02 * screenWidth,
                  //               ),
                  //               // style: TextStyle(
                  //               //     fontWeight: FontWeight.w500,
                  //               //     fontSize: 16,
                  //               //     color: AppColors.text),
                  //             ),
                  //             const Spacer(),
                  //             Text(
                  //               "1 ",
                  //               style: TextConstants.bodyTextStyle2.copyWith(
                  //                 fontSize: 0.018 * screenWidth,
                  //               ),
                  //               // style: TextStyle(
                  //               //     fontWeight: FontWeight.w500,
                  //               //     fontSize: 14,
                  //               //     color: AppColors.text),
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //       const Divider(
                  //         color: Colors.black,
                  //         thickness: 1.0,
                  //         height: 1,
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  Container(
                    width: 320,
                    height: 60,
                    //color: Colors.green,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 5,
                            left: 10,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Expanded(
                                flex: 1,
                                child: Text(
                                  "Bedroom ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600, fontSize: 14),
                                ),
                              ),
                              const SizedBox(
                                width: 50,
                              ),
                              Expanded(
                                flex: 2,
                                child: TextFormField(
                                 textDirection: ui.TextDirection.rtl,
                                  //controller: inspectionController.propertyIdController,
                                  decoration: const InputDecoration(
                                    hintText: "",
                                    hintTextDirection: ui.TextDirection.rtl,
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          color: Colors.black,
                          thickness: 1.0,
                          height: 1,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 320,
                    height: 60,
                    //color: Colors.green,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 5,
                            left: 10,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Expanded(
                                flex: 1,
                                child: Text(
                                  "Bathroom ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600, fontSize: 14),
                                ),
                              ),
                              const SizedBox(
                                width: 50,
                              ),
                              Expanded(
                                flex: 2,
                                child: TextFormField(
                                  textDirection: ui.TextDirection.rtl,
                                  //controller: inspectionController.propertyIdController,
                                  decoration: const InputDecoration(
                                    hintText: "",
                                    hintTextDirection: ui.TextDirection.rtl,
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          color: Colors.black,
                          thickness: 1.0,
                          height: 1,
                        ),
                      ],
                    ),
                  ),
                  // Container(
                  //   width: MediaQuery.of(context).size.shortestSide < 600
                  //       ? 0.4 * screenWidth
                  //       : 0.05 * screenWidth,
                  //
                  //   height: MediaQuery.of(context).size.shortestSide < 600
                  //       ? 0.14 * screenHeight
                  //       : 0.05 * screenHeight,
                  //   //color: Colors.green,
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Padding(
                  //         padding: EdgeInsets.only(
                  //           top: 0.02 * screenHeight,
                  //           left: 0.02 * screenWidth,
                  //         ),
                  //         child: Row(
                  //           children: [
                  //             Text(
                  //               "Bathroom ",
                  //               style: TextConstants.bodyTextStyle3.copyWith(
                  //                 fontSize: 0.02 * screenWidth,
                  //               ),
                  //               // style: TextStyle(
                  //               //     fontWeight: FontWeight.w500,
                  //               //     fontSize: 16,
                  //               //     color: AppColors.text),
                  //             ),
                  //             const Spacer(),
                  //             Text(
                  //               "2 ",
                  //               // style: TextStyle(
                  //               //     fontWeight: FontWeight.w500,
                  //               //     fontSize: 14,
                  //               //     color: AppColors.text),
                  //               style: TextConstants.bodyTextStyle2.copyWith(
                  //                 fontSize: 0.018 * screenWidth,
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //       const Divider(
                  //         color: Colors.black,
                  //         thickness: 1.0,
                  //         height: 1,
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  //type

                  Container(
                    width: 320,
                    height: 60,
                    //color: Colors.green,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 5,
                            left: 10,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Expanded(
                                flex: 1,
                                child: Text(
                                  "Terrace ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600, fontSize: 14),
                                ),
                              ),
                              const SizedBox(
                                width: 50,
                              ),
                              Expanded(
                                flex: 2,
                                child: TextFormField(
                                  textDirection: ui.TextDirection.rtl,
                                  //controller: inspectionController.propertyIdController,
                                  decoration: const InputDecoration(
                                    hintText: "",
                                    hintTextDirection: ui.TextDirection.rtl,
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          color: Colors.black,
                          thickness: 1.0,
                          height: 1,
                        ),
                      ],
                    ),
                  ),
                  // Container(
                  //   width: MediaQuery.of(context).size.shortestSide < 600
                  //       ? 0.4 * screenWidth
                  //       : 0.05 * screenWidth,
                  //   height: MediaQuery.of(context).size.shortestSide < 600
                  //       ? 0.14 * screenHeight
                  //       : 0.05 * screenHeight,
                  //   // height: 60,
                  //   //color: Colors.green,
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Padding(
                  //         padding: EdgeInsets.only(
                  //           top: 0.02 * screenHeight,
                  //           left: 0.02 * screenWidth,
                  //         ),
                  //         child: Row(
                  //           children: [
                  //             Text(
                  //               "Terrace ",
                  //               style: TextConstants.bodyTextStyle3.copyWith(
                  //                 fontSize: 0.02 * screenWidth,
                  //               ),
                  //               // style: TextStyle(
                  //               //     fontWeight: FontWeight.w500,
                  //               //     fontSize: 16,
                  //               //     color: AppColors.text),
                  //             ),
                  //             const Spacer(),
                  //             Text(
                  //               "3  ",
                  //               // style: TextStyle(
                  //               //     fontWeight: FontWeight.w500,
                  //               //     fontSize: 14,
                  //               //     color: AppColors.text),
                  //               style: TextConstants.bodyTextStyle2.copyWith(
                  //                 fontSize: 0.018 * screenWidth,
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //       const Divider(
                  //         color: Colors.black,
                  //         thickness: 1.0,
                  //         height: 1,
                  //       ),
                  //     ],
                  //   ),
                  // ),
                ],
              ),
              ///////////////////container 3
              Row(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.019 * screenWidth
                        : 0.05 * screenWidth,
                    // color: Colors.blue,
                    child: Column(
                      children: [
                        Container(
                          width: 1,
                          height: 38,
                          color: AppColors.divider,
                        ),
                        Container(
                          width: 13,
                          height: 15,
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 0,
                        ),
                        Container(
                          width: 1,
                          height: 40,
                          color: AppColors.divider,
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 2,
                        ),
                        Container(
                          width: 13,
                          height: 15,
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 40,
                          color: AppColors.divider,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              //Container 3
              Row(
                children: [
                  Column(
                    children: [
                      ///property id
                      Container(
                        width: 320,
                        height: 60,
                        //color: Colors.green,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 5,
                                left: 10,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Expanded(
                                    flex: 1,
                                    child: Text(
                                      "Living Room ",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600, fontSize: 14),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 50,
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: TextFormField(
                                      textDirection: ui.TextDirection.rtl,
                                      //controller: inspectionController.propertyIdController,
                                      decoration: const InputDecoration(
                                        hintText: "",
                                        hintTextDirection: ui.TextDirection.rtl,
                                        hintStyle: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              color: Colors.black,
                              thickness: 1.0,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                      // Container(
                      //   width: MediaQuery.of(context).size.shortestSide < 600
                      //       ? 0.4 * screenWidth
                      //       : 0.05 * screenWidth,
                      //   // width: 320,
                      //   height: MediaQuery.of(context).size.shortestSide < 600
                      //       ? 0.14 * screenHeight
                      //       : 0.05 * screenHeight,
                      //   // height: 60,
                      //   //color: Colors.green,
                      //   child: Column(
                      //     crossAxisAlignment: CrossAxisAlignment.start,
                      //     children: [
                      //       Padding(
                      //         padding: EdgeInsets.only(
                      //           top: 0.02 * screenHeight,
                      //           left: 0.02 * screenWidth,
                      //         ),
                      //         child: Row(
                      //           children: [
                      //             Text(
                      //               "Living Room ",
                      //               style: TextConstants.bodyTextStyle3.copyWith(
                      //                 fontSize: 0.02 * screenWidth,
                      //               ),
                      //               // style: TextStyle(
                      //               //     fontWeight: FontWeight.w500,
                      //               //     fontSize: 16,
                      //               //     color: AppColors.text),
                      //             ),
                      //             const Spacer(),
                      //             Text(
                      //               "2 ",
                      //               style: TextConstants.bodyTextStyle2.copyWith(
                      //                 fontSize: 0.018 * screenWidth,
                      //               ),
                      //               // style: TextStyle(
                      //               //     fontWeight: FontWeight.w500,
                      //               //     fontSize: 14,
                      //               //     color: AppColors.text),
                      //             ),
                      //             // Expanded(
                      //             //   child: TextFormField(
                      //             //     decoration: const InputDecoration(
                      //             //       hintText: "Location",
                      //             //       hintStyle: TextStyle(
                      //             //         fontSize: 12,
                      //             //         fontWeight: FontWeight.w400,
                      //             //       ),
                      //             //       border: InputBorder.none,
                      //             //     ),
                      //             //   ),
                      //             // ),
                      //           ],
                      //         ),
                      //       ),
                      //       const Divider(
                      //         color: Colors.black,
                      //         thickness: 1.0,
                      //         height: 1,
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      //Purpose
                      Container(
                        width: 320,
                        height: 60,
                        //color: Colors.green,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 5,
                                left: 10,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Expanded(
                                    flex: 1,
                                    child: Text(
                                      "Suite ",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600, fontSize: 14),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 50,
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: TextFormField(
                                      textDirection: ui.TextDirection.rtl,
                                      //controller: inspectionController.propertyIdController,
                                      decoration: const InputDecoration(
                                        hintText: "",
                                        hintTextDirection: ui.TextDirection.rtl,
                                        hintStyle: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              color: Colors.black,
                              thickness: 1.0,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                      // Container(
                      //   // width: 320,
                      //   width: MediaQuery.of(context).size.shortestSide < 600
                      //       ? 0.4 * screenWidth
                      //       : 0.05 * screenWidth,
                      //   // height: 60,
                      //   height: MediaQuery.of(context).size.shortestSide < 600
                      //       ? 0.14 * screenHeight
                      //       : 0.05 * screenHeight,
                      //   //color: Colors.green,
                      //   child: Column(
                      //     crossAxisAlignment: CrossAxisAlignment.start,
                      //     children: [
                      //       Padding(
                      //         padding: EdgeInsets.only(
                      //           top: 0.02 * screenHeight,
                      //           left: 0.02 * screenWidth,
                      //         ),
                      //         child: Row(
                      //           children: [
                      //             Text(
                      //               "Suite ",
                      //               style: TextConstants.bodyTextStyle3.copyWith(
                      //                 fontSize: 0.02 * screenWidth,
                      //               ),
                      //               // style: TextStyle(
                      //               //     fontWeight: FontWeight.w500,
                      //               //     fontSize: 16,
                      //               //     color: AppColors.text),
                      //             ),
                      //             const Spacer(),
                      //             Text(
                      //               "2 ",
                      //               // style: TextStyle(
                      //               //     fontWeight: FontWeight.w500,
                      //               //     fontSize: 14,
                      //               //     color: AppColors.text),
                      //               style: TextConstants.bodyTextStyle2.copyWith(
                      //                 fontSize: 0.018 * screenWidth,
                      //               ),
                      //             ),
                      //             // Expanded(
                      //             //   child: TextFormField(
                      //             //     decoration: const InputDecoration(
                      //             //       hintText: "Location",
                      //             //       hintStyle: TextStyle(
                      //             //         fontSize: 12,
                      //             //         fontWeight: FontWeight.w400,
                      //             //       ),
                      //             //       border: InputBorder.none,
                      //             //     ),
                      //             //   ),
                      //             // ),
                      //           ],
                      //         ),
                      //       ),
                      //       const Divider(
                      //         color: Colors.black,
                      //         thickness: 1.0,
                      //         height: 1,
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      //Furnsihed
                      Container(
                        width: 320,
                        height: 60,
                        //color: Colors.green,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 5,
                                left: 10,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Expanded(
                                    flex: 1,
                                    child: Text(
                                      "Veranda ",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600, fontSize: 14),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 50,
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: TextFormField(
                                      textDirection: ui.TextDirection.rtl,
                                      //controller: inspectionController.propertyIdController,
                                      decoration: const InputDecoration(
                                        hintText: "",
                                        hintTextDirection: ui.TextDirection.rtl,
                                        hintStyle: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              color: Colors.black,
                              thickness: 1.0,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                      // Container(
                      //   // width: 320,
                      //   width: MediaQuery.of(context).size.shortestSide < 600
                      //       ? 0.4 * screenWidth
                      //       : 0.05 * screenWidth,
                      //   height: 60,
                      //   //color: Colors.green,
                      //   child: Column(
                      //     crossAxisAlignment: CrossAxisAlignment.start,
                      //     children: [
                      //       Padding(
                      //         padding: EdgeInsets.only(
                      //           top: 0.02 * screenHeight,
                      //           left: 0.02 * screenWidth,
                      //         ),
                      //         child: Row(
                      //           children: [
                      //             Text(
                      //               "Veranda ",
                      //               style: TextConstants.bodyTextStyle3.copyWith(
                      //                 fontSize: 0.02 * screenWidth,
                      //               ),
                      //               // style: TextStyle(
                      //               //     fontWeight: FontWeight.w500,
                      //               //     fontSize: 16,
                      //               //     color: AppColors.text),
                      //             ),
                      //             const Spacer(),
                      //             Text(
                      //               "2 ",
                      //               style: TextConstants.bodyTextStyle2.copyWith(
                      //                 fontSize: 0.018 * screenWidth,
                      //               ),
                      //               // style: TextStyle(
                      //               //     fontWeight: FontWeight.w500,
                      //               //     fontSize: 14,
                      //               //     color: AppColors.text),
                      //             ),
                      //             // Expanded(
                      //             //   child: TextFormField(
                      //             //     decoration: const InputDecoration(
                      //             //       hintText: "Location",
                      //             //       hintStyle: TextStyle(
                      //             //         fontSize: 12,
                      //             //         fontWeight: FontWeight.w400,
                      //             //       ),
                      //             //       border: InputBorder.none,
                      //             //     ),
                      //             //   ),
                      //             // ),
                      //           ],
                      //         ),
                      //       ),
                      //       const Divider(
                      //         color: Colors.black,
                      //         thickness: 1.0,
                      //         height: 1,
                      //       ),
                      //     ],
                      //   ),
                      // ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
