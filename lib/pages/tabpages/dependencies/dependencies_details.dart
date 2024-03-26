import 'package:fabioo/component/camera/camera_modeule.dart';
import 'package:fabioo/pages/tabpages/Dependencies/floor.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/screen_navigations.dart';
import 'package:flutter/material.dart';

class DependenciesDetails extends StatefulWidget {
  const DependenciesDetails({Key? key}) : super(key: key);

  @override
  State<DependenciesDetails> createState() => _DependenciesDetailsState();
}

class _DependenciesDetailsState extends State<DependenciesDetails> {
  List<String> selectedItems = [];
  String? selectedItem;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Row(
        children: [
          Column(
            children: [
              Container(
                color: AppColors.dependency,
                // width: 180,
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.235 * screenWidth
                    : 0.05 * screenWidth,
                child: ListView(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  children: [
                    GestureDetector(
                      onTap: () {
                      },
                      child: ListTile(
                        contentPadding: EdgeInsetsDirectional.symmetric(
                          horizontal: 0.02 * screenWidth,
                          vertical: -0.2 * screenHeight,
                        ),
                        visualDensity: const VisualDensity(
                          horizontal: 0,
                          vertical: -4,
                        ),
                        title: Text(
                          'Dependencies',
                          style:
                          TextConstants.headingTextStyle3.copyWith(
                            fontSize: 0.018 * screenWidth,
                            color: AppColors.white,
                          ),
                        ),
                        trailing: Image.asset(
                          "assets/navigation.png",
                          height: 0.1 * screenHeight,
                          width: 0.02 * screenWidth,
                        ),
                      ),
                    ),
                    const Divider(
                      color: AppColors.white,
                      height: 0,
                    ),
                    for(int i=0 ;i< Constants.myLocalDB.get('dependencies').length; i++)
                      Column(
                        children: [
                          GestureDetector(
                            onTap: () {

                            },
                            child: ListTile(
                              visualDensity: const VisualDensity(
                                horizontal: 0,
                                vertical: -4,
                              ),
                              title: Text(
                                Constants.myLocalDB.get('dependencies')[i]['name'],
                                style: TextConstants.subheadingTextStyle1
                                    .copyWith(
                                    color: AppColors.white,
                                    fontSize: 0.015 * screenWidth),
                              ),
                              trailing: Icon(
                                Icons.arrow_forward_ios,
                                size: 0.015 * screenWidth,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                          if(i+1 !=  Constants.myLocalDB.get('dependencies').length)
                            const Divider(
                              color: AppColors.white,
                              height: 0,
                            )
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.2 * screenHeight
                    : 0.05 * screenHeight,
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.564 * screenWidth
                    : 0.05 * screenWidth,

                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        popScreen(context);
                      },
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 0.03 * screenWidth,
                          top: 0.05 * screenHeight,
                        ),
                        child: Image.asset(
                          "assets/backarrow.png",
                          height: 0.04 * screenHeight,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 0.2 * screenWidth,
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        // left: 20,
                        top: 0.05 * screenHeight,
                      ),
                      child: Text(
                        "Photos",
                        style: TextConstants.bodyTextStyle4.copyWith(
                          fontSize: 0.02 * screenWidth,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 0.18 * screenWidth,
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        // left: 20,
                        top: 0.05 * screenHeight,
                      ),
                      child: Image.asset(
                        "assets/attachment.png",
                        height: 0.045 * screenHeight,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.564 * screenWidth
                        : 0.05 * screenWidth,
                    //  width: 460,
                    // height: 340,
                    height: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.8 * screenHeight
                        : 0.05 * screenHeight,
                    // color: Colors.blue,
                    child: DefaultTabController(
                      length: 2,
                      child: Column(
                        children: [
                          TabBar(
                            
                            indicatorColor: AppColors.primary,
                            tabs: [
                              const Tab(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.camera_alt),
                                    SizedBox(width: 5),
                                    Text('Camera'),
                                  ],
                                ),
                              ),
                              Tab(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/nonconformities.png",
                                    ),
                                    const SizedBox(width: 5),
                                    const Text('Non-Conformities'),
                                  ],
                                ),
                              ),
                            ],
                            labelColor: AppColors.primary,
                          
                          ),
                          Expanded(
                            child: TabBarView(
                              children: [
                                ListView(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(
                                            left: 0.02 * screenWidth,
                                          ),
                                          child: Text(
                                            "Description",
                                            style: TextStyle(
                                              fontSize: 0.015 * screenWidth,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(
                                            left: 0.02 * screenWidth,
                                            top: 10,
                                          ),
                                          child: Stack(
                                            children: [
                                              Container(
                                                width: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.49 * screenWidth
                                                    : 0.05 * screenWidth,
                                                height: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.18 * screenHeight
                                                    : 0.05 * screenHeight,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  border: Border.all(
                                                    color: Colors.black
                                                        .withOpacity(0.5),
                                                  ),
                                                ),
                                                child: TextField(
                                                  maxLines: 4,
                                                  minLines: 3,
                                                  decoration: InputDecoration(
                                                    hintText:
                                                        'Write Description',
                                                    hintStyle: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black
                                                          .withOpacity(0.3),
                                                    ),
                                                    border: InputBorder.none,
                                                    contentPadding:
                                                        const EdgeInsets.only(
                                                      left: 10,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 15),
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              children: <Widget>[
                                                CameraModule(), // Your CameraModule widget here
                                                // Add more widgets if needed
                                              ],
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                                const Center(
                                  child: Text(
                                    'Content for Tab 2',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            children: [
              Container(
                color: AppColors.dependency,
                width: 163,
                height: 410,
                child: ListView(
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 12,
                        vertical: -10,
                      ),
                      visualDensity: const VisualDensity(
                        horizontal: 0,
                        vertical: -4,
                      ),
                      title: const Padding(
                        padding: EdgeInsets.only(left: 30),
                        child: Center(
                          child: Text(
                            'Items',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      trailing: Image.asset(
                        "assets/navigation.png",
                        height: 32,
                        width: 32,
                      ),
                    ),
                    const Divider(
                      color: Colors.white,
                      height: 0,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Floor()));
                      },
                      child: buildItems('Floor'),
                    ),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildItems('Wall'),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildItems('Ceiling'),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildItems("Condition"),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: SizedBox(
        height: 34,
        width: 34,
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: AppColors.primary,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.0),
          ),
          child: const Icon(
            Icons.add,
          ), // Set the desired color
        ),
      ),
    );
  }

  Widget buildDependency(String item) {
    bool isSelected = selectedItem == item;
    return ListTile(
      visualDensity: const VisualDensity(
        horizontal: 0,
        vertical: -4,
      ),
      title: GestureDetector(
        onTap: () {
          setState(() {
            selectedItem = item;
          });
        },
        child: Text(
          item,
          style: TextStyle(
            color: isSelected ? AppColors.primary : AppColors.white,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 12,
        color: isSelected ? AppColors.primary : AppColors.white,
      ),
    );
  }

  Widget buildItems(String item) {
    bool isSelected = selectedItem == item;
    return ListTile(
      visualDensity: const VisualDensity(
        horizontal: 0,
        vertical: -4,
      ),
      title: GestureDetector(
        onTap: () {
          setState(() {
            selectedItem = item;
          });
        },
        child: Text(
          item,
          style: TextStyle(
            color: isSelected ? AppColors.primary : AppColors.white,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 12,
        color: isSelected ? AppColors.primary : AppColors.white,
      ),
    );
  }
}
