import 'package:expandable/expandable.dart';
import 'package:fabioo/routes.dart';
import 'package:fabioo/widgets/common_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../theme/color.dart';
import '../../widgets/drawer/drawer.dart';

class Support extends StatefulWidget {
  const Support({Key? key});

  @override
  State<Support> createState() => _SupportState();
}

class _SupportState extends State<Support> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool tapMode = true;
  List faqList = [
    {
      'title': 'Lorem Ipsum is simply dummy text of the printing and typesetting?',
    },
    {
      'title': 'Lorem Ipsum is simply dummy text of the printing and typesetting?',
    },
    {
      'title': 'Lorem Ipsum is simply dummy text of the printing and typesetting?',
    },
  ];

  List<ExpandableController> descriptionController = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    for (int i = 0; i < faqList.length; i++) {
      descriptionController.add(ExpandableController());
    }

  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      drawer:  const CommonDrawer(),
      appBar: AppBar(
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                Get.back(); // Use Get.back() to navigate back
              },
              child: Image.asset(
                "assets/back_arrow.png",
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.04 * screenWidth
                    : 0.05 * screenWidth,
                height: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.04 * screenHeight
                    : 0.05 * screenHeight,
              ),
            ),
            const SizedBox(
              width: 20,
            ),
            const Text(
              "Support",
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
            const SizedBox(
              width: 400,
            ),
            InkWell(
              onTap: (){
                setState(() {
                  tapMode = true;
                });
              },
              child: Container(

                height: 26,
                color: tapMode ? AppColors.primary.withOpacity(0.2) : Colors.transparent,
                child: Padding(
                  padding: const EdgeInsets.only(left: 10,right: 10,top: 2,bottom: 2),
                  child: Text(
                    "FAQ's",
                    style: tapMode
                        ? const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    )
                        : const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            const SizedBox(
              width: 20,
            ),
            InkWell(
              onTap: (){
                setState(() {
                  tapMode = false;
                });
              },
              child: Container(
                height: 26,
                color: tapMode ? Colors.transparent : AppColors.primary.withOpacity(0.2),
                child:  Padding(
                  padding: EdgeInsets.only(left: 10,right: 10,top: 2,bottom: 2),
                  child: Text(
                    "Contacts",
                    style: tapMode
                        ? TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    )
                        : TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: tapMode
        ? Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.shortestSide < 600
                  ? 1 * screenWidth
                  : 1 * screenWidth,
              height: MediaQuery.of(context).size.shortestSide < 600
                  ? 0.001 * screenHeight
                  : 0.05 * screenHeight,
              color: AppColors.line,
            ),
            const SizedBox(
              height: 10,
            ),
            ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: faqList.length,
                itemBuilder: (context,index){
                  final faqListItem = faqList[index];
                  return Padding(
                    padding: const EdgeInsets.only(top: 0, bottom: 10),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 0, bottom: 10,),
                            child: Container(
                              width: MediaQuery.of(context).size.shortestSide < 600
                                  ? .85 * screenWidth
                                  : .85 * screenWidth,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(color: AppColors.line,),
                                color: AppColors.container,
                              ),
                              child: ExpandablePanel(
                                  controller: descriptionController[index]..addListener(() {
                                    setState(() {});
                                  }),
                                  theme: const ExpandableThemeData(
                                      hasIcon: false,
                                      useInkWell: false,
                                      animationDuration:
                                      Duration(milliseconds: 200)),
                                  header: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: descriptionController[index].expanded
                                          ? const BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10))
                                          : BorderRadius.circular(10),
                                      color: AppColors.container,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 20,right: 20, top: 15,bottom: 15),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                           ' ${faqListItem['title']}',
                                            style:  const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                          ),
                                          descriptionController[index].expanded
                                              ? const Icon(Icons.keyboard_arrow_up_rounded,)
                                              : const Icon(Icons.keyboard_arrow_down_rounded,),
                                        ],
                                      ),
                                    ),
                                  ),

                                  collapsed: Container(),
                                  expanded: const Padding(
                                    padding: EdgeInsets.only(left: 20,right: 20,bottom: 10),
                                    child: Text(
                                      'Lorem Ipsum is simply dummy text of the printing and typesetting? '
                                          ' Lorem Ipsum is simply dummy text of the printing and typesetting? '
                                          'Lorem Ipsum is simply dummy text of the printing and typesetting?  Lorem Ipsum is simply dummy text of the printing and typesetting?',

                                      style:  TextStyle(
                                          fontSize: 10, fontWeight: FontWeight.w400),
                                    ),
                                  )),
                            ),
                          ),
                        ),
                      ],
                    )
                  ) ;
                }),
          ],
        )
        : Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.shortestSide < 600
                ? 1 * screenWidth
                : 1 * screenWidth,
            height: MediaQuery.of(context).size.shortestSide < 600
                ? 0.001 * screenHeight
                : 0.05 * screenHeight,
            color: AppColors.line,
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            width: 673,
            height: 260,
            //color: Colors.green,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: AppColors.line),
              color: AppColors.container,
            ),
            child: Column(
              children: [
                Container(
                  width: 673,
                  height: 60,
                  //color: Colors.red,
                  child: Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 30.0),
                        child: Icon(
                          Icons.call,
                          size: 23,
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      const Text(
                        "+91 987 456 332 0",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(right: 30),
                        child: Image.asset(
                          'assets/Whatsapp.png',
                          height: 30,
                          width: 30,
                        ),
                      )
                    ],
                  ),
                ),
                const Divider(),
                Container(
                  width: 673,
                  height: 60,
                  child: const Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 30.0),
                        child: Icon(
                          Icons.mail,
                          size: 23,
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Text(
                        "infofabio@gmail.com",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                Container(
                  width: 673,
                  height: 60,
                  child: const Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 30.0),
                        child: Icon(
                          Icons.place,
                          size: 23,
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Text(
                        "B /11,2nd Flr, B Wing, Hanuman Terrace Ii, Tara Temple \nLane,laminton Road, Nr Laxmi Narayan Temple,",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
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
    );
  }
}
