import 'package:fabioo/model/dependencies_model/dependencies_types_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/widgets/screen_navigations.dart';
import 'package:fabioo/widgets/show_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MyPopupContent extends StatelessWidget {
  final Function(String) onAdd;

  const MyPopupContent({Key? key, required this.onAdd}) : super(key: key);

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
              onAdd(textController.text);
              bool found = false;
              for(var item in DependenciesTypes().dependencyTypes) {
                if(item.keys.first.toString().toLowerCase() == textController.text.toLowerCase()) {
                  found = true;
                }
              }
              if(!found) {
                DependenciesTypes().dependencyTypes.add({textController.text: 0});
                Navigator.of(context).pop();
              } else {
               showSnackbar(context, 'Dependency of same name already exists!');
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
