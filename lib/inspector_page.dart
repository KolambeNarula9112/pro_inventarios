import 'package:fabioo/color.dart';
import 'package:flutter/material.dart';

class Inspector extends StatefulWidget {
  const Inspector({super.key});

  @override
  State<Inspector> createState() => _InspectorState();
}

class _InspectorState extends State<Inspector> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return MaterialApp(
      home: Scaffold(
        drawer: const Drawer(),
        appBar: AppBar(
          title: Row(
            children: [
              Text(
                "Inspections",
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.022 * screenWidth
                      : 0.05 * screenWidth,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 16),
              //Searchfield
              Container(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.48 * screenWidth
                    : 0.05 * screenWidth,
                height: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.075 * screenHeight
                    : 0.05 * screenHeight,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(
                    color: AppColors.searchborder,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 5,
                    left: 0.02 * screenWidth,
                  ),
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: "Search.....",
                      suffixIcon: Image.asset(
                        'assets/search.png',
                        // height: 16,
                        // width: 16,
                        width: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.01 * screenWidth
                            : 0.05 * screenWidth,
                        height: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.5 * screenHeight
                            : 0.05 * screenHeight,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal:
                            MediaQuery.of(context).size.shortestSide < 600
                                ? 0.001 * screenWidth
                                : 0.03 * screenWidth,
                        //50.0, // Adjust the horizontal padding
                        vertical: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.011 * screenWidth
                            : 0.03 * screenWidth,
                        //30.0, // Adjust the vertical padding
                      ),
                    ),
                    style: TextStyle(
                      color: AppColors.searchfield.withOpacity(0.5),
                      fontWeight: FontWeight.w400,
                      fontSize: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.022 * screenWidth
                          : 0.05 * screenWidth,
                    ),
                  ),
                ),
              ),
              //button
              const SizedBox(width: 20),
              GestureDetector(
                onTap: () {},
                child: Container(
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.13 * screenWidth
                      : 0.05 * screenWidth,
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.075 * screenHeight
                      : 0.05 * screenHeight,
                  alignment: Alignment.center,
                  //color: Colors.blue,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: AppColors.primary,
                  ),
                  child: Text(
                    "Create New",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      // fontSize: 12
                      fontSize: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.015 * screenWidth
                          : 0.05 * screenWidth,
                    ),
                  ),
                ),
              ),
              //Notifications
              const SizedBox(width: 20),
              GestureDetector(
                onTap: () {},
                child: Container(
                  // width: 30,
                  // height: 30,
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.04 * screenWidth
                      : 0.05 * screenWidth,
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.08 * screenHeight
                      : 0.05 * screenHeight,
                  //color: Colors.blue,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: AppColors.primary.withOpacity(
                      0.2,
                    ),
                  ),
                  child: Image.asset(
                    'assets/notifications.png',
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      left: 0.02 * screenWidth,
                      top: 0.02 * screenWidth,
                      bottom: 0.01 * screenWidth),
                  child: Container(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.83 * screenWidth
                        : 0.05 * screenWidth,
                    height: (MediaQuery.of(context).size.shortestSide < 600)
                        ? 0.05 * screenWidth
                        : 0.2 * screenWidth,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: AppColors.primary.withOpacity(0.2),
                        border: Border.all(color: AppColors.primary)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            left: 0.01 * screenWidth,
                            //top: 0.02 * screenWidth,
                          ),
                          //in progress container
                          child: Container(
                            width:
                                MediaQuery.of(context).size.shortestSide < 600
                                    ? 0.11 * screenWidth
                                    : 0.05 * screenWidth,
                            height:
                                (MediaQuery.of(context).size.shortestSide < 600)
                                    ? 0.035 * screenWidth
                                    : 0.2 * screenWidth,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: AppColors.primary,
                            ),
                            child: const Center(
                              child: Text(
                                "In Progress",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: MediaQuery.of(context).size.shortestSide < 600
                              ? 0.11 * screenWidth
                              : 0.05 * screenWidth,
                          height:
                              (MediaQuery.of(context).size.shortestSide < 600)
                                  ? 0.035 * screenWidth
                                  : 0.2 * screenWidth,
                          child: const Center(
                            child: Text(
                              "Finalized",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            right: 0.04 * screenWidth,
                          ),
                          child: Container(
                            width:
                                MediaQuery.of(context).size.shortestSide < 600
                                    ? 0.11 * screenWidth
                                    : 0.05 * screenWidth,
                            height:
                                (MediaQuery.of(context).size.shortestSide < 600)
                                    ? 0.035 * screenWidth
                                    : 0.2 * screenWidth,
                            child: const Center(
                              child: Text(
                                "Templates",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: 4,
                itemBuilder: (context, index) {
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
                                  Padding(
                                    padding: EdgeInsets.only(
                                      left: 0.01 * screenWidth,
                                      top: 0.01 * screenWidth,
                                    ),
                                    child: Text(
                                      "INV 001 - POP001 - Mahipal Khandari Haridwar",
                                      style: TextStyle(
                                        fontSize: MediaQuery.of(context)
                                                    .size
                                                    .shortestSide <
                                                600
                                            ? 0.015 * screenWidth
                                            : 0.05 * screenWidth,
                                        fontWeight: FontWeight.w700,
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
                                      style: TextStyle(
                                        fontSize: MediaQuery.of(context)
                                                    .size
                                                    .shortestSide <
                                                600
                                            ? 0.015 * screenWidth
                                            : 0.05 * screenWidth,
                                        fontWeight: FontWeight.w400,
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
                                                style: TextStyle(
                                                  fontSize: MediaQuery.of(
                                                                  context)
                                                              .size
                                                              .shortestSide <
                                                          600
                                                      ? 0.015 * screenWidth
                                                      : 0.05 * screenWidth,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.text,
                                                ),
                                              ),
                                              TextSpan(
                                                text: "Uttar Pradesh, India",
                                                style: TextStyle(
                                                  fontSize: MediaQuery.of(
                                                                  context)
                                                              .size
                                                              .shortestSide <
                                                          600
                                                      ? 0.015 * screenWidth
                                                      : 0.05 * screenWidth,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.text,
                                                ),
                                              ),
                                              WidgetSpan(
                                                child: Container(width: 10),
                                              ),
                                              TextSpan(
                                                text: "View to Map",
                                                style: TextStyle(
                                                  fontSize: MediaQuery.of(
                                                                  context)
                                                              .size
                                                              .shortestSide <
                                                          600
                                                      ? 0.01 * screenWidth
                                                      : 0.05 * screenWidth,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors.primary,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        // Adjustments for item counts 2 and 4
                                        if (index == 0 || index == 2)
                                          Row(
                                            children: [
                                              const SizedBox(width: 10),
                                              Container(
                                                width: 91,
                                                height: 24,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  color: AppColors.primary
                                                      .withOpacity(0.1),
                                                ),
                                                child: const Center(
                                                  child: Text(
                                                    "View Summary",
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Container(
                                                width: 70,
                                                height: 24,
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
                                                    const Text(
                                                      "Reject",
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: AppColors.reject,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Container(
                                                width: 70,
                                                height: 24,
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
                                                    const Text(
                                                      "Accept",
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: AppColors.accept,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
 if (index == 1 || index == 3)
                                          Row(
                                            children: [
                                              const SizedBox(width: 10),
                                              // Container(
                                              //   width: 91,
                                              //   height: 24,
                                              //   decoration: BoxDecoration(
                                              //     borderRadius:
                                              //         BorderRadius.circular(5),
                                              //     color: AppColors.primary
                                              //         .withOpacity(0.1),
                                              //   ),
                                              //   child: const Center(
                                              //     child: Text(
                                              //       "View Summary",
                                              //       style: TextStyle(
                                              //         fontSize: 10,
                                              //         fontWeight:
                                              //             FontWeight.w400,
                                              //       ),
                                              //     ),
                                              //   ),
                                              // ),
                                              const SizedBox(width: 10),
                                              Container(
                                                width: 70,
                                                height: 24,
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
                                                    const Text(
                                                      "Reject",
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: AppColors.reject,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Container(
                                                width: 70,
                                                height: 24,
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
                                                    const Text(
                                                      "Accept",
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: AppColors.accept,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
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
            ),
          ],
        ),
      ),
    );
  }
}
