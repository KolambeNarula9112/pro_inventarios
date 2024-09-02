import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/pages/tabPages/basic/updated_basic_information_data.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fabioo/component/camera/camera_module.dart';
import 'package:fabioo/theme/color.dart';

import '../../../clean_architecture/core/utils/full_screen_keyboard.dart';

class Garage extends StatefulWidget {
  // Basicinformation? garageList;
  final String id;

  Garage({super.key, required this.id});

  @override
  State<Garage> createState() => _GarageState();
}

class _GarageState extends State<Garage> {
  final BasicInformationController basicInfo =
      Get.find<BasicInformationController>();
  TextEditingController descriptionsController = TextEditingController();

  // store data in hive
  Map basicInfooo = {};
  BasicInformation basicInformation = BasicInformation();
  bool found = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    debugPrint(
        'changeData: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
    if (Constants.inspection.basicInformation != null) {
      for (BasicInformation ele
          in (Constants.inspection.basicInformation ?? [])) {
        if (ele.metertype == 'Garage') {
          descriptionsController.text = ele.description ?? '';
          basicInformation = ele;
          found = true;
          break;
        }
      }
    }
    if (!found) {
      basicInformation.metertype = 'Garage';
    }

    // basicInfooo.addAll({'metertype': 'Garage'});
    // debugPrint('123 ${Constants.myLocalDB.get('basicinformation')}');
    //
    // List items = Constants.myLocalDB.get('basicinformation');
    // bool found = false;
    // for(var item in items) {
    //   if(item['metertype'] == 'Garage') {
    //     int index = items.indexOf(item);
    //     descriptionsController = TextEditingController(text: Constants.myLocalDB.get('basicinformation')[index]['description']);
    //     found = true;
    //     break;
    //   }
    // }
    // if(!found) {
    //   descriptionsController = TextEditingController();
    // }

    // if (basicInfo.updatedGarage != null && basicInfo.updatedGarage!.description != null){
    //   descriptionsController.text = basicInfo.updatedGarage!.description!;
    // }

    basicInfo.fatchToLocalStorage('${basicInfo.updatedGarage?.sId}');
    // print('@@savedata${basicInfo.fatchToLocalStorage('${basicInfo.updatedGarage?.sId}')}');
    //  basicInfo.upd();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    basicInfo.saveToLocalStorage('${basicInfo.updatedGarage?.sId}');
    descriptionsController.dispose();
    //basicInfo.upd();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 0.01 * screenWidth),
              child: Row(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.3 * screenWidth
                        : 0.05 * screenWidth,
                    height: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.06 * screenHeight
                        : 0.05 * screenHeight,
                    child: const Text(
                      "Description",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 0.01 * screenWidth),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          3,
                        ),
                        border: Border.all(
                          color: AppColors.divider,
                        ),
                      ),
                      child: TextFormField(
                        keyboardType: TextInputType.multiline,
                        maxLines: 4,
                        minLines: 3,
                        controller: descriptionsController,
                        showCursor: true,
                        readOnly: true,
                        onTap: () {
                          fullScreenKeyboard(
                              context, descriptionsController.text, (text) {
                            descriptionsController.text = text;
                            basicInformation.description = text;
                            Constants.inspection.basicInformation ?? [];
                            bool found = false;
                            for (BasicInformation item
                                in Constants.inspection.basicInformation ??
                                    []) {
                              if (item.metertype == 'Garage') {
                                item.description = text;
                                found = true;
                              }
                            }
                            if (!found) {
                              Constants.inspection.basicInformation
                                  ?.add(basicInformation);
                            }
                            Constants.myLocalDB.put(
                                Constants.currentInspectionId,
                                (Constants.inspection.toJson()));
                          });
                        },
                        // onChanged: (s) {
                        //
                        //   debugPrint(
                        //       '@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                        // },
                        // onChanged: (s){
                        //   basicinformation.description = s;
                        //   basicInfooo.addAll({'description': descriptionsController.text});
                        //
                        //   List items = Constants.myLocalDB.get('basicinformation');
                        //   bool found = false;
                        //   for(var item in items) {
                        //     if(item['metertype'] == 'Garage') {
                        //       int index = items.indexOf(item);
                        //       Constants.myLocalDB.get('basicinformation')[index]['description'] = s;
                        //       found = true;
                        //       break;
                        //     }
                        //   }
                        //   if(!found) {
                        //     Constants.myLocalDB.get('basicinformation').add(basicInfooo);
                        //   }
                        //   debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
                        //   // if (basicInfo.updatedFascade == null){
                        //   //   basicInfo.setUpdatedFascade(Basicinformation(
                        //   //     metertype: 'Fascade',
                        //   //     description: s,
                        //   //   ));
                        //   // }else {
                        //   //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
                        //   // }
                        // },
                        decoration: InputDecoration(
                          hintText: 'Write Your Text'.trr,
                          hintStyle: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: AppColors.text.withOpacity(
                              0.3,
                            ),
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.only(
                            left: 0.01 * screenWidth,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              children: [
                SizedBox(width: 0.01 * screenWidth),
                Expanded(
                  child: SizedBox(
                    //width: 0.55 * screenWidth,
                    child: CameraModule(
                      tabName: 'Basics',
                      sideTabName: 'Garage',
                      parentWidth: 0.55 * screenWidth,
                      gridSize: 5,
                    ),
                  ),
                ),
              ],
            ),

            // GetBuilder<BasicInformationController>(
            //     builder: (bic) {
            //     //  descriptionsController.text = bic.updatedGarage?.description??'';
            //       return
            //         Column(
            //           children: [
            //             Padding(
            //               padding: EdgeInsets.only(left: 0.01 * screenWidth),
            //               child: Row(
            //                 children: [
            //                   Container(
            //                     width: MediaQuery.of(context).size.shortestSide < 600
            //                         ? 0.59 * screenWidth
            //                         : 0.05 * screenWidth,
            //                     decoration: BoxDecoration(
            //                       borderRadius: BorderRadius.circular(
            //                         3,
            //                       ),
            //                       border: Border.all(
            //                         color: AppColors.divider,
            //                       ),
            //                     ),
            //                     child: TextFormField(
            //                       maxLines: 4,
            //                       minLines: 3,
            //                       controller: descriptionsController,
            //                       // onChanged: (s){
            //                       //   if (basicInfo.updatedGarage == null){
            //                       //     basicInfo.setUpdatedGarage(Basicinformation(
            //                       //       metertype: 'Garage',
            //                       //       description: s,
            //                       //     ));
            //                       //   }else {
            //                       //     basicInfo.setUpdatedGarage(basicInfo.updatedGarage!.copyWith(description: s));
            //                       //   }
            //                       // },
            //                       onChanged: (s){
            //                         basicinformation.description = s;
            //                         basicInfooo.addAll({'description': descriptionsController.text});
            //
            //                         List items = Constants.myLocalDB.get('basicinformation');
            //                         bool found = false;
            //                         for(var item in items) {
            //                           if(item['metertype'] == 'Garage') {
            //                             int index = items.indexOf(item);
            //                             Constants.myLocalDB.get('basicinformation')[index]['description'] = s;
            //                             found = true;
            //                             break;
            //                           }
            //                         }
            //                         if(!found) {
            //                           Constants.myLocalDB.get('basicinformation').add(basicInfooo);
            //                         }
            //                         debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
            //                         // if (basicInfo.updatedFascade == null){
            //                         //   basicInfo.setUpdatedFascade(Basicinformation(
            //                         //     metertype: 'Fascade',
            //                         //     description: s,
            //                         //   ));
            //                         // }else {
            //                         //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
            //                         // }
            //                       },
            //                       decoration: InputDecoration(
            //                         hintText: 'Write Your Text',
            //                         hintStyle: TextStyle(
            //                           fontSize: 10,
            //                           fontWeight: FontWeight.w400,
            //                           color: AppColors.text.withOpacity(
            //                             0.3,
            //                           ),
            //                         ),
            //                         border: InputBorder.none,
            //                         contentPadding: const EdgeInsets.only(
            //                           left: 10,
            //                         ),
            //                       ),
            //                     ),
            //                   ),
            //                 ],
            //               ),
            //             ),
            //             const SizedBox(
            //               height: 15,
            //             ),
            //
            //             Padding(
            //               padding: const EdgeInsets.only(left: 15),
            //               child: Container(
            //                 width: MediaQuery.of(context).size.shortestSide < 600
            //                     ? 0.700 * screenWidth
            //                     : 0.05 * screenWidth,
            //                 child: const CameraModule(
            //                   tabName: 'Basics',
            //                   sideTabName: 'Garage',
            //                 ),
            //               ),
            //             ),
            //
            //
            //
            //             // GridView.builder(
            //             //   itemCount: 1 + (basicInfo.updatedGarage?.basicPhotos?.length??00),
            //             //   shrinkWrap: true,
            //             //   padding: const EdgeInsets.all(5),
            //             //   physics: const NeverScrollableScrollPhysics(),
            //             //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            //             //     crossAxisCount: 4,
            //             //     crossAxisSpacing: 5.0,
            //             //     mainAxisSpacing: 5.0,
            //             //   ),
            //             //   itemBuilder: (BuildContext context, int index){
            //             //     if (index == 0) {
            //             //       return GestureDetector(
            //             //         onTap: () async {
            //             //           await Navigator.push(
            //             //             context,
            //             //             MaterialPageRoute(
            //             //               builder: (context) => CameraPage(
            //             //                 onCapture: (XFile? capturedImage, XFile? capturedVideo)async {
            //             //                   if (capturedImage != null) {
            //             //                     APICalls apiCalls = APICalls(path: 'upload-file', file: File(capturedImage.path));
            //             //                     await apiCalls.multipartPostData(multipartBody: {'file' : capturedImage.name}).then((uploadFile) {
            //             //                       if (uploadFile.containsKey('status') && uploadFile['status'] == 'success'){
            //             //                         if (basicInfo.updatedGarage == null) {
            //             //                           basicInfo.setUpdatedGarage(Basicinformation(metertype: 'Garage'));
            //             //                         }
            //             //                         if(basicInfo.updatedGarage!.basicPhotos == null){
            //             //                           basicInfo.setUpdatedGarage(basicInfo.updatedGarage!.copyWith(basicPhotos: <String>[]));
            //             //                         }
            //             //                         basicInfo.setUpdatedGarage(basicInfo.updatedGarage?.copyWith(basicPhotos: List.from([...?basicInfo.updatedGarage?.basicPhotos,uploadFile['file']])));
            //             //                         basicInfo.upd();
            //             //                       }
            //             //                     });
            //             //                   }
            //             //                 },
            //             //               ),
            //             //             ),
            //             //           );
            //             //         },
            //             //         child: Column(
            //             //           children: [
            //             //             const Text(
            //             //               "Photos",
            //             //               style: TextStyle(
            //             //                 fontSize: 12,
            //             //                 fontWeight: FontWeight.w600,
            //             //                 color: Colors.black,
            //             //               ),
            //             //             ),
            //             //             Container(
            //             //               height: 85,
            //             //               width: 112,
            //             //               decoration: BoxDecoration(
            //             //                 color: AppColors.imagebox,
            //             //                 borderRadius: BorderRadius.circular(3),
            //             //               ),
            //             //               child: Image.asset(
            //             //                 "assets/camera.png",
            //             //               ),
            //             //             ),
            //             //           ],
            //             //         ),
            //             //       );
            //             //     }
            //             //     print('BASIC PHOTOS LENGTH: ${(basicInfo.updatedGarage?.basicPhotos?.length??0)} ${basicInfo.updatedGarage?.basicPhotos}');
            //             //
            //             //     if (basicInfo.updatedGarage != null &&
            //             //         basicInfo.updatedGarage!.basicPhotos != null &&
            //             //         basicInfo.updatedGarage!.basicPhotos!.isNotEmpty) {
            //             //       if (basicInfo.updatedGarage!.basicPhotos![index-1].endsWith('.mp4')){
            //             //         return GestureDetector(
            //             //           onTap: () {
            //             //             Navigator.push(
            //             //               context,
            //             //               MaterialPageRoute(
            //             //                 builder: (context) => VideoPlayerWidget(
            //             //                   videoPath: basicInfo.updatedGarage!.basicPhotos![index - 1],
            //             //                 ),
            //             //               ),
            //             //             );
            //             //           },
            //             //           child: Stack(
            //             //             alignment: Alignment.center,
            //             //             children: [
            //             //               VideoPlayerWidget(
            //             //                 videoPath: basicInfo.updatedGarage!.basicPhotos![index - 1],
            //             //               ),
            //             //               const Center(
            //             //                 child: Icon(
            //             //                   Icons.play_arrow,
            //             //                   size: 50,
            //             //                   color: Colors.white,
            //             //                 ),
            //             //               ),
            //             //             ],
            //             //           ),
            //             //         );
            //             //       }
            //             //       return Container(
            //             //         padding: const EdgeInsets.all(8.0),
            //             //         decoration: BoxDecoration(
            //             //             border: Border.all(color: Colors.black)
            //             //         ),
            //             //         child:
            //             //         // Container(color: Colors.green,)
            //             //
            //             //         Image.network(
            //             //           basicInfo.updatedGarage!.basicPhotos![index-1],
            //             //         ),
            //             //       );
            //             //     }
            //             //     return Container(color: Colors.red, child: Text(index.toString()),);
            //             //   },
            //             // ),
            //           ],
            //         );
            //     }
            // ),

            // GridView.builder(
            //   itemCount: updatedGarageData['basic_photos'].length + 1,
            //   shrinkWrap: true,
            //   padding: const EdgeInsets.all(5),
            //   physics: const NeverScrollableScrollPhysics(),
            //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            //     crossAxisCount: 4,
            //     crossAxisSpacing: 5.0,
            //     mainAxisSpacing: 5.0,
            //   ),
            //   itemBuilder: (BuildContext context, int index){
            //     if (index == 0) {
            //       return GestureDetector(
            //         onTap: () async {
            //           await Navigator.push(
            //             context,
            //             MaterialPageRoute(
            //               builder: (context) => CameraPage(
            //                 onCapture: (XFile? capturedImage, XFile? capturedVideo)async {
            //                   if (capturedImage != null) {
            //                     APICalls apiCalls = APICalls(path: 'upload-file', file: File(capturedImage.path));
            //                     await apiCalls.multipartPostData(multipartBody: {'file' : capturedImage.name}).then((uploadFile) {
            //                       if (uploadFile.containsKey('status') && uploadFile['status'] == 'success'){
            //                         setState(() {
            //                           updatedGarageData['basic_photos'].add(uploadFile['file']);
            //                         });
            //                       }
            //                     });
            //                   }
            //                 },
            //               ),
            //             ),
            //           );
            //         },
            //         child: Column(
            //           children: [
            //             const Text(
            //               "Photos",
            //               style: TextStyle(
            //                 fontSize: 12,
            //                 fontWeight: FontWeight.w600,
            //                 color: Colors.black,
            //               ),
            //             ),
            //             Container(
            //               height: 85,
            //               width: 112,
            //               decoration: BoxDecoration(
            //                 color: AppColors.imagebox,
            //                 borderRadius: BorderRadius.circular(3),
            //               ),
            //               child: Image.asset(
            //                 "assets/camera.png",
            //               ),
            //             ),
            //           ],
            //         ),
            //       );
            //     }
            //
            //     if (updatedGarageData['basic_photos'][index-1].endsWith('.mp4')){
            //       return GestureDetector(
            //         onTap: () {
            //           Navigator.push(
            //             context,
            //             MaterialPageRoute(
            //               builder: (context) => VideoPlayerWidget(
            //                 videoPath: updatedGarageData['basic_photos'][index - 1],
            //               ),
            //             ),
            //           );
            //         },
            //         child: Stack(
            //           alignment: Alignment.center,
            //           children: [
            //             VideoPlayerWidget(
            //               videoPath: updatedGarageData['basic_photos'][index - 1],
            //             ),
            //             const Center(
            //               child: Icon(
            //                 Icons.play_arrow,
            //                 size: 50,
            //                 color: Colors.white,
            //               ),
            //             ),
            //           ],
            //         ),
            //       );
            //     }
            //     if (!updatedGarageData['basic_photos'][index-1].endsWith('.mp4')){
            //       return Container(
            //         padding: const EdgeInsets.all(8.0),
            //         decoration: BoxDecoration(
            //             border: Border.all(color: Colors.black)
            //         ),
            //         child: Image.network(
            //           updatedGarageData['basic_photos'][index-1],
            //         ),
            //       );
            //     }
            //
            //     return Container(color: Colors.red, child: Text(index.toString()),);
            //
            //   },
            // ),

            // Padding(
            //   padding: const EdgeInsets.only(left: 15),
            //   child: CameraModule(),
            //   // child: CameraModule(
            //   //   selectedImages: selectedImages,
            //   //   selectedImageIndex: selectedImageIndex,
            //   //   onImageCaptured: (File? imageFile) {
            //   //     setState(() {
            //   //       if (imageFile != null && selectedImageIndex < 7) {
            //   //         selectedImages[selectedImageIndex] = imageFile;
            //   //         selectedImageIndex++;
            //   //       }
            //   //     });
            //   //   },
            //   // ),
            // ),
            // const SizedBox(
            //   height: 10,
            // ),
            // Row(
            //   children: [
            //     for (int i = 3; i < 7; i++)
            //       Container(
            //         height: 85,
            //         width: 102,
            //         margin: const EdgeInsets.only(right: 15),
            //         child: selectedImages[i] != null
            //             ? Image.file(selectedImages[i]!)
            //             : null,
            //       ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
