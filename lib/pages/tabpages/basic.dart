import 'dart:convert';

import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Basic extends StatefulWidget {
  const Basic({super.key});

  @override
  State<Basic> createState() => _BasicState();
}

class _BasicState extends State<Basic> {
  late List<String> tabNames = [];
  int selectedTabIndex = -1;

  @override
  void initState() {
    super.initState();
    loadTabNames();
  }

  Future<void> loadTabNames() async {
    try {
      final String jsonString =
          await rootBundle.loadString('assets/tab_data.json');
      //print('Loaded JSON: $jsonString'); // Add this line to print the loaded JSON
      final List<dynamic> jsonList = json.decode(jsonString);

      setState(() {
        tabNames = jsonList.map((item) => item['name'].toString()).toList();
      });
    } catch (error) {
      print("Error loading tab names: $error");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 7,
        child: Scaffold(
          body: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: 7,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(
                        left: 80,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 140,
                            height: 40,
                            decoration: BoxDecoration(
                              color: selectedTabIndex == index
                                  ? AppColors.primary
                                  : AppColors.container.withOpacity(0.1),
                              border: Border.all(
                                color: selectedTabIndex == index
                                  ? AppColors.primary
                                  : AppColors.text.withOpacity(0.1),
                              ),
                              borderRadius: BorderRadius.circular(5)
                            ),
                            child: ListTile(
                              title: Padding(
                                padding: const EdgeInsets.only(bottom: 15),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      tabNames.isNotEmpty &&
                                              index < tabNames.length
                                          ? tabNames[index]
                                          : 'Tab ${index + 1}',
                                      style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400),
                                    ),
                                    const Spacer(),
                                     Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                      color: AppColors.text.withOpacity(0.7),
                                    ),
                                  ],
                                ),
                              ),
                              onTap: () {
                                setState(() {
                                  selectedTabIndex = index;
                                });
                              },
                            ),
                          ),
                          const Divider(
                            color: Colors.transparent,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
