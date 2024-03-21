import 'dart:io';

import 'package:camera/camera.dart';
import 'package:fabioo/component/camera/camera.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
import 'package:fabioo/model/inspections_model.dart';
import 'package:fabioo/services/apiCalls.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

import '../../../component/camera/camera_modeule.dart';

class LetterBox extends StatefulWidget {
  Basicinformation? letterBoxList;
  LetterBox({super.key, this.letterBoxList});

  @override
  State<LetterBox> createState() => _LetterBoxState();
}

class _LetterBoxState extends State<LetterBox> {
  TextEditingController descriptionsController = TextEditingController();

  Map<String,dynamic> updatedLetterBoxData = {};

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    updatedLetterBoxData = widget.letterBoxList?.toJson()??{};
    if (widget.letterBoxList == null){
      if (!updatedLetterBoxData.containsKey('metertype')){
        updatedLetterBoxData['metertype'] = 'LetterBox';
        // updatedFacadeData['reading1'] = '';
        // updatedFacadeData['reading2'] = '';
        updatedLetterBoxData['description'] = '';
        updatedLetterBoxData['basic_photos'] = <String>[];
      }
      if (!updatedLetterBoxData.containsKey('basic_photos')){
        updatedLetterBoxData['basic_photos'] = <String>[];
      }

    }

    // updatedFacadeData = {'metertype' : 'Facade'};


    // if(widget.letterBoxList !=null){
    //   inspectionController.fadeDescriptionsController.text = widget.facadelist!.reading1.toString();
    //   // if(widget.facadelist?.basicPhotos != null && widget.facadelist!.basicPhotos! .isNotEmpty){
    //   //   for(String bp in widget.facadelist!.basicPhotos!){
    //   //     bip.add(BasicInfoPhoto(id: widget.facadelist!.sId!, url: bp ));
    //   //   }
    //   // }
    // }
    // else{
    //   inspectionController.fadeDescriptionsController;
    // }
    //
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    print('FACADE DATA UPDATED');
    print(updatedLetterBoxData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
            padding: const EdgeInsets.only(left: 15),
              child: Row(
                children: [
                  Container(
                    width: 477,
                    height: 25,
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
            padding: const EdgeInsets.only(left: 15),
              child: Row(
                children: [
                  Container(
                    width: 477,
                    height: 73,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        3 ,
                      ),
                      border: Border.all(
                        color: AppColors.divider,
                      ),
                    ),
                    child: TextFormField(
                      maxLines: 4,
                      minLines: 3,
                      controller: descriptionsController,
                      onChanged: (s){
                        updatedLetterBoxData['description'] = s;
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
            GridView.builder(
              itemCount: updatedLetterBoxData['basic_photos'].length + 1,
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
                                      updatedLetterBoxData['basic_photos'].add(uploadFile['file']);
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
                print('BASIC PHOTOS LENGTH: ${(widget.letterBoxList?.basicPhotos?.length??0)}');

                if (updatedLetterBoxData['basic_photos'][index-1].endsWith('.mp4')){
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => VideoPlayerWidget(
                            videoPath: updatedLetterBoxData['basic_photos'][index - 1],
                          ),
                        ),
                      );
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        VideoPlayerWidget(
                          videoPath: updatedLetterBoxData['basic_photos'][index - 1],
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
                if (!updatedLetterBoxData['basic_photos'][index-1].endsWith('.mp4')){
                  return Container(
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.black)
                    ),
                    child: Image.network(
                      updatedLetterBoxData['basic_photos'][index-1],
                    ),
                  );
                }

                return Container(color: Colors.red, child: Text(index.toString()),);

              },
            ),


            // Padding(
            //  padding: const EdgeInsets.only(left: 15),
            //  child: CameraModule(),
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