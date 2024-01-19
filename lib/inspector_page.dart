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
                      left: 0.02 * screenWidth, top: 0.02 * screenWidth),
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
                    ),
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
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Container(
                  width: 699,
                  height: 40,
                  color: Colors.green,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
