import 'dart:async';
import 'dart:io';
import '../clean_architecture/core/utils/ss.dart';
import '../utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../clean_architecture/core/utils/debugger.dart';
import '../clean_architecture/core/theme/blue_white.dart';
import '../clean_architecture/features/media_upload/utils/sync.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

class FileUploadWithPicker extends StatefulWidget {
  final Function? callback;

  const FileUploadWithPicker({super.key, this.callback});
  @override
  State<FileUploadWithPicker> createState() => _FileUploadWithPicker();
}

class _FileUploadWithPicker extends State<FileUploadWithPicker> {
  List<String>? attachment;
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
    return Text("");
  }
}
//
// @override
// Widget build(BuildContext context) {
//   Ss s = Ss(context);
//   String filename = attachment != null && attachment != ""
//       ? attachment!.split("/").last
//       : '';
//   String extension = attachment != null && attachment != ""
//       ? filename.split(".").last.toLowerCase()
//       : '';
//   Debug("file_path_name_extension", [attachment, filename, extension]);
//   return AlertDialog(
//     backgroundColor: Bw.pureWhite,
//     content: Column(
//       children: [
//         SizedBox(
//           height: 112,
//           width: 112,
//           child: Center(
//               child: InkWell(
//                   onTap: () async {
//                     FilePickerResult? result =
//                         await FilePicker.platform.pickFiles(
//                       type: FileType.custom,
//                       allowedExtensions: ['jpg', 'pdf', 'png', 'jpeg'],
//                     );
//
//                     if (result != null) {
//                       Debug("file_path", result.files.single.path!);
//                       File file = File(result.files.single.path!);
//
//                       Sync.moveFileToUploadDirectory(
//                               result.files.single.path!,
//                               Constants.currentInspectionId)
//                           .then((newFile) {
//                         if (newFile != null) {
//                           setState(() {
//                             attachment = newFile.path;
//                           });
//                           Constants.inspection.attachment = newFile.path;
//                           Constants.myLocalDB.put(
//                               Constants.currentInspectionId,
//                               Constants.inspection.toJson());
//                           widget.callback?.call(result.files.single.path!);
//                         }
//                       });
//                     } else {
//                       // User canceled the picker
//                     }
//                   },
//                   child: filename.isNotEmpty
//                       ? Text(filename)
//                       : const Text("Upload"))
//               // child: extension == "pdf"
//               //     ? Text("View PDF")
//               //     : extension == 'jpg' ||
//               //             extension == 'png' ||
//               //             extension == 'jpeg'
//               //         ? Image.file(File(attachment!))
//               //         : const Text("Upload")),
//               ),
//         )
//         // InkWell(onTap: () => PDFView(
//         //   filePath: attachment,
//         // ), child: Text("View"))
//       ],
//     ),
//   );
// }

// }
