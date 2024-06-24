import 'package:expandable/expandable.dart';
import 'package:fabioo/widgets/common_drawer.dart';
import 'package:fabioo/widgets/tags.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart';
import '../../theme/color.dart';

class MyConstantClass {
  final String value;
  const MyConstantClass(this.value);
}
// void main() {
//   final nonConstantValue = 'Hello';
//   const myConstant = MyConstantClass(nonConstantValue);
//   print(myConstant.value);
//   // Output: Hello}
// }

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
      'title':
          'Lorem Ipsum is simply dummy text of the printing and typesetting?',
    },
    {
      'title':
          'Lorem Ipsum is simply dummy text of the printing and typesetting?',
    },
    {
      'title':
          'Lorem Ipsum is simply dummy text of the printing and typesetting?',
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

  static const phoneNo = "+919874671880";
  launchWhatsApp() async {
    const link = WhatsAppUnilink(
      phoneNumber: phoneNo,
      text: "Hey! I'm inquiring about the apartment listing",
    );
    await launch('$link');
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      drawer: const CommonDrawer(),
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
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
              ],
            ),
            Row(
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      tapMode = true;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: tapMode
                          ? const BorderRadius.all(Radius.circular(5))
                          : const BorderRadius.all(Radius.zero),
                      color: tapMode
                          ? AppColors.primary.withOpacity(0.3)
                          : Colors.transparent,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, top: 5, bottom: 5),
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
                  onTap: () {
                    setState(() {
                      tapMode = false;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        color: tapMode
                            ? Colors.transparent
                            : AppColors.primary.withOpacity(0.3),
                        borderRadius: tapMode
                            ? const BorderRadius.all(Radius.zero)
                            : const BorderRadius.all(Radius.circular(5))),
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, top: 5, bottom: 5),
                      child: Text(
                        "Contacts",
                        style: tapMode
                            ? setTextStyle(16, FontWeight.w400)
                            : setTextStyle(
                                16, FontWeight.w700, AppColors.primary),
                      ),
                    ),
                  ),
                ),
                hGap(20)
              ],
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
                  hGap(10),
                  ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: faqList.length,
                      itemBuilder: (context, index) {
                        final faqListItem = faqList[index];
                        return Padding(
                            padding: const EdgeInsets.only(top: 0, bottom: 10),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Align(
                                  alignment: Alignment.center,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      top: 0,
                                      bottom: 10,
                                    ),
                                    child: Container(
                                      width: MediaQuery.of(context)
                                                  .size
                                                  .shortestSide <
                                              600
                                          ? .85 * screenWidth
                                          : .85 * screenWidth,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(
                                          color: AppColors.line,
                                        ),
                                        color: AppColors.container,
                                      ),
                                      child: ExpandablePanel(
                                          controller:
                                              descriptionController[index]
                                                ..addListener(() {
                                                  setState(() {});
                                                }),
                                          theme: const ExpandableThemeData(
                                              hasIcon: false,
                                              useInkWell: false,
                                              animationDuration:
                                                  Duration(milliseconds: 200)),
                                          header: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  descriptionController[index]
                                                          .expanded
                                                      ? const BorderRadius.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                  10),
                                                          topRight:
                                                              Radius.circular(
                                                                  10))
                                                      : BorderRadius.circular(
                                                          10),
                                              color: AppColors.container,
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 20,
                                                  right: 20,
                                                  top: 15,
                                                  bottom: 15),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    ' ${faqListItem['title']}',
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w600),
                                                  ),
                                                  descriptionController[index]
                                                          .expanded
                                                      ? const Icon(
                                                          Icons
                                                              .keyboard_arrow_up_rounded,
                                                        )
                                                      : const Icon(
                                                          Icons
                                                              .keyboard_arrow_down_rounded,
                                                        ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          collapsed: Container(),
                                          expanded: const Padding(
                                            padding: EdgeInsets.only(
                                                left: 20,
                                                right: 20,
                                                bottom: 10),
                                            child: Text(
                                              'Lorem Ipsum is simply dummy text of the printing and typesetting? '
                                              ' Lorem Ipsum is simply dummy text of the printing and typesetting? '
                                              'Lorem Ipsum is simply dummy text of the printing and typesetting?  Lorem Ipsum is simply dummy text of the printing and typesetting?',
                                              style: TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w400),
                                            ),
                                          )),
                                    ),
                                  ),
                                ),
                              ],
                            ));
                      }),
                ],
              )
            : Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.center,
                  child: Container(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? .85 * screenWidth
                        : .85 * screenWidth,
                    height: MediaQuery.of(context).size.height * .8,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color: AppColors.line,
                      ),
                      color: AppColors.container,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.call,
                                  size: 23,
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                InkWell(
                                  onTap: () => launchWhatsApp(),
                                  child: Text(phoneNo,
                                      style: setTextStyle(18, FontWeight.w600)),
                                ),
                                const Spacer(),
                                Image.asset(
                                  'assets/Whatsapp.png',
                                  height: 30,
                                  width: 30,
                                )
                              ],
                            ),
                          ),
                        ),
                        const Divider(),
                        Expanded(
                          flex: 1,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.mail,
                                  size: 23,
                                ),
                                hGap(20),
                                Text("test@gmail.com",
                                    style: setTextStyle(18, FontWeight.w600)),
                              ],
                            ),
                          ),
                        ),
                        const Divider(),
                        Expanded(
                          flex: 3,
                          child: Align(
                            alignment: AlignmentDirectional.topStart,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 30, vertical: 10),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.place,
                                    size: 23,
                                  ),
                                  hGap(20),
                                  Text(
                                      "B /11,2nd Flr, B Wing, Hanuman Terrace Ii, Tara Temple \nLane,laminton Road, Nr Laxmi Narayan Temple,",
                                      style: setTextStyle(18, FontWeight.w600)),
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}
