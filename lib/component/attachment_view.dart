import 'dart:io';
import 'dart:async';
import 'package:fabioo/component/pdf_screen.dart';

import '../utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../clean_architecture/core/utils/ss.dart';
import '../clean_architecture/core/utils/debugger.dart';
import '../clean_architecture/core/theme/blue_white.dart';
import '../clean_architecture/features/media_upload/utils/sync.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

class AttachmentView extends StatefulWidget {
  final Function? callback;

  const AttachmentView({super.key, this.callback});
  @override
  State<AttachmentView> createState() => _AttachmentView();
}

class _AttachmentView extends State<AttachmentView> {
  List<String>? attachmentList;
  @override
  void initState() {
    if (Constants.inspection.attachment != null &&
        Constants.inspection.attachment!.isNotEmpty) {
      attachmentList = Constants.inspection.attachment;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (attachmentList == null) {
      return const AlertDialog(
          backgroundColor: Bw.pureWhite,
          content: Center(child: Text("No Attachment")));
    }
    Ss s = Ss(context);
    List<String> filenameList = [];
    List<String> extensionList = [];
    (attachmentList ?? []).map((attachment) {
      if (attachment != "") {
        String filename = attachment.split("/").last;
        filenameList.add(filename);
        String extension = filename.split(".").last.toLowerCase();
        extensionList.add(extension);
        Debug("file_full_url",
            '${Constants.proInventariosUploadsBaseAPI}$attachment');
        Debug("file_path_name_extension", [attachment, filename, extension]);
      } else {
        filenameList.add('');
        extensionList.add('');
      }
    }).toList();

    return AlertDialog(
        backgroundColor: Bw.pureWhite,
        content: GridView.builder(
            itemCount: attachmentList!.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 16 / 20,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10),
            scrollDirection: Axis.horizontal,
            itemBuilder: (BuildContext context, int i) {
              return Center(
                  child: extensionList[i] == "pdf"
                      ? InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    PDFScreen(path: attachmentList![i]),
                              ),
                            );
                          },
                          child: const Text("View PDF"))
                      : extensionList[i] == 'jpg' ||
                              extensionList[i] == 'png' ||
                              extensionList[i] == 'jpeg'
                          ? Image.network(
                              '${Constants.proInventariosUploadsBaseAPI}${attachmentList![i]}',
                              errorBuilder: (buildContext, object, stackTrace) {
                                Debug("image_error_stack_trace", stackTrace);
                                return Image.asset("assets/placeholder.png");
                              },
                            )
                          : const Text(
                              "No Attachment\nor\nFile Not Supported"));
            }));
  }
}
