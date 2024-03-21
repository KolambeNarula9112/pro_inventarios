import 'dart:io';
import 'package:camera/camera.dart';
import 'package:fabioo/pages/inspectorpage/inspection_controller.dart';
import 'package:fabioo/services/apiCalls.dart';
import 'package:fabioo/theme/theme.dart';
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
    this.facadelist,
    required this.id
  });
  Basicinformation? facadelist;
  final String id;
  @override
  State<Fascade> createState() => _FascadeState();
}

class _FascadeState extends State<Fascade> {
  // controller
  final InspectorController inspectionController = InspectorController();
  final LocalStorage storage = LocalStorage('my_data');

  final descFormKey = GlobalKey<FormState>();

  Map<String,dynamic> updatedFacadeData = {};

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  // retrieveStoredData();

    // storage.ready.then((_) {
    //   // Storage is ready to be used
    //
    //
    // });

    updatedFacadeData = widget.facadelist?.toJson()??{};
    if (widget.facadelist == null){
      if (!updatedFacadeData.containsKey('metertype')){
        updatedFacadeData['metertype'] = 'Fascade';
        // updatedFacadeData['reading1'] = '';
        // updatedFacadeData['reading2'] = '';
        updatedFacadeData['description'] = '';
        updatedFacadeData['basic_photos'] = <String>[];
      }
      if (!updatedFacadeData.containsKey('basic_photos')){
        updatedFacadeData['basic_photos'] = <String>[];
      }

    }

