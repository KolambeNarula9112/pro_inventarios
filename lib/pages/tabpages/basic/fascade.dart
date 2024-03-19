import 'dart:io';
import 'package:camera/camera.dart';
import 'package:fabioo/pages/inspectorpage/inspection_controller.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import '../../../component/camera/camera.dart';
import '../../../component/camera/videoplayback.dart';
import '../../../model/inspections_model.dart';
import '../../../theme/color.dart';

class Fascade extends StatefulWidget {
  const Fascade({super.key, required this.facadelist});
  final Basicinformation facadelist;
  @override
  State<Fascade> createState() => _FascadeState();
}

class _FascadeState extends State<Fascade> {
  // controller
  final InspectorController inspectionController = InspectorController();


  String dynamicText = '';
  List<XFile?> selectedImages = [];// = List.filled(7, null);
  int selectedImageIndex = 0;

  List<BasicInfoPhoto> bip = <BasicInfoPhoto>[];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    if(widget.facadelist.basicPhotos != null && widget.facadelist.basicPhotos! .isNotEmpty){
      for(String bp in widget.facadelist.basicPhotos!){
        bip.add(BasicInfoPhoto(id: widget.facadelist.sId!, url: bp ));
      }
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
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    inspectionController.fadeDescriptionsController.text = widget.facadelist.reading1.toString();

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
                    child: TextField(
                      maxLines: 4,
                      minLines: 3,
                      controller: inspectionController.fadeDescriptionsController,
                      decoration: InputDecoration(
                        hintText: 'Write Your Text',
                        hintStyle: TextConstants.subheadingTextStyle1.copyWith(
                          fontSize: 10,
                          color: AppColors.text.withOpacity(
                            0.3,
                          ),
                        ),

                        border: InputBorder.none,
                        contentPadding:  EdgeInsets.only(
                          left: 0.01 *screenWidth,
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
              itemCount: bip.length + selectedImages.length + 1,
              shrinkWrap: true,
              padding: const EdgeInsets.all(20),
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
                                setState(() {
                                  selectedImages.add(capturedImage);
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
                if (index < bip.length + 1){
                  return Image.network(bip[index-1].url);
                }
                if (selectedImages[index - 1 - bip.length] != null){
                  if (selectedImages[index - 1 - bip.length]!.path.endsWith('.mp4')){
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => VideoPlayerWidget(
                              videoPath: selectedImages[index - 1 - bip.length]!.path,
                            ),
                          ),
                        );
                      },
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          VideoPlayerWidget(
                            videoPath: selectedImages[index - 1 - bip.length]!.path,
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
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.file(File(selectedImages[index - 1 - bip.length]!.path)),

                  );
                }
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
}


class BasicInfoPhoto{
  final String url;
  final String id;

  BasicInfoPhoto({required this.id, required this.url});
}