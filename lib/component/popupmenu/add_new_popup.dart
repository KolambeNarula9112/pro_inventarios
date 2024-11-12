import 'dart:convert';
import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/model/dependenciesModel/dependencies_types_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:fabioo/widgets/show_snackbar.dart';
import 'package:flutter/material.dart';

import '../../clean_architecture/core/utils/full_screen_keyboard.dart';

class MyPopupContent extends StatelessWidget {
  final String title;
  final Function initializeItemsCallback;
  final String? parentId;

  const MyPopupContent(
      {Key? key,
      required this.title,
      required this.initializeItemsCallback,
      this.parentId})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();
    return AlertDialog(
      scrollable: true,
      title: const Text(
        "Add New",
        style: TextStyle(
          fontSize: 16,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            showCursor: true,
            readOnly: true,
            controller: textController,
            onTap: () {
              fullScreenKeyboard(context, textController.text, (text) {
                textController.text = text;
              });
            },
            cursorColor: Colors.black,
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 14),
              enabledBorder: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(),
            ),
            maxLines: 1,
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              // onAdd(textController.text);
              bool found = false;
              List<DependenciesItems> otherList = [];
              List<DependenciesItems> itemToBeAddedList = [];
              for (var item in DependenciesTypes().items) {
                if (item.primaryName?.toLowerCase() == title.toLowerCase() &&
                    item.inspectionId == Constants.currentInspectionId) {
                  itemToBeAddedList.add(item);
                } else {
                  otherList.add(item);
                }

                if (item.cardName?.toLowerCase() ==
                        textController.text.toLowerCase() &&
                    item.primaryName == title &&
                    item.inspectionId == Constants.currentInspectionId) {
                  found = true;
                }
              }

              if (!found) {
                var json = {
                  "inspectionId": Constants.currentInspectionId,
                  "primaryName": title,
                  "cardName": textController.text,
                  "parentId": parentId,
                  "count": 0
                };

                itemToBeAddedList.add(DependenciesItems.fromJson(json));
                itemToBeAddedList.sort((a, b) => a.cardName!
                    .toLowerCase()
                    .compareTo(b.cardName!.toLowerCase()));
                Debug.list('_Dependencies_Types1', itemToBeAddedList);
                Debug.list('_Dependencies_Types2', otherList);
                // DependenciesTypes().items.add(DependenciesItems.fromJson(json));
                // DependenciesTypes().items.sort((a, b) {
                //   if (a.inspectionId == Constants.currentInspectionId &&
                //       b.inspectionId == Constants.currentInspectionId) {
                //     return a.cardName!.compareTo(b.cardName!);
                //   } else {
                //     return 0;
                //   }
                // });
                itemToBeAddedList.addAll(otherList);
                // itemToBeAddedList
                //     .map((toElement) => Debug("d_i", toElement.cardName))
                //     .toList();
                DependenciesTypes().items = itemToBeAddedList;
                Constants.myLocalDB.put(
                    'dependenciesType', jsonEncode(DependenciesTypes().items));
                initializeItemsCallback();
                popScreen(context);
              } else {
                if (textController.text.isEmpty) {
                  showSnackbar(context, 'Dependency name can not be empty!');
                } else {
                  showSnackbar(
                      context, 'Dependency of same name already exists!');
                }
                popScreen(context);
              }
            },
            child: Container(
              width: 234,
              height: 32,
              color: Bw.lightBlue,
              child: const Center(
                child: Text(
                  "Add",
                  style: TextStyle(color: Bw.pureWhite),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
