import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/pages/settings/settings.dart';
import 'package:fabioo/pages/inspectorPage/inspector_page.dart';
import 'package:fabioo/pages/resetpage/reset_page.dart';
import 'package:fabioo/pages/support/support.dart';
import 'package:fabioo/save_data.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:storage_space/storage_space.dart';

import '../clean_architecture/core/utils/debugger.dart';
import '../clean_architecture/features/calendar/presentation/views/pi_calendar.dart';
import '../pages/settings/settings_controller.dart';
import '../utility/constants.dart';

class CommonDrawer extends StatefulWidget {
  const CommonDrawer({super.key});

  @override
  State<CommonDrawer> createState() => _CommonDrawerState();
}

class _CommonDrawerState extends State<CommonDrawer> {
  List drawerList = [
    {'item_name': "Inspection", 'image': "assets/inspection_search.png"},
    {'item_name': "Calendar", 'image': "assets/calendar.png"},
    {'item_name': "Support", 'image': "assets/support.png"},
    {'item_name': "Settings", 'image': "assets/settings.png"},
    {'item_name': "Change Password", 'image': "assets/resetpassword.png"},
  ];
  StorageSpace? _storageSpace;
  TextEditingController userName = TextEditingController();
  TextEditingController userProfilePic = TextEditingController();

  @override
  void initState() {
    final SettingsController settingsController = Get.find();

    Debug("get_user_profile_2", settingsController.userProfile);
    if (settingsController.userProfile != null) {
      String firstName = settingsController.userProfile!.fname ?? '';
      String lastName = settingsController.userProfile!.lname ?? '';
      userName.text = '$firstName $lastName';
      userProfilePic.text = settingsController.userProfile!.profilepic ?? '';
    } else {
      settingsController.getUserProfile().then((uProfile) {
        // Fluttertoast.showToast(
        //     msg: "Load User Profile ${uProfile.toString()} ");
        settingsController.userProfile = uProfile;
        String firstName = settingsController.userProfile!.fname ?? '';
        String lastName = settingsController.userProfile!.lname ?? '';
        userName.text = '$firstName $lastName';
        userProfilePic.text = settingsController.userProfile!.profilepic ?? '';
        setState(() {});
      });
    }
    initStorageSpace();
    super.initState();
  }

  void initStorageSpace() async {
    StorageSpace storageSpace = await getStorageSpace(
      lowOnSpaceThreshold: 2 * 1024 * 1024 * 1024, // 2GB
      fractionDigits: 1,
    );
    setState(() {
      _storageSpace = storageSpace;
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Drawer(
        width: 0.21 * screenWidth,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          //nextScreen(context, const CreateProfile());
                        },
                        child: userProfilePic.text.isNotEmpty
                            ? CircleAvatar(
                                radius: 25,
                                foregroundImage: NetworkImage(
                                    '${Constants.proInventariosUploadsBaseAPI}${userProfilePic.text}'))
                            : const CircleAvatar(
                                radius: 25,
                                backgroundImage:
                                    AssetImage("assets/profile_pic.png"),
                              ),
                      ),
                      const SizedBox(
                        height: 2,
                      ),
                      Text(
                        userName.text,
                        style: TextConstants.headingTextStyle4.copyWith(
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(
                  color: AppColors.line.withOpacity(.8),
                  height: .5,
                  thickness: .88,
                ),
                const SizedBox(
                  height: 5,
                ),
                ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: drawerList.length,
                    itemBuilder: (context, index) {
                      final drawerItem = drawerList[index];
                      return InkWell(
                        onTap: () {
                          switch (index) {
                            case 0:
                              nextScreen(context, const Inspector());
                              break;
                            case 1:
                              nextScreen(context, const PICalendar());
                              break;
                            case 2:
                              nextScreen(context, const Support());
                              break;
                            case 3:
                              nextScreen(context, const Settings());
                              break;
                            case 4:
                              nextScreen(context, ResetPage());
                              break;
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 15,
                            right: 15,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 0),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      drawerItem['image'],
                                      height: 20,
                                      color: Colors.black,
                                    ),
                                    const SizedBox(
                                      width: 12,
                                    ),
                                    Text(
                                      drawerItem['item_name'].toString().trr,
                                      style: TextConstants.headingTextStyle2
                                          .copyWith(
                                        fontSize: 10,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 6, bottom: 6),
                                child: Divider(
                                  color: AppColors.line.withOpacity(.8),
                                  height: .5,
                                  thickness: .88,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15, top: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _storageSpace != null &&
                                  _storageSpace?.usedSize != null
                              ? Text(
                                  _storageSpace!.usedSize.toString(),
                                  style:
                                      TextConstants.headingTextStyle2.copyWith(
                                    fontSize: 0.011 * screenWidth,
                                  ),
                                )
                              : const SizedBox(),
                          _storageSpace != null &&
                                  _storageSpace?.totalSize != null
                              ? Text(
                                  _storageSpace!.totalSize,
                                  style:
                                      TextConstants.headingTextStyle2.copyWith(
                                    fontSize: 0.011 * screenWidth,
                                  ),
                                )
                              : const SizedBox()
                        ],
                      ),
                      LinearProgressIndicator(
                        borderRadius: BorderRadius.circular(5),
                        value: _storageSpace?.usageValue,
                        backgroundColor: AppColors.lineargradient,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          (_storageSpace?.lowOnSpace ?? false)
                              ? Colors.red
                              : Bw.deepBlue,
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.01 * screenHeight
                            : 0.05 * screenHeight,
                      ),
                      Text(
                        'Utilization'.trr,
                        style: TextConstants.subheadingTextStyle1.copyWith(
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15, top: 10),
                  child: GestureDetector(
                    onTap: () async {
                      await UserRepository.singOut();
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset(
                          'assets/logout.png',
                          height: 16,
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.shortestSide < 600
                              ? 0.005 * screenWidth
                              : 0.05 * screenWidth,
                        ),
                        Text(
                          "Log Out".trr,
                          style: TextConstants.headingTextStyle4.copyWith(
                            fontSize: 0.013 * screenWidth,
                            color: Bw.deepBlue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 45.0, top: 5),
                  child: Text(
                    "${"Version No.".trr} : 1.0.17",
                    style: TextConstants.headingTextStyle4.copyWith(
                      fontSize: 10,
                      color: Bw.deepBlue,
                    ),
                  ),
                ),
              ],
              // color: AppColors.white,
            ),
          ),
        ));
  }
}
