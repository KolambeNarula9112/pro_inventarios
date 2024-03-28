import 'dart:convert';

import 'package:fabioo/model/dependenciesModel/dependencies_types_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/screen_navigations.dart';
import 'package:fabioo/widgets/show_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MyPopupContent extends StatelessWidget {
  final Function callback;
  List cards;
  final String title;

  MyPopupContent({Key? key, required this.callback, required this.cards, required this.title}) : super(key: key);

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
            controller: textController,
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
              for(var item in DependenciesTypes().items) {
                if(item.cardName?.toLowerCase() == textController.text.toLowerCase()) {
                  found = true;
                }
              }
              if(!found) {
                cards.add({textController.text: 0});
                callback(cards);
                var json = {
                  "inspectionId" : Constants.currentInspectionId,
                  "primaryName" : title,
                  "cardName" : textController.text,
                  "count" : 0
                };
                DependenciesTypes().items.add(DependenciesItems.fromJson(json));
                Constants.myLocalDB.put('dependenciesType', jsonEncode(DependenciesTypes().items));
                popScreen(context);
              } else {
                if(textController.text.isEmpty){
                  showSnackbar(context, 'Dependency name can not be empty!');
                } else {
                  showSnackbar(context, 'Dependency of same name already exists!');
                }
               popScreen(context);
              }
            },
            child: Container(
              width: 234,
              height: 32,
              color: AppColors.primary,
              child: const Center(
                child: Text(
                  "Add",
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
