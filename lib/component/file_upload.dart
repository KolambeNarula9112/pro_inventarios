import 'dart:async';
import 'dart:io';
import 'package:get/get.dart';

import '../clean_architecture/core/utils/ss.dart';
import '../utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../clean_architecture/core/utils/debugger.dart';
import '../clean_architecture/core/theme/blue_white.dart';
import '../clean_architecture/features/media_upload/utils/sync.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

class FileUpload extends StatefulWidget {
  final Function? callback;

  const FileUpload({super.key, this.callback});
  @override
  State<FileUpload> createState() => _FileUpload();
}

class _FileUpload extends State<FileUpload> {
  String? attachment;
  @override
  void initState() {
    if (Constants.inspection.attachment != null &&
        Constants.inspection.attachment!.isNotEmpty) {
      attachment = Constants.inspection.attachment;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Ss s = Ss(context);
    String filename = attachment != null && attachment != ""
        ? attachment!.split("/").last
        : '';
    String extension = attachment != null && attachment != ""
        ? filename.split(".").last.toLowerCase()
        : '';
    Debug("file_path_name_extension", [attachment, filename, extension]);
    return AlertDialog(
      backgroundColor: Bw.pureWhite,
      content: Column(
        children: [
          SizedBox(
            height: 112,
            width: 112,
            child: Center(
                child: InkWell(
                    onTap: () async {
                      FilePickerResult? result =
                          await FilePicker.platform.pickFiles(
                        type: FileType.custom,
                        allowedExtensions: ['jpg', 'pdf', 'png', 'jpeg'],
                      );

                      if (result != null) {
                        Debug("file_path", result.files.single.path!);
                        File file = File(result.files.single.path!);

                        Sync.moveFileToUploadDirectory(
                                result.files.single.path!,
                                Constants.currentInspectionId)
                            .then((newFile) {
                          if (newFile != null) {
                            setState(() {
                              attachment = newFile.path;
                            });
                            Constants.inspection.attachment = newFile.path;
                            Constants.myLocalDB.put(
                                Constants.currentInspectionId,
                                Constants.inspection.toJson());
                            widget.callback?.call(result.files.single.path!);
                          }
                        });
                      } else {
                        // User canceled the picker
                      }
                    },
                    child: filename.isNotEmpty
                        ? Text(filename)
                        : const Text("Upload"))
                // child: extension == "pdf"
                //     ? Text("View PDF")
                //     : extension == 'jpg' ||
                //             extension == 'png' ||
                //             extension == 'jpeg'
                //         ? Image.file(File(attachment!))
                //         : const Text("Upload")),
                ),
          )
          // InkWell(onTap: () => PDFView(
          //   filePath: attachment,
          // ), child: Text("View"))
        ],
      ),
    );
  }
}

class PDFScreen extends StatefulWidget {
  final String? path;

  PDFScreen({Key? key, this.path}) : super(key: key);

  _PDFScreenState createState() => _PDFScreenState();
}

class _PDFScreenState extends State<PDFScreen> with WidgetsBindingObserver {
  final Completer<PDFViewController> _controller =
      Completer<PDFViewController>();
  int? pages = 0;
  int? currentPage = 0;
  bool isReady = false;
  String errorMessage = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Document"),
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.share),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: <Widget>[
          PDFView(
            filePath: widget.path,
            enableSwipe: true,
            swipeHorizontal: true,
            autoSpacing: false,
            pageFling: true,
            pageSnap: true,
            defaultPage: currentPage!,
            fitPolicy: FitPolicy.BOTH,
            preventLinkNavigation:
                false, // if set to true the link is handled in flutter
            onRender: (_pages) {
              setState(() {
                pages = _pages;
                isReady = true;
              });
            },
            onError: (error) {
              setState(() {
                errorMessage = error.toString();
              });
              print(error.toString());
            },
            onPageError: (page, error) {
              setState(() {
                errorMessage = '$page: ${error.toString()}';
              });
              print('$page: ${error.toString()}');
            },
            onViewCreated: (PDFViewController pdfViewController) {
              _controller.complete(pdfViewController);
            },
            onLinkHandler: (String? uri) {
              print('goto uri: $uri');
            },
            onPageChanged: (int? page, int? total) {
              print('page change: $page/$total');
              setState(() {
                currentPage = page;
              });
            },
          ),
          errorMessage.isEmpty
              ? !isReady
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : Container()
              : Center(
                  child: Text(errorMessage),
                )
        ],
      ),
      floatingActionButton: FutureBuilder<PDFViewController>(
        future: _controller.future,
        builder: (context, AsyncSnapshot<PDFViewController> snapshot) {
          if (snapshot.hasData) {
            return FloatingActionButton.extended(
              label: Text("Go to ${pages! ~/ 2}"),
              onPressed: () async {
                await snapshot.data!.setPage(pages! ~/ 2);
              },
            );
          }

          return Container();
        },
      ),
    );
  }
}
