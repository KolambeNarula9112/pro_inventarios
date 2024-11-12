import 'dart:io';
import 'dart:convert';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/pages/settings/settings_controller.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/colors.dart';
import 'package:fabioo/widgets/common_drawer.dart';
import 'package:fabioo/widgets/tags.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/countries.dart';

import '../../clean_architecture/features/translation/app_translations.dart';
import '../../clean_architecture/features/translation/translation_provider.dart';
//import 'package:path/path.dart' as Path;

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _Settings();
}

class _Settings extends State<Settings> {
  final SettingsController settingsController = Get.find();
  final _detailsFormKey = GlobalKey<FormState>();
  TextEditingController fNController = TextEditingController();
  TextEditingController lNController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController photoController = TextEditingController();

  TextEditingController usernameController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController neighborhoodController = TextEditingController();
  TextEditingController complementController = TextEditingController();
  TextEditingController zipcodeController = TextEditingController();
  TextEditingController streetController = TextEditingController();

  Country country = countries.firstWhere((element) => element.code == 'IN');

  final List<String> statusList = [
    'Active',
    'Non Active',
  ];
  final List<String> userList = [
    'Active',
    'Non Active',
  ];
  String? selectedStateValue, selectedUserTypeValue, selectedLanguage;
  bool stateIsEmpty = false;

  File? image;
  List imageFileList = [];
  String? base64Image;
  String proofTitle = 'Upload your Photo';

  Future pickImage(source, setState) async {
    try {
      var image1 = await ImagePicker().pickImage(source: source);
      if (image1 == null) return;
      final imageTemp = File(image1.path);
      List<int> imageBytes = imageTemp.readAsBytesSync();
      base64Image = base64Encode(imageBytes);
      List? path;

      setState(() {
        image = imageTemp;
        path = image!.path.split('/');
        proofTitle = path![path!.length - 1].toString();
        imageFileList.add(File(image!.path));
      });
    } on PlatformException catch (e) {
      debugPrint('Failed to pick image: $e');
    }
  }

