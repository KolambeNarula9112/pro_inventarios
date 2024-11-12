import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

enum Options {
  copy,
  copyall,
  createtemplate,
  assigntemplate,
  seereport,
  send,
  delete
}

void showPopupMenu(BuildContext context, Function callback) async {
  final RenderBox overlay =
      Overlay.of(context).context.findRenderObject() as RenderBox;

  await showMenu(
    color: Colors.white,
    context: context,
    position: RelativeRect.fromLTRB(
      overlay.size.width / 1, // adjust this value to change horizontal position
      overlay.size.height /
          2.4, // adjust this value to change vertical position
      overlay.size.width,
      overlay.size.height * 2, // adjust this value to change vertical position
    ),
    items: [
      // buildPopupMenuItem('Copy', Icons.search, Options.copy.index, callback),
      // buildPopupMenuItem(
      //     'Copy All', Icons.upload, Options.copyall.index, callback),
      buildPopupMenuItem('Create Template'.trr, Icons.copy,
          Options.createtemplate.index, callback),
      buildPopupMenuItem('Assign Template'.trr, Icons.exit_to_app,
          Options.assigntemplate.index, callback),
      // buildPopupMenuItem('See report in pdf', Icons.exit_to_app,
      //     Options.seereport.index, callback),
      buildPopupMenuItem(
          'Sync'.trr, Icons.exit_to_app, Options.send.index, callback),
      buildPopupMenuItem(
          'Sync Log'.trr, Icons.exit_to_app, Options.send.index, callback),
      buildPopupMenuItem(
          'Delete'.trr, Icons.exit_to_app, Options.send.index, callback),
      buildPopupMenuItem(
          'Delete Local'.trr, Icons.exit_to_app, Options.delete.index, callback),
    ],
  );
}

PopupMenuItem buildPopupMenuItem(
    String title, IconData iconData, int position, Function callback) {
  return PopupMenuItem(
    value: position,
    height: 25,
    child: InkWell(
      onTap: () {
        callback(title);
      },
      child: Column(
        children: [
          Row(
            children: [
              Text(
                title,
              ),
            ],
          ),
          if (position != Options.delete.index)
            Divider(
              color: AppColors.text.withOpacity(0.5),
              height: 10,
            ),
        ],
      ),
    ),
  );
}

// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';

// class CustomPopupMenu extends StatefulWidget {
//   @override
//   State<CustomPopupMenu> createState() => _CustomPopupMenuState();
// }

// enum Options {
//   search,
//   upload,
//   copy,
//   exit,
// }

// class _CustomPopupMenuState extends State<CustomPopupMenu> {
//   var _popupMenuItemIndex = 0;
//   Color _changeColorAccordingToMenuItem = Colors.red;

//   @override
//   Widget build(BuildContext context) {
//     double screenWidth = MediaQuery.of(context).size.width;
//     double screenHeight = MediaQuery.of(context).size.height;
//     return Scaffold(
//       appBar: AppBar(
//         actions: [
//           PopupMenuButton(
//             onSelected: (value) {
//               _onMenuItemSelected(value as int);
//             },
//             itemBuilder: (ctx) => [
//               _buildPopupMenuItem(
//                 'Search',
//                 Icons.search,
//                 Options.search.index,
//               ),
//               _buildPopupMenuItem(
//                 'Upload',
//                 Icons.upload,
//                 Options.upload.index,
//               ),
//               _buildPopupMenuItem(
//                 'Copy',
//                 Icons.copy,
//                 Options.copy.index,
//               ),
//               _buildPopupMenuItem(
//                 'Exit',
//                 Icons.exit_to_app,
//                 Options.exit.index,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   PopupMenuItem _buildPopupMenuItem(
//       String title, IconData iconData, int position) {
//     return PopupMenuItem(
//       value: position,
//       height: 25,
//       child: Row(
//         children: [
//           Icon(
//             iconData,
//             color: Colors.black,
//           ),
//           Text(
//             title,
//           ),
//         ],
//       ),
//     );
//   }

//   _onMenuItemSelected(int value) {
//     setState(() {
//       _popupMenuItemIndex = value;
//     });

//     if (value == Options.search.index) {
//       _changeColorAccordingToMenuItem = Colors.red;
//     } else if (value == Options.upload.index) {
//       _changeColorAccordingToMenuItem = Colors.green;
//     } else if (value == Options.copy.index) {
//       _changeColorAccordingToMenuItem = Colors.blue;
//     } else {
//       _changeColorAccordingToMenuItem = Colors.purple;
//     }
//   }
// }
