import 'dart:io';
import 'package:camera/camera.dart';
import 'package:fabioo/component/camera/camera_module.dart';
import 'package:fabioo/pages/inspectorpage/inspection_controller.dart';
import 'package:fabioo/pages/tabpages/basic/basic.dart';
import 'package:fabioo/pages/tabpages/basic/updated_basic_information_data.dart';
import 'package:fabioo/services/apiCalls.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:localstorage/localstorage.dart';
import '../../../component/camera/camera.dart';
import '../../../component/camera/videoplayback.dart';
import '../../../model/inspections_model.dart';
import '../../../theme/color.dart';

class Fascade extends StatefulWidget {
  Fascade({
    super.key,
  });

  @override
  State<Fascade> createState() => _FascadeState();
}

class _FascadeState extends State<Fascade> {
  final BasicInformationController basicInfo = Get.find<BasicInformationController>();
  final TextEditingController descriptionsController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  Map basicInfooo = {};

  final descFormKey = GlobalKey<FormState>();

  BasicInformation basicInformation = BasicInformation();


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    basicInfooo.addAll({'metertype': 'Fascade'});
    debugPrint('123 ${Constants.myLocalDB.get('basicinformation')}');
    if(Constants.myLocalDB.get('basicinformation') != null && Constants.myLocalDB.get('basicinformation').isNotEmpty) {
      descriptionController = TextEditingController(text: Constants.myLocalDB.get('basicinformation')[0]['description']);
    }
    // if (basicInfo.updatedFascade != null && basicInfo.updatedFascade!.description != null){
    //   descriptionsController.text = basicInfo.updatedFascade!.description!;
    // }

