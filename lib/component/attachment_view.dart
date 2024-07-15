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
    if (attachment == null) {
      return const AlertDialog(
          backgroundColor: Bw.pureWhite,
          content: Center(child: Text("No Attachment")));
    }
    Ss s = Ss(context);
    String filename = attachment != null && attachment != ""
        ? attachment!.split("/").last
        : '';
    String extension = attachment != null && attachment != ""
        ? filename.split(".").last.toLowerCase()
        : '';
    Debug("file_full_url",
        '${Constants.proInventariosUploadsBaseAPI}${attachment!}');
    Debug("file_path_name_extension", [attachment, filename, extension]);
    return AlertDialog(
      backgroundColor: Bw.pureWhite,
      content: Center(
          child: extension == "pdf"
              ? InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PDFScreen(path: attachment),
                      ),
                    );
                  },
                  child: const Text("View PDF"))
              : extension == 'jpg' || extension == 'png' || extension == 'jpeg'
                  ? Image.network(
                      '${Constants.proInventariosUploadsBaseAPI}${attachment!}',
                      errorBuilder: (buildContext, object, stackTrace) {
                        Debug("image_error_stack_trace", stackTrace);
                        return Image.asset("assets/placeholder.png");
                      },
                    )
                  : const Text("No Attachment\nor\nFile Not Supported")),
    );
  }
}
