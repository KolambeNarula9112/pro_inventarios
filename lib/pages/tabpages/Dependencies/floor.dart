import 'package:fabioo/component/popupmenu/pop_character.dart';
import 'package:flutter/material.dart';

import '../../../component/camera/camera_modeule.dart';
import '../../../theme/color.dart';


class Floor extends StatefulWidget {
  const Floor({super.key});

  @override
  State<Floor> createState() => _FloorState();
}

class _FloorState extends State<Floor> {
  @override
  List<String> selectedItems = [];
  String? selectedItem;
  String? selectedRadioValue;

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
                width: 191,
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
                      title: const Text(
                        'Sale TV',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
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
                    buildDependency('Floor'),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildDependency('Wall'),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildDependency('Ceiling'),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildDependency('Ceiling'),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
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
                height: 67,
                width: 430,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 20,
                        top: 18,
                      ),
                      child: Image.asset(
                        "assets/backarrow.png",
                        height: 18,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(
                      width: 150,
                    ),
                    const Padding(
                      padding: EdgeInsets.only(
                        // left: 20,
                        top: 20,
                      ),
                      child: Text(
                        "Photos",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 130,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        // left: 20,
                        top: 20,
                      ),
                      child: Image.asset(
                        "assets/attachment.png",
                        height: 20,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 430,
                color: AppColors.line.withOpacity(0.3),
                height: 2,
              ),
              Row(
                children: [
                  Container(
                    width: 430,
                    height: 340,
                    child: DefaultTabController(
                      length: 3,
                      child: Column(
                        children: [
                          TabBar(
                            //labelPadding: const EdgeInsets.symmetric(horizontal: 0),
                            labelPadding:
                                EdgeInsets.zero, // Remove label padding
                            indicatorColor: AppColors.primary,
                            indicatorPadding: const EdgeInsets.only(
                              right: 10,
                            ),
                            padding: const EdgeInsets.only(left: 25, right: 25),

                            tabs: [
                              const Tab(
                                child: Row(
                                  //mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.camera_alt,
                                      size: 16,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      'Photos',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Tab(
                                child: Row(
                                  //mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/character.png",
                                      width: 15,
                                      height: 15,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    const Text(
                                      'Characteristics',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Tab(
                                child: Row(
                                  //mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/nonconformities.png",
                                      width: 15,
                                      height: 15,
                                    ),
                                    //nonconformities
                                    const SizedBox(width: 6),
                                    const Text(
                                      'Non-Conformities',
                                      style: TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            labelColor: AppColors.primary,
                            
                            //indicatorSize: TabBarIndicatorSize.label, // Set the indicator size to match the tab's label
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
                                                    ? 0.47 * screenWidth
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
                                Padding(
                                  padding: const EdgeInsets.only(top: 90),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Text(
                                        'No Data Available',
                                        style: TextStyle(
                                          fontSize: 30,
                                          fontWeight: FontWeight.w400,
                                          color:
                                              AppColors.text.withOpacity(0.2),
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 40,
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          PopupDialog.show(context);
                                        },
                                        child: Container(
                                          // Add the container below the text
                                          width: 160,
                                          height: 40,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              5,
                                            ),
                                            color: AppColors.primary,
                                          ),

                                          child: const Center(
                                            child: Text(
                                              "Add",
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.text,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Center(
                                  child: Text(
                                    'Content for Tab 3',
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
                width: 193,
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
                            'House ',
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
                    buildItems('New'),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildItems('Good'),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildItems('Regular'),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildItems("Bad Connection"),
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
    Color radioButtonColor;
    switch (item) {
      case 'New':
        radioButtonColor = Colors.green;
        break;
      case 'Good':
        radioButtonColor = Colors.blue;
        break;
      case 'Regular':
        radioButtonColor = Colors.orange;
        break;
      case 'Bad Connection':
        radioButtonColor = Colors.red;
        break;
      default:
        radioButtonColor = AppColors.primary;
    }

    return Theme(
      data: ThemeData(
        unselectedWidgetColor:
            radioButtonColor, // Outline color matches the radio button color when not selected
        radioTheme: RadioThemeData(
          fillColor: MaterialStateColor.resolveWith((states) {
            if (states.contains(MaterialState.selected)) {
              return radioButtonColor; // Color when selected
            } else if (item == 'New') {
              return Colors.green; // Pink color for unselected "New" option
            } else if (item == 'Good') {
              return Colors.blue; // Pink color for unselected "New" option
            } else if (item == 'Regular') {
              return Colors.orange; // Pink color for unselected "New" option
            } else if (item == 'Bad Connection') {
              return Colors.red; // Pink color for unselected "New" option
            }
            return Colors.white; // White color for other unselected options
          }),
        ),
      ),
      child: Row(
        children: [
          Radio<String>(
            value: item,
            groupValue: selectedRadioValue, // Assign the selected radio value
            onChanged: (value) {
              setState(() {
                selectedRadioValue = value; // Update the selected radio value
                selectedItem = value; // Update the selected item
              });
            },
            activeColor: radioButtonColor, // Active color when selected
          ),
          Text(
            item,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.only(right: 20),
            child: Icon(
              Icons.arrow_forward_ios,
              size: 12,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
