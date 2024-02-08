import 'dart:io';

import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

import '../camera/camera_modeule.dart';
import 'package:flutter/material.dart';

class PopupDialogg extends StatefulWidget {
  const PopupDialogg({Key? key}) : super(key: key);

  @override
  _PopupDialoggState createState() => _PopupDialoggState();
}

class _PopupDialoggState extends State<PopupDialogg> {
  //int _selectedValue = 1; // Initially selected radio button value
  TextEditingController textController = TextEditingController();
  String dynamicText = '';
  List<File?> selectedImages = List.filled(7, null);
  int selectedImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: const EdgeInsets.only(
        top: 5,
        left: 23,
        right: 10,
      ),
      backgroundColor: AppColors.white,
      title: const Text(
        'Non-Conformities',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: Colors.black, // Change color if needed
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 477,
                  height: 25,
                  child: const Text(
                    "Description",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  width: 429,
                  height: 70,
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
                    decoration: InputDecoration(
                      hintText: 'Write Description',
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
            const SizedBox(
              height: 15,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: <Widget>[
                  CameraModule(), // Your CameraModule widget here
                  // Add more widgets if needed
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                for (int i = 3; i < 7; i++)
                  Container(
                    height: 85,
                    width: 102,
                    margin: const EdgeInsets.only(right: 15),
                    child: selectedImages[i] != null
                        ? Image.file(selectedImages[i]!)
                        : null,
                  ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context, 'Cancel');
          },
          child: const Text(
            'Cancel',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.text,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
           
          },
          child: const Text(
            'Submit',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}



// class PopupDialogg extends StatefulWidget {
//   const PopupDialogg({Key? key}) : super(key: key);

//   @override
//   _PopupDialoggState createState() => _PopupDialoggState();
// }

// class _PopupDialoggState extends State<PopupDialogg> {
//   int _selectedValue = 1; // Initially selected radio button value

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       backgroundColor: Colors.white,
//       title: const Text(
//         'Non-Conformities',
//         style: TextStyle(
//           fontSize: 16,
//           fontWeight: FontWeight.w700,
//           color: Colors.black, // Change color if needed
//         ),
//       ),
//       content: Container(
//         width: 360, // Adjust width according to your needs
//         height: 200, // Adjust height according to your needs
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             RadioListTile(
//               title: Text('Option 1'),
//               value: 1,
//               groupValue: _selectedValue,
//               onChanged: (value) {
//                 setState(() {
//                   _selectedValue = value as int;
//                 });
//               },
//             ),
//             RadioListTile(
//               title: Text('Option 2'),
//               value: 2,
//               groupValue: _selectedValue,
//               onChanged: (value) {
//                 setState(() {
//                   _selectedValue = value as int;
//                 });
//               },
//             ),
//             RadioListTile(
//               title: Text('Option 3'),
//               value: 3,
//               groupValue: _selectedValue,
//               onChanged: (value) {
//                 setState(() {
//                   _selectedValue = value as int;
//                 });
//               },
//             ),
//           ],
//         ),
//       ),
//       actions: [
//         TextButton(
//           onPressed: () {
//             // Handle action button
//           },
//           child: Text('OK'),
//         ),
//       ],
//     );
//   }
// }