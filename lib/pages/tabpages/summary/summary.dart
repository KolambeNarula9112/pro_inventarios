import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

class Summary extends StatefulWidget {
  const Summary({super.key});

  @override
  State<Summary> createState() => _SummaryState();
}

class _SummaryState extends State<Summary> {
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(
          left: 79,
        ),
        child: Row(
          children: [
            Column(
              children: [
                const SizedBox(
                  height: 15,
                ),

                ///property id
                Container(
                  width: 320,
                  height: 60,
                  //color: Colors.green,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 5, left: 10),
                        child: Row(
                          children: [
                            Text(
                              "Bedroom ",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  color: AppColors.text),
                            ),
                            Spacer(),
                            Text(
                              "1 ",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  color: AppColors.text),
                            ),
                            // Expanded(
                            //   child: TextFormField(
                            //     decoration: const InputDecoration(
                            //       hintText: "Location",
                            //       hintStyle: TextStyle(
                            //         fontSize: 12,
                            //         fontWeight: FontWeight.w400,
                            //       ),
                            //       border: InputBorder.none,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                      Divider(
                        color: Colors.black,
                        thickness: 1.0,
                        height: 1,
                      ),
                    ],
                  ),
                ),
                //type
                Container(
                  width: 320,
                  height: 60,
                  //color: Colors.green,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 5, left: 10),
                        child: Row(
                          children: [
                            Text(
                              "Bathroom ",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  color: AppColors.text),
                            ),
                            Spacer(),
                            Text(
                              "2 ",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  color: AppColors.text),
                            ),
                            // Expanded(
                            //   child: TextFormField(
                            //     decoration: const InputDecoration(
                            //       hintText: "Location",
                            //       hintStyle: TextStyle(
                            //         fontSize: 12,
                            //         fontWeight: FontWeight.w400,
                            //       ),
                            //       border: InputBorder.none,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                      Divider(
                        color: Colors.black,
                        thickness: 1.0,
                        height: 1,
                      ),
                    ],
                  ),
                ),
                //type
                Container(
                  width: 320,
                  height: 60,
                  //color: Colors.green,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 5, left: 10),
                        child: Row(
                          children: [
                            Text(
                              "Terrace ",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  color: AppColors.text),
                            ),
                            Spacer(),
                            Text(
                              "3  ",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  color: AppColors.text),
                            ),
                            // Expanded(
                            //   child: TextFormField(
                            //     decoration: const InputDecoration(
                            //       hintText: "Location",
                            //       hintStyle: TextStyle(
                            //         fontSize: 12,
                            //         fontWeight: FontWeight.w400,
                            //       ),
                            //       border: InputBorder.none,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                      Divider(
                        color: Colors.black,
                        thickness: 1.0,
                        height: 1,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            ///////////////////container 3
            Row(
              children: [
                Container(
                  width: 17,
                  height: 445,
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
                    const SizedBox(
                      height: 15,
                    ),
                    Container(
                      width: 320,
                      height: 60,
                      //color: Colors.green,
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                Text(
                                  "Living Room ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      color: AppColors.text),
                                ),
                                Spacer(),
                                Text(
                                  "2 ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                      color: AppColors.text),
                                ),
                                // Expanded(
                                //   child: TextFormField(
                                //     decoration: const InputDecoration(
                                //       hintText: "Location",
                                //       hintStyle: TextStyle(
                                //         fontSize: 12,
                                //         fontWeight: FontWeight.w400,
                                //       ),
                                //       border: InputBorder.none,
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                          Divider(
                            color: Colors.black,
                            thickness: 1.0,
                            height: 1,
                          ),
                        ],
                      ),
                    ),
                    //Purpose
                    Container(
                      width: 320,
                      height: 60,
                      //color: Colors.green,
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                Text(
                                  "Suite ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      color: AppColors.text),
                                ),
                                Spacer(),
                                Text(
                                  "2 ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                      color: AppColors.text),
                                ),
                                // Expanded(
                                //   child: TextFormField(
                                //     decoration: const InputDecoration(
                                //       hintText: "Location",
                                //       hintStyle: TextStyle(
                                //         fontSize: 12,
                                //         fontWeight: FontWeight.w400,
                                //       ),
                                //       border: InputBorder.none,
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                          Divider(
                            color: Colors.black,
                            thickness: 1.0,
                            height: 1,
                          ),
                        ],
                      ),
                    ),
                    //Furnsihed
                    Container(
                      width: 320,
                      height: 60,
                      //color: Colors.green,
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5, left: 10),
                            child: Row(
                              children: [
                                Text(
                                  "Veranda ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      color: AppColors.text),
                                ),
                                Spacer(),
                                Text(
                                  "2 ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                      color: AppColors.text),
                                ),
                                // Expanded(
                                //   child: TextFormField(
                                //     decoration: const InputDecoration(
                                //       hintText: "Location",
                                //       hintStyle: TextStyle(
                                //         fontSize: 12,
                                //         fontWeight: FontWeight.w400,
                                //       ),
                                //       border: InputBorder.none,
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                          Divider(
                            color: Colors.black,
                            thickness: 1.0,
                            height: 1,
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
  }
}
