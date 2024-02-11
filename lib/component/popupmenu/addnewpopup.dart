import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MyPopupContent extends StatelessWidget {
  final Function(String) onAdd;

  const MyPopupContent({Key? key, required this.onAdd}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();

    return AlertDialog(
      title: const Text(
        "Add New",
        style: TextStyle(
          fontSize: 16,
        ),
      ),
      content: SizedBox(
        width: 224,
        height: 32,
        child: TextFormField(
          controller: textController,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
          ),
        ),
      ),
      actions: [
        Container(
          width: 234,
          height: 32,
          color: AppColors.primary,
          child: GestureDetector(
            onTap: () {
              onAdd(textController.text);
              Navigator.of(context).pop();
            },
            child: const Center(
              child: Text(
                "Add",
              ),
            ),
          ),
        )
      ],
    );
  }
}
