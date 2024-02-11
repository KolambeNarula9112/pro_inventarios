import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/widgets/addnew_appbar.dart';
import 'package:flutter/material.dart';

import '../../../component/popupmenu/addnewpopup.dart';

class AddNew extends StatefulWidget {
  const AddNew({super.key});

  @override
  State<AddNew> createState() => _AddNewState();
}

class _AddNewState extends State<AddNew> {
  String enteredText = '';
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: const AddnewAppBar(
        title: '',
      ),
      body: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.shortestSide < 600
                ? 1 * screenWidth
                : 1 * screenWidth,
            height: MediaQuery.of(context).size.shortestSide < 600
                ? 0.001 * screenHeight
                : 0.05 * screenHeight,
            color: AppColors.line,
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 35,
              top: 15,
            ),
            child: Row(
              children: [
                Column(
                  children: [
                    Container(
                      width: 100,
                      height: 80,
                      color: Colors.black,
                      child: Center(
                        child: GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return MyPopupContent(
                                  // Pass a callback to handle adding the text
                                  onAdd: (text) {
                                    setState(() {
                                      enteredText =
                                          text; // Update the entered text
                                    });
                                  },
                                );
                              },
                            );
                          },
                          child: Container(
                            height: 40,
                            width: 40,
                            decoration: const BoxDecoration(
                              color: Colors.blue, // Change color as needed
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              size: 25,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 20),
                enteredText.isNotEmpty
                    ? Container(
                        width: 100,
                        height: 80,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(
                            5,
                          ),
                        ),
                        child: Center(child: Text(enteredText)),
                      )
                    : Container(), // Show container only if enteredText is not empty
              ],
            ),
          ),
        ],
      ),
    );
  }
}