  @override
  void initState() {
    selectedLanguage = Constants.myLocalDB.get(Constants.languageSelected) ??
        Constants.defaultLanguage;
    if (settingsController.userProfile != null) {
      fNController.text = settingsController.userProfile!.fname ?? '';
      lNController.text = settingsController.userProfile!.lname ?? '';
      photoController.text =
          '${Constants.proInventariosUploadsBaseAPI}${settingsController.userProfile!.profilepic}';
      usernameController.text = settingsController.userProfile!.username ?? '';
      cityController.text = settingsController.userProfile!.city ?? '';
      stateController.text = settingsController.userProfile!.state ?? '';
      neighborhoodController.text =
          settingsController.userProfile!.neighborhood ?? '';
      complementController.text =
          settingsController.userProfile!.complement ?? '';
      zipcodeController.text = settingsController.userProfile!.zipcode ?? '';
      streetController.text = settingsController.userProfile!.street ?? '';
      Debug("proto_url",
          [photoController.text, settingsController.userProfile!.profilepic]);
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      drawer: const CommonDrawer(),
      appBar: AppBar(
        forceMaterialTransparency: true,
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
             Text(
              "Settings".trr,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
          child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 1,
            child: Column(
              children: [
                // const Text(
                //   "Profile",
                //   style: TextStyle(
                //     fontWeight: FontWeight.w400,
                //     fontSize: 12,
                //   ),
                // ),
                vGap(10),
                GestureDetector(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: const Text("Select a Image"),
                            titleTextStyle: setTextStyle(15, FontWeight.w500),
                            actionsOverflowButtonSpacing: 20,
                            actions: [
                              InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    "Cancel",
                                    style: setTextStyle(15, FontWeight.w500),
                                  ),
                                ),
                              )
                            ],
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                InkWell(
                                    onTap: () {
                                      pickImage(ImageSource.camera, setState);
                                      Navigator.pop(context);
                                    },
                                    child: Text(
                                      "Take Photo...",
                                      style: setTextStyle(15, FontWeight.w500),
                                    )),
                                const SizedBox(
                                  height: 20,
                                ),
                                InkWell(
                                  onTap: () {
                                    pickImage(ImageSource.gallery, setState);
                                    Navigator.pop(context);
                                  },
                                  child: Text(
                                    "Choose Image From Gallery",
                                    style: setTextStyle(15, FontWeight.w500),
                                  ),
                                )
                              ],
                            ),
                          );
                        });
                  },
                  child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.grey,
                      child: image != null
                          ? CircleAvatar(
                              radius: 37,
                              foregroundImage: FileImage(File(image!.path)))
                          : photoController.text.isNotEmpty
                              ? CircleAvatar(
                                  radius: 37,
                                  foregroundImage:
                                      NetworkImage(photoController.text))
                              : CircleAvatar(
                                  radius: 37,
                                  backgroundColor: Colors.grey,
                                  child: Container(
                                      padding: const EdgeInsets.all(3),
                                      decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.grey),
                                      child: const Image(
                                        image: AssetImage('assets/profile.png'),
                                        fit: BoxFit.cover,
                                      )))
                      // ((image == null && employeeData.staff?.userId?.profilePic !=null )?
                      // CircleAvatar(
                      //     radius: 52,
                      //     backgroundColor: appColorYellow,
                      //     foregroundImage: NetworkImage((employeeData.staff?.userId?.profilePic ?? ''))
                      // ):
                      // CircleAvatar(
                      //     radius: 52,
                      //     backgroundColor: Colors.white,
                      //     child: Container(
                      //         padding: const EdgeInsets.all(3),
                      //         decoration:const BoxDecoration(shape: BoxShape.circle, color: Colors.grey),
                      //         child: const Image(image: AssetImage('assets/profileIcons/upload.png'),height: 25,)
                      //     )
                      // )
                      // )
                      ),
                ),
                // vGap(10),
                // Container(
                //   padding: const EdgeInsets.only(
                //       left: 20, right: 20, top: 8, bottom: 8),
                //   decoration: BoxDecoration(
                //     borderRadius: const BorderRadius.all(Radius.circular(5)),
                //     border: Border.all(color: appColorYellow),
                //   ),
                //   child: Text(
                //     'Upload',
                //     style: setTextStyle(13, FontWeight.w400),
                //   ),
                // )
              ],
            ),
          ),
          Expanded(
            flex: 4,
            child: Form(
              key: _detailsFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'First Name'.trr,
                              style: setTextStyle(12, FontWeight.w400),
                            ),
                            vGap(5),
                            Flexible(
                              child: TextFormField(
                                controller: fNController,
                                style: setTextStyle(
                                    13, FontWeight.w400, appColorBlackLight),
                                decoration: withoutIconInputDecoration(
                                    hintText: 'First Name'.trr),
                              ),
                            ),
                            vGap(15),

                            Text(
                              'Username'.trr,
                              style: setTextStyle(12, FontWeight.w400),
                            ),
                            vGap(5),
                            Flexible(
                              child: TextFormField(
                                controller: usernameController,
                                style: setTextStyle(
                                    13, FontWeight.w400, appColorBlackLight),
                                decoration: withoutIconInputDecoration(
                                    hintText: 'Username'.trr),
                              ),
                            ),
                            vGap(15),

                            Text(
                              'City'.trr,
                              style: setTextStyle(12, FontWeight.w400),
                            ),
                            vGap(5),
                            Flexible(
                              child: TextFormField(
                                controller: cityController,
                                style: setTextStyle(
                                    13, FontWeight.w400, appColorBlackLight),
                                decoration: withoutIconInputDecoration(
                                    hintText: 'City'.trr),
                              ),
                            ),
                            vGap(15),

                            Text(
                              'Neighborhood'.trr,
                              style: setTextStyle(12, FontWeight.w400),
                            ),
                            vGap(5),
                            Flexible(
                              child: TextFormField(
                                controller: neighborhoodController,
                                style: setTextStyle(
                                    13, FontWeight.w400, appColorBlackLight),
                                decoration: withoutIconInputDecoration(
                                    hintText: 'Neighbourhood'.trr),
                              ),
                            ),
                            vGap(15),

                            Text(
                              'Zipcode'.trr,
                              style: setTextStyle(12, FontWeight.w400),
                            ),
                            vGap(5),
                            Flexible(
                              child: TextFormField(
                                controller: zipcodeController,
                                style: setTextStyle(
                                    13, FontWeight.w400, appColorBlackLight),
                                decoration: withoutIconInputDecoration(
                                    hintText: 'Zipcode'.trr),
                              ),
                            ),
                            vGap(15),


                            // Text(
                            //   'Phone No.'.trr,
                            //   style: setTextStyle(12, FontWeight.w400),
                            // ),
                            // vGap(5),
                            // Flexible(
                            //   child: IntlPhoneField(
                            //     controller: phoneNumberController,
                            //     initialCountryCode: 'IN',
                            //     dropdownIcon: Icon(
                            //       Icons.keyboard_arrow_down_rounded,
                            //       color: appColorGrey,
                            //     ),
                            //     showCountryFlag: false,
                            //     cursorColor: Colors.black,
                            //     textAlignVertical: TextAlignVertical.center,
                            //     dropdownTextStyle: setTextStyle(
                            //         13, FontWeight.w400, appColorBlackLight),
                            //     style: setTextStyle(
                            //         13, FontWeight.w400, appColorBlackLight),
                            //     disableLengthCheck: true,
                            //     autovalidateMode: AutovalidateMode.disabled,
                            //     pickerDialogStyle: PickerDialogStyle(
                            //         countryCodeStyle:
                            //             setTextStyle(13, FontWeight.w500),
                            //         countryNameStyle:
                            //             setTextStyle(13, FontWeight.w500),
                            //         padding: const EdgeInsets.symmetric(
                            //             horizontal: 20),
                            //         searchFieldPadding: const EdgeInsets.all(0),
                            //         searchFieldCursorColor: Colors.black,
                            //         listTileDivider: const Divider(
                            //           height: 0,
                            //         )),
                            //     decoration: withoutIconInputDecoration(
                            //         hintText: 'Phone Number'.trr),
                            //     onChanged: (no) {
                            //       setState(() {});
                            //     },
                            //     onCountryChanged: (cntry) {
                            //       setState(() {
                            //         if (phoneNumberController.text.length >
                            //             cntry.maxLength) {
                            //           phoneNumberController.text =
                            //               phoneNumberController.text
                            //                   .substring(0, cntry.maxLength);
                            //         }
                            //         country = cntry;
                            //       });
                            //     },
                            //   ),
                            // ),
                            // vGap(15),
                            // Text(
                            //   'Email Address'.trr,
                            //   style: setTextStyle(12, FontWeight.w400),
                            // ),
                            // vGap(5),
                            // Flexible(
                            //   child: TextFormField(
                            //     style: setTextStyle(
                            //         13, FontWeight.w400, appColorBlackLight),
                            //     controller: emailController,
                            //     decoration: withoutIconInputDecoration(
                            //         hintText: 'Email Address'.trr),
                            //   ),
                            // ),
                            // vGap(15),
                            // Text(
                            //   'Location'.trr,
                            //   style: setTextStyle(12, FontWeight.w400),
                            // ),
                            // vGap(5),
                            // Flexible(
                            //   child: TextFormField(
                            //     style: setTextStyle(
                            //         13, FontWeight.w400, appColorBlackLight),
                            //     controller: locationController,
                            //     decoration: withoutIconInputDecoration(
                            //         hintText: 'Enter Your Location'.trr),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                      hGap(20),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Last Name'.trr,
                              style: setTextStyle(12, FontWeight.w400),
                            ),
                            vGap(5),
                            Flexible(
                              child: TextFormField(
                                controller: lNController,
                                style: setTextStyle(
                                    13, FontWeight.w400, appColorBlackLight),
                                decoration: withoutIconInputDecoration(
                                    hintText: 'Last Name'.trr),
                              ),
                            ),
                            vGap(15),

                            Text(
                              'Street'.trr,
                              style: setTextStyle(12, FontWeight.w400),
                            ),
                            vGap(5),
                            Flexible(
                              child: TextFormField(
                                controller: streetController,
                                style: setTextStyle(
                                    13, FontWeight.w400, appColorBlackLight),
                                decoration: withoutIconInputDecoration(
                                    hintText: 'Street'.trr),
                              ),
                            ),
                            vGap(15),

                            Text(
                              'State'.trr,
                              style: setTextStyle(12, FontWeight.w400),
                            ),
                            vGap(5),
                            Flexible(
                              child: TextFormField(
                                controller: stateController,
                                style: setTextStyle(
                                    13, FontWeight.w400, appColorBlackLight),
                                decoration: withoutIconInputDecoration(
                                    hintText: 'State'.trr),
                              ),
                            ),
                            vGap(15),

                            Text(
                              'Complement'.trr,
                              style: setTextStyle(12, FontWeight.w400),
                            ),
                            vGap(5),
                            Flexible(
                              child: TextFormField(
                                controller: complementController,
                                style: setTextStyle(
                                    13, FontWeight.w400, appColorBlackLight),
                                decoration: withoutIconInputDecoration(
                                    hintText: 'Complement'.trr),
                              ),
                            ),
                            vGap(15),




                            // Text(
                            //   'Status'.trr,
                            //   style: setTextStyle(12, FontWeight.w400),
                            // ),
                            // vGap(5),
                            // Flexible(
                            //   child: Container(
                            //     padding:
                            //         const EdgeInsets.only(top: 2, bottom: 2),
                            //     decoration: BoxDecoration(
                            //       borderRadius: BorderRadius.circular(4),
                            //       border: Border.all(color: appColorGrey),
                            //     ),
                            //     child: DropdownButton2<String>(
                            //       underline: Container(),
                            //       isExpanded: true,
                            //       hint: Text('Status',
                            //           style: setTextStyle(
                            //               14, FontWeight.w400, appColorGrey)),
                            //       items: statusList
                            //           .map((String item) =>
                            //               DropdownMenuItem<String>(
                            //                 value: item,
                            //                 child: Text(
                            //                   item,
                            //                   style: setTextStyle(
                            //                       13,
                            //                       FontWeight.w400,
                            //                       appColorBlackLight),
                            //                   // overflow: TextOverflow.ellipsis,
                            //                 ),
                            //               ))
                            //           .toList(),
                            //       value: selectedStateValue,
                            //       onChanged: (String? value) {
                            //         setState(() {
                            //           selectedStateValue = value;
                            //         });
                            //         print(
                            //             'selectedValue ${selectedStateValue}');
                            //       },
                            //       buttonStyleData: const ButtonStyleData(
                            //         padding:
                            //             EdgeInsets.only(left: 14, right: 14),
                            //         elevation: 2,
                            //       ),
                            //       iconStyleData: const IconStyleData(
                            //         icon: Icon(
                            //           Icons.arrow_drop_down,
                            //         ),
                            //         iconSize: 25,
                            //         iconEnabledColor: Colors.grey,
                            //         iconDisabledColor: Colors.grey,
                            //       ),
                            //       dropdownStyleData: DropdownStyleData(
                            //         //padding: EdgeInsets.only(left: 30,right: 30),
                            //         maxHeight: 200,
                            //         decoration: const BoxDecoration(
                            //           color: Colors.white,
                            //         ),
                            //         scrollbarTheme: ScrollbarThemeData(
                            //           radius: const Radius.circular(40),
                            //           thickness:
                            //               MaterialStateProperty.all<double>(6),
                            //           thumbVisibility:
                            //               MaterialStateProperty.all<bool>(true),
                            //         ),
                            //       ),
                            //       menuItemStyleData: const MenuItemStyleData(
                            //         height: 40,
                            //         padding:
                            //             EdgeInsets.only(left: 14, right: 14),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            // vGap(15),
                            // Text(
                            //   'User Type'.trr,
                            //   style: setTextStyle(12, FontWeight.w400),
                            // ),
                            // vGap(5),
                            // Flexible(
                            //   child: Container(
                            //     padding:
                            //         const EdgeInsets.only(top: 2, bottom: 2),
                            //     decoration: BoxDecoration(
                            //       borderRadius: BorderRadius.circular(4),
                            //       border: Border.all(color: appColorGrey),
                            //     ),
                            //     child: DropdownButton2<String>(
                            //       underline: Container(),
                            //       isExpanded: true,
                            //       hint: Text('Status',
                            //           style: setTextStyle(
                            //               13, FontWeight.w400, appColorGrey)),
                            //       items: userList
                            //           .map((String item) =>
                            //               DropdownMenuItem<String>(
                            //                 value: item,
                            //                 child: Text(
                            //                   item,
                            //                   style: setTextStyle(
                            //                       13,
                            //                       FontWeight.w400,
                            //                       appColorBlackLight),
                            //                   // overflow: TextOverflow.ellipsis,
                            //                 ),
                            //               ))
                            //           .toList(),
                            //       value: selectedUserTypeValue,
                            //       onChanged: (String? value) {
                            //         setState(() {
                            //           selectedUserTypeValue = value;
                            //         });
                            //         print(
                            //             'selectedValue ${selectedUserTypeValue}');
                            //       },
                            //       buttonStyleData: const ButtonStyleData(
                            //         padding:
                            //             EdgeInsets.only(left: 14, right: 14),
                            //         elevation: 2,
                            //       ),
                            //       iconStyleData: const IconStyleData(
                            //         icon: Icon(
                            //           Icons.arrow_drop_down,
                            //         ),
                            //         iconSize: 25,
                            //         iconEnabledColor: Colors.grey,
                            //         iconDisabledColor: Colors.grey,
                            //       ),
                            //       dropdownStyleData: DropdownStyleData(
                            //         //padding: EdgeInsets.only(left: 30,right: 30),
                            //         maxHeight: 200,
                            //         decoration: const BoxDecoration(
                            //           color: Colors.white,
                            //         ),
                            //         scrollbarTheme: ScrollbarThemeData(
                            //           radius: const Radius.circular(40),
                            //           thickness:
                            //               MaterialStateProperty.all<double>(6),
                            //           thumbVisibility:
                            //               MaterialStateProperty.all<bool>(true),
                            //         ),
                            //       ),
                            //       menuItemStyleData: const MenuItemStyleData(
                            //         height: 40,
                            //         padding:
                            //             EdgeInsets.only(left: 14, right: 14),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            // vGap(15),



                            Text(
                              'Language'.trr,
                              style: setTextStyle(12, FontWeight.w400),
                            ),
                            vGap(5),
                            Flexible(
                              child: Container(
                                padding:
                                    const EdgeInsets.only(top: 1, bottom: 1),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(color: appColorGrey),
                                ),
                                child: DropdownButton2<String>(
                                  underline: Container(),
                                  isExpanded: true,
                                  hint: Text('Select Language'.trr,
                                      style: setTextStyle(
                                          13, FontWeight.w400, appColorGrey)),
                                  items: Constants.languageList
                                      .map((String item) =>
                                          DropdownMenuItem<String>(
                                            value: item,
                                            child: Text(
                                              item,
                                              style: setTextStyle(
                                                  13,
                                                  FontWeight.w400,
                                                  appColorBlackLight),
                                              // overflow: TextOverflow.ellipsis,
                                            ),
                                          ))
                                      .toList(),
                                  value: selectedLanguage,
                                  onChanged: (String? value) {
                                    setState(() {
                                      selectedLanguage = value;
                                    });
                                    print('selectedLanguage $selectedLanguage');
                                  },
                                  buttonStyleData: const ButtonStyleData(
                                    padding:
                                        EdgeInsets.only(left: 14, right: 14),
                                    elevation: 2,
                                  ),
                                  iconStyleData: const IconStyleData(
                                    icon: Icon(
                                      Icons.arrow_drop_down,
                                    ),
                                    iconSize: 25,
                                    iconEnabledColor: Colors.grey,
                                    iconDisabledColor: Colors.grey,
                                  ),
                                  dropdownStyleData: DropdownStyleData(
                                    //padding: EdgeInsets.only(left: 30,right: 30),
                                    maxHeight: 200,
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                    ),
                                    scrollbarTheme: ScrollbarThemeData(
                                      radius: const Radius.circular(40),
                                      thickness:
                                          MaterialStateProperty.all<double>(6),
                                      thumbVisibility:
                                          MaterialStateProperty.all<bool>(true),
                                    ),
                                  ),
                                  menuItemStyleData: const MenuItemStyleData(
                                    height: 40,
                                    padding:
                                        EdgeInsets.only(left: 14, right: 14),
                                  ),
                                ),
                              ),
                            ),
                            vGap(15),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // vGap(15),
                  // Text(
                  //   'Location',
                  //   style: setTextStyle(12, FontWeight.w400),
                  // ),
                  // vGap(5),
                  // TextFormField(
                  //   controller: locationController,
                  //   style:
                  //       setTextStyle(13, FontWeight.w400, appColorBlackLight),
                  //   decoration: withoutIconInputDecoration(
                  //       hintText: 'Enter Your Location'),
                  // ),
                  //
                  vGap(20),
                  Align(
                    alignment: Alignment.center,
                    child: GestureDetector(
                      onTap: () {
                        Map<String, String> data = {};

                        if (fNController.text.isNotEmpty) {
                          data['fname'] = fNController.text;
                        }
                        if (lNController.text.isNotEmpty) {
                          data['lname'] = lNController.text;
                        }
                        if (image != null) {
                          data['profilepic'] = image!.path;
                        }

                        if (selectedLanguage != null) {
                          // save selected language locally
                          Constants.myLocalDB.put(
                              Constants.languageSelected, selectedLanguage);
                          Get.updateLocale(Locale(selectedLanguage!));
                          Debug("selected_language", Get.locale);
                        }

                        settingsController.updateUserProfile(data).then((val) {
                          Get.dialog(AlertDialog(
                              content:
                              Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text("Profile updated successfully".trr,textAlign: TextAlign.center,),
                              )));
                        }).onError((error, stackTrace) {
                          Debug("profile_update_error", error);
                          Get.dialog(AlertDialog(
                              content: Text("Error updating Profile".trr)));
                        });

                        //Debug.info("Save");
                      },
                      child: Container(
                        padding: const EdgeInsets.only(
                            top: 10, bottom: 10, left: 30, right: 30),
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(5)),
                            color: Bw.lightBlue),
                        child: Text(
                          'Save'.trr,
                          style:
                              setTextStyle(18, FontWeight.w700, Bw.pureWhite),
                        ),
                      ),
                    ),
                  ),
                  vGap(15),
                ],
              ),
            ),
          ),
          hGap(30)
        ],
      )),
    );
  }
}
