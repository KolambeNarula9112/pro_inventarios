import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:fabioo/component/dropdown/drop_key1.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

import '../../component/dropdown/dropdown_keys.dart';

class Keys extends StatefulWidget {
  const Keys({super.key});

  @override
  State<Keys> createState() => _KeysState();
}


class _KeysState extends State<Keys> {
  String? selectedValue1;
  String? selectedValue2;

 @override
Widget build(BuildContext context) {
  return Scaffold(
    body: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: Dropdown(
            onItemSelected: (String? value) {
              setState(() {
                selectedValue1 = value;
              });
            },
          ),
        ),
        Expanded(
          child: Dropdown(
            onItemSelected: (String? value) {
              setState(() {
                selectedValue1 = value;
              });
            },
          ),
        ),
        
      ],
    ),
  );
}}