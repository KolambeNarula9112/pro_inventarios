import 'dart:io';

import 'package:camera/camera.dart';
import 'package:fabioo/component/camera/camera.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
import 'package:fabioo/model/inspections_model.dart';
import 'package:fabioo/services/apiCalls.dart';
import 'package:flutter/material.dart';

import '../../../component/camera/camera_modeule.dart';
import '../../../theme/color.dart';

class Water extends StatefulWidget {
  Basicinformation? waterList;
  Water({super.key, this.waterList});

  @override
  State<Water> createState() => _WaterState();
}

class _WaterState extends State<Water> {
  //   List<File?> selectedImages = List.filled(7, null);
  // int selectedImageIndex = 0;

    final electricityFormKey = GlobalKey<FormState>();
    TextEditingController reading1Controller = TextEditingController();
    TextEditingController iDEquipmentController = TextEditingController();
    TextEditingController descriptionsController = TextEditingController();

  Map<String,dynamic> updatedWaterData = {};

    @override
  void initState() {
    // TODO: implement initState
    super.initState();
    updatedWaterData = widget.waterList?.toJson()??{};
    if (widget.waterList == null){
      if (!updatedWaterData.containsKey('metertype')){
        updatedWaterData['metertype'] = 'Water';
        updatedWaterData['reading1'] = '';
        updatedWaterData['reading2'] = '';
        updatedWaterData['description'] = '';
        updatedWaterData['basic_photos'] = <String>[];
      }
      if (!updatedWaterData.containsKey('basic_photos')){
        updatedWaterData['basic_photos'] = <String>[];
      }

    }

      // if(widget.waterList !=null){
      //   reading1Controller.text = widget.waterList!.reading1.toString();
      //   iDEquipmentController.text = widget.waterList!.re.toString();
      //   descriptionsController.text = widget.waterList!.reading1.toString();
      // }
      // else{
      //   inspectionController.fadeDescriptionsController;
      // }


  }

    @override
    void dispose() {
      // TODO: implement dispose
      super.dispose();
      print('Dispose FACADE water UPDATED');
      print(updatedWaterData);
    }



  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        body: SingleChildScrollView(
        child: Column(
          children: [
             const Row(
              children: [
                Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: 15,
                      ),
                      child: Text(
                        "Reading 1",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: 200,
                ),
                Column(
                  children: [
                    Text(
                      "ID of Equipment",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                )
              ],
            ),
             const SizedBox(
              height: 5,
            ),
            Row(
              children: [
                Column(
                  children: [
                    Padding(
                      padding:  const EdgeInsets.only(
                        left: 15,
                      ),
                      child: Container(
                        width: 200,
                        height: 30,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            3,
                          ),
                          border: Border.all(
                            color: AppColors.divider,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: TextFormField(
                            controller: reading1Controller,
                            onChanged: (s){
                              updatedWaterData['reading1'] = s;
                            },
                            decoration: InputDecoration(
                              hintText: 'Write Reading',
                              hintStyle: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text.withOpacity(
                                  0.3,
                                ),
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  width: 40,
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 15,
                      ),
                      child: Container(
                        width: 200,
                        height: 30,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            3,
                          ),
                          border: Border.all(
                            color: AppColors.divider,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: TextFormField(
                            controller: iDEquipmentController,
                            onChanged: (s){
                              updatedWaterData['reading2'] = s;
                            },
                            decoration: InputDecoration(
                              hintText: 'ID of Equipment ',
                              hintStyle: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text.withOpacity(
                                  0.3,
                                ),
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 15, top: 7),
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.divider,
                            width: 1.5,
                          ),
                        ),
                        child: const CircleAvatar(
                          backgroundColor: AppColors.container,
                          radius: 5,
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 5,
                        top: 6,
                      ),
                      child: Text(
                        "I was not able to access the equipment",
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w400,
                          color: AppColors.text.withOpacity(
                            0.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 15  ,
            ),
            Row( 
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 15,
                      ),
                      child: Container(
                        width: 455,
                        height: 36,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            3,
                          ),
                          border: Border.all(
                            color: AppColors.divider,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 5,
                            bottom: 3,
                          ),
                          child: TextFormField(
                            controller: descriptionsController,
                            onChanged: (s){
                              updatedWaterData['description'] = s;
                            },
                            decoration: InputDecoration(
                              hintText: 'Observation',
                              hintStyle: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text.withOpacity(
                                  0.3,
                                ),
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),

            GridView.builder(
              itemCount: updatedWaterData['basic_photos'].length + 1,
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
                                      updatedWaterData['basic_photos'].add(uploadFile['file']);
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

                if (updatedWaterData['basic_photos'][index-1].endsWith('.mp4')){
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => VideoPlayerWidget(
                            videoPath: updatedWaterData['basic_photos'][index - 1],
                          ),
                        ),
                      );
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        VideoPlayerWidget(
                          videoPath: updatedWaterData['basic_photos'][index - 1],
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
                if (!updatedWaterData['basic_photos'][index-1].endsWith('.mp4')){
                  return Container(
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.black)
                    ),
                    child: Image.network(
                      updatedWaterData['basic_photos'][index-1],
                    ),
                  );
                }

                return Container(color: Colors.red, child: Text(index.toString()),);

              },
            ),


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