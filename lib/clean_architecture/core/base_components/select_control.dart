import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:flutter/material.dart';

import '../../../theme/color.dart';

class SelectControl extends StatefulWidget {
  final Function getIndex;
  const SelectControl({super.key, required this.getIndex});

  @override
  State<StatefulWidget> createState() => _SelectControl();
}

class _SelectControl extends State<SelectControl> {
  int value = -1;
  Widget customRadioButton(String text, int index) {
    return OutlinedButton(
      onPressed: () {
        setState(() {
          value = index;
        });
        widget.getIndex.call(index);
      },
      style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.only(
            right: 9,
            left: 9,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          side: BorderSide(
              color: (value == index) ? Bw.lightBlue : Colors.black)),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          color: (value == index) ? Bw.lightBlue : Colors.black,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: customRadioButton("Owner Responsible", 1),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: customRadioButton("Renter Responsible", 2),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: customRadioButton("Same Condition", 3),
        ),
      ],
    );
  }
}