   // basicInfo.fatchToLocalStorage('${basicInfo.updatedFascade?.sId}');
    // print('@@savedata${basicInfo.fatchToLocalStorage('${basicInfo.updatedFascade?.sId}')}');
  //  basicInfo.upd();

  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    basicInfo.saveToLocalStorage('${basicInfo.updatedFascade?.sId}');
    descriptionsController.dispose();
    // basicInfo.upd();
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
              padding: EdgeInsets.only(
                left: 0.01 * screenWidth,
              ),
              child: Row(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.3 * screenWidth
                        : 0.05 * screenWidth,
                    height: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.06 * screenHeight
                        : 0.05 * screenHeight,
                    child: Text(
                      "Description",
                      style: TextConstants.subheadingTextStyle3.copyWith(
                        fontSize: 12,
                      ),

                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Row(
                children: [
                  Container(
                    width: 477,
                    height: 73,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        3,
                      ),
                      border: Border.all(
                        color: AppColors.divider,
                      ),
                    ),
                    child: TextFormField(
                      maxLines: 4,
                      minLines: 3,
                      controller: descriptionController,
                      onChanged: (s){
                        basicInformation.description = s;
                        basicInfooo.addAll({'description': descriptionController.text});

                        List items = Constants.myLocalDB.get('basicinformation');
                        bool found = false;
                        for(var item in items) {
                          if(item['metertype'] == 'Fascade') {
                            int index = items.indexOf(item);
                            Constants.myLocalDB.get('basicinformation')[index]['description'] = s;
                            found = true;
                            break;
                          }
                        }
                        if(!found) {
                          Constants.myLocalDB.get('basicinformation').add(basicInfooo);
                        }
                        debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
                        // if (basicInfo.updatedFascade == null){
                        //   basicInfo.setUpdatedFascade(Basicinformation(
                        //     metertype: 'Fascade',
                        //     description: s,
                        //   ));
                        // }else {
                        //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
                        // }
                      },
                      decoration: InputDecoration(
                        hintText: 'Write Your Text',
                        hintStyle: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: AppColors.text.withOpacity(
                            0.3,
                          ),
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.only(
                          left: 10,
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
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Container(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.700 * screenWidth
                    : 0.05 * screenWidth,
                child: const CameraModule(
                  tabName: 'Basics',
                  sideTabName: 'Fascade',
                ),
              ),
            ),

            // GetBuilder<BasicInformationController>(
            //     builder: (bic) {
            //       //descriptionsController.text = bic.updatedFascade?.description??'';
            //       return
            //         Column(
            //           children: [
            //             Padding(
            //               padding: const EdgeInsets.only(left: 15),
            //               child: Row(
            //                 children: [
            //                   Container(
            //                     width: 477,
            //                     height: 73,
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
            //                       controller: descriptionController,
            //                       onChanged: (s){
            //                         basicinformation.description = s;
            //                         basicInfooo.addAll({'description': descriptionController.text});
            //
            //                         List items = Constants.myLocalDB.get('basicinformation');
            //                         bool found = false;
            //                         for(var item in items) {
            //                           if(item['metertype'] == 'Fascade') {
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
            //             Padding(
            //               padding: const EdgeInsets.only(left: 15),
            //               child: Container(
            //                 width: MediaQuery.of(context).size.shortestSide < 600
            //                     ? 0.700 * screenWidth
            //                     : 0.05 * screenWidth,
            //                 child: const CameraModule(
            //                   tabName: 'Basics',
            //                   sideTabName: 'Fascade',
            //                 ),
            //               ),
            //             ),
            //
            //
            //
            //
            //             // GridView.builder(
            //             //   itemCount: 1 + (basicInfo.updatedFascade?.basicPhotos?.length??00),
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
            //             //                         if (basicInfo.updatedFascade == null) {
            //             //                           basicInfo.setUpdatedFascade(Basicinformation(metertype: 'Fascade'));
            //             //                         }
            //             //                         if(basicInfo.updatedFascade!.basicPhotos == null){
            //             //                           basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(basicPhotos: <String>[]));
            //             //                         }
            //             //                         basicInfo.setUpdatedFascade(basicInfo.updatedFascade?.copyWith(basicPhotos: List.from([...?basicInfo.updatedFascade?.basicPhotos,uploadFile['file']])));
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
            //             //     print('BASIC PHOTOS LENGTH: ${(basicInfo.updatedFascade?.basicPhotos?.length??0)} ${basicInfo.updatedFascade?.basicPhotos}');
            //             //
            //             //     if (basicInfo.updatedFascade != null &&
            //             //         basicInfo.updatedFascade!.basicPhotos != null &&
            //             //         basicInfo.updatedFascade!.basicPhotos!.isNotEmpty) {
            //             //       if (basicInfo.updatedFascade!.basicPhotos![index-1].endsWith('.mp4')){
            //             //         return GestureDetector(
            //             //           onTap: () {
            //             //             Navigator.push(
            //             //               context,
            //             //               MaterialPageRoute(
            //             //                 builder: (context) => VideoPlayerWidget(
            //             //                   videoPath: basicInfo.updatedFascade!.basicPhotos![index - 1],
            //             //                 ),
            //             //               ),
            //             //             );
            //             //           },
            //             //           child: Stack(
            //             //             alignment: Alignment.center,
            //             //             children: [
            //             //               VideoPlayerWidget(
            //             //                 videoPath: basicInfo.updatedFascade!.basicPhotos![index - 1],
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
            //             //           basicInfo.updatedFascade!.basicPhotos![index-1],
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
            // SizedBox(
            //   height: MediaQuery.of(context).viewInsets.bottom,
            // ),
          ],
        ),
      ),
    );

  }


  // Future<void> fetchData() async {
  //   var data = await storage.getItem('facade_data');
  //   if (data != null) {
  //     // Data retrieval successful, do something with the data
  //     print('Retrieved data: $data');
  //   } else {
  //     // Data not found or an error occurred
  //     print('No data found in storage or an error occurred.');
  //   }
  // }
  //
  // // Retrieve the stored data
  // void retrieveStoredData() {
  //   var storedData = storage.getItem('updatedFacadeData');
  //   if (storedData != null) {
  //     // Use the retrieved data as needed
  //     print("srorageDate ${storedData}");
  //     // Example: Update the UI using setState
  //     setState(() {
  //       updatedFacadeData = storedData;
  //     });
  //   }
  // }

  // updateDetails(){
  //   if(descFormKey.currentState!.validate()){
  //
  //     inspectionController.updateInspectionsAllDetails(
  //       context,
  //       widget.id,
  //       updatedFacadeData
  //     );
  //   }
  // }
}