   // fetchData();
    // updatedFacadeData = {'metertype' : 'Facade'};
    if(widget.facadelist !=null){
      inspectionController.fadeDescriptionsController.text =  updatedFacadeData['description'] ?? widget.facadelist!.reading1.toString() ;
      // if(widget.facadelist?.basicPhotos != null && widget.facadelist!.basicPhotos! .isNotEmpty){
      //   for(String bp in widget.facadelist!.basicPhotos!){
      //     bip.add(BasicInfoPhoto(id: widget.facadelist!.sId!, url: bp ));
      //   }
      // }
    }
    else{
      inspectionController.fadeDescriptionsController;
    }
    // for (Basicinformation bi in widget.facadelist.basicPhotos){
    //   if (bi.basicPhotos != null && bi.basicPhotos!.isNotEmpty){
    //     for(String bp in bi.basicPhotos!){
    //       bip.add(BasicInfoPhoto(id: bi.sId!, url: bp ));
    //     }
    //   }
    // }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    print('FACADE DATA UPDATED');
    print(updatedFacadeData);
    // Save updatedFacadeData to local storage
    storage.setItem('updatedFacadeData', updatedFacadeData);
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
                      // style: TextStyle(
                      //   fontSize: 12,
                      //   fontWeight: FontWeight.w600,
                      //   color: AppColors.text,
                      // ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 0.01 * screenWidth),
              child: Row(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.59 * screenWidth
                        : 0.05 * screenWidth,
                    height: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.15 * screenHeight
                        : 0.05 * screenHeight,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        3,
                      ),
                      border: Border.all(
                        color: AppColors.divider,
                      ),
                    ),
                    child: Form(
                      key: descFormKey,
                      child: TextFormField(
                        maxLines: 4,
                        minLines: 3,
                        controller: inspectionController.fadeDescriptionsController,
                        onChanged: (s){
                          updatedFacadeData['description'] = s;
                        },
                        decoration: InputDecoration(
                          hintText: 'Write Your Text',
                          hintStyle: TextConstants.subheadingTextStyle1.copyWith(
                            fontSize: 10,
                            color: AppColors.text.withOpacity(0.3,),
                          ),
                          border: InputBorder.none,
                          contentPadding:  EdgeInsets.only(left: 0.01 *screenWidth,),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter Descriptions';
                          }
                          return null;
                        },
                      ),
                    )

                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            // InkWell(
            //   onTap: (){
            //     //updateDetails();
            //
            //   },
            //   child: Container(
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.all(Radius.circular(10)),
            //       color: Colors.grey
            //     ),
            //     child: Padding(
            //       padding: const EdgeInsets.all(8.0),
            //       child: Text('Update',
            //         style: TextStyle(fontSize: 15,fontWeight: FontWeight.w600,color: Colors.black),),
            //     ),
            //   ),
            // ),
            // ElevatedButton(
            //   onPressed: () {
            //     updateDetails();
            //   },
            //   child: Text(updatedFacadeData['description'] ?? 'No description available',),
            // ),
            const SizedBox(
              height: 5,
            ),
            GridView.builder(
              itemCount: updatedFacadeData['basic_photos'].length + 1,
              shrinkWrap: true,
              padding: const EdgeInsets.all(5),
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 5.0,
                  mainAxisSpacing: 5.0,
              ),
              itemBuilder: (BuildContext context, int index){
                if (index == 0) {
                  return GestureDetector(
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CameraPage(
                            onCapture: (XFile? capturedImage, XFile? capturedVideo)async {
                              if (capturedImage != null) {
                                APICalls apiCalls = APICalls(path: 'upload-file', file: File(capturedImage.path));
                                await apiCalls.multipartPostData(multipartBody: {'file' : capturedImage.name}).then((uploadFile) {
                                  if (uploadFile.containsKey('status') && uploadFile['status'] == 'success'){
                                    setState(() {
                                      updatedFacadeData['basic_photos'].add(uploadFile['file']);
                                    });
                                  }
                                });
                              }
                            },
                          ),
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        const Text(
                          "Photos",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        Container(
                          height: 85,
                          width: 112,
                          decoration: BoxDecoration(
                            color: AppColors.imagebox,
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Image.asset(
                            "assets/camera.png",
                          ),
                        ),
                      ],
                    ),
                  );
                }
                print('BASIC PHOTOS LENGTH: ${(widget.facadelist?.basicPhotos?.length??0)}');

                if (updatedFacadeData['basic_photos'][index-1].endsWith('.mp4')){
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => VideoPlayerWidget(
                            videoPath: updatedFacadeData['basic_photos'][index - 1],
                          ),
                        ),
                      );
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        VideoPlayerWidget(
                          videoPath: updatedFacadeData['basic_photos'][index - 1],
                        ),
                        const Center(
                          child: Icon(
                            Icons.play_arrow,
                            size: 50,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  );
                }
                if (!updatedFacadeData['basic_photos'][index-1].endsWith('.mp4')){
                  return Container(
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.black)
                    ),
                    child: Image.network(
                      updatedFacadeData['basic_photos'][index-1],
                    ),
                  );
                }

                return Container(color: Colors.red, child: Text(index.toString()),);

              },
            ),


    // Padding(
    //           padding:  EdgeInsets.only(left: 0.01 * screenWidth),
    //           child: CameraModule(),
    //           // child: CameraModule(
    //           //   selectedImages: selectedImages,
    //           //   selectedImageIndex: selectedImageIndex,
    //           //   onImageCaptured: (File? imageFile) {
    //           //     setState(() {
    //           //       if (imageFile != null && selectedImageIndex < 7) {
    //           //         selectedImages[selectedImageIndex] = imageFile;
    //           //         selectedImageIndex++;
    //           //       }
    //           //     });
    //           //   },
    //           // ),
    //         ),
    //         const SizedBox(
    //           height: 10,
    //         ),
    //
    //         Row(
    //           children: [
    //             for (int i = 3; i < 7; i++)
    //               Container(
    //                 height: 85,
    //                 width: 102,
    //                 margin: const EdgeInsets.only(right: 15),
    //                 child: selectedImages[i] != null
    //                     ? Image.file(selectedImages[i]!)
    //                     : null,
    //               ),
    //           ],
    //         ),
          ],
        ),
      ),
    );

  }


  updateDetails() {
    if (descFormKey.currentState!.validate()) {
      // Update the data
      updatedFacadeData['last_updated'] = DateTime.now().toString();

      // Store the updated data in local storage
      storage.setItem('facade_data', updatedFacadeData);

      // Optionally, you can also print a message indicating that the data was updated
      print('Facade data updated and stored.');
    }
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
