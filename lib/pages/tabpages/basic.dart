import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

class Basic extends StatefulWidget {
  const Basic({Key? key}) : super(key: key);

  @override
  State<Basic> createState() => _BasicState();
}

class _BasicState extends State<Basic> with TickerProviderStateMixin {
  late TabController tabController;
  List<String> tabNames = [
    'Fascade',
    'Keys',
    'Electricity',
    'Water',
    'Gas',
    'Letter Box',
    'Garage'
  ];
  int selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 7, vsync: this);
    tabController.addListener(() {
      setState(() {
        selectedTabIndex = tabController.index;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Row(
          children: [
            Container(
              width: 250,
              height: 500,
              //color: Colors.black45,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildTab(0),
                    const SizedBox(height: 6),
                    _buildTab(1),
                    const SizedBox(height: 6),
                    _buildTab(2),
                    const SizedBox(height: 6),
                    _buildTab(3),
                    const SizedBox(height: 6),
                    _buildTab(4),
                    const SizedBox(height: 6),
                    _buildTab(5),
                    const SizedBox(height: 6),
                    _buildTab(6),
                    const SizedBox(height: 6),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Container(
                height: 500,
                width: 20,
                color: Colors.blue,
                child: TabBarView(
                  controller: tabController,
                  children: [
                    _buildTabViewContent(0),
                    _buildTabViewContent(1),
                    _buildTabViewContent(2),
                    _buildTabViewContent(3),
                    _buildTabViewContent(4),
                    _buildTabViewContent(5),
                    _buildTabViewContent(6),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(int index) {
    return InkWell(
      onTap: () {
        tabController.animateTo(index);
      },
      child: Padding(
        padding: const EdgeInsets.only(left: 78),
        child: Container(
          height: 40,
          width: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: selectedTabIndex == index
                        ? AppColors.primary
                        : AppColors.container
          ),
          // color: selectedTabIndex == index
          //     ? AppColors.primary
          //     : AppColors.container,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  tabNames.isNotEmpty && index < tabNames.length
                      ? tabNames[index]
                      : 'Tab $index',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: selectedTabIndex == index
                        ? FontWeight.w700
                        : FontWeight.w400,
                    color: AppColors.text,
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(top: 3, right: 20),
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.black.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabViewContent(int index) {
    return Container(
      alignment: Alignment.center,
      color: Colors.blue,
      child: Text(
        tabNames[index],
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
