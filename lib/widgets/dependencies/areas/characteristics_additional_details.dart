import 'dart:convert';

import 'package:fabioo/model/dependenciesModel/characteristics_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';

class CharacteristicsAdditionalDetails extends StatefulWidget {
  final int indexOfCharacteristics;
  const CharacteristicsAdditionalDetails({super.key, required this.indexOfCharacteristics});

  @override
  State<CharacteristicsAdditionalDetails> createState() => _CharacteristicsAdditionalDetailsState();
}

class _CharacteristicsAdditionalDetailsState extends State<CharacteristicsAdditionalDetails> {

  TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      surfaceTintColor: Colors.white,
      scrollable: true,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
      ),
      title: Text(
        'Additional Details',
        style: TextConstants.bodyTextStyle4.copyWith(
            fontSize: 18
        ),
      ),
      content: SizedBox(
        width: 0.75 * MediaQuery.of(context).size.width,
        child: Column(
          children: [
            TextFormField(
              controller: textEditingController,
              cursorColor: Colors.black,
              decoration: InputDecoration(
                hintText: 'Add new color',
                hintStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Colors.black.withOpacity(0.3),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: const BorderSide(width: 0.5, color: Color.fromRGBO(166, 166, 166, 1))
                ),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: const BorderSide(width: 0.5, color: Color.fromRGBO(166, 166, 166, 1))
                ),
              ),
              onFieldSubmitted: (val) {
                debugPrint('on submit $val');
                CharacteristicsModel().characteristics[widget.indexOfCharacteristics].characteristicsDetails.add({
                  val: false
                });
                textEditingController.clear();
                setState(() {});
              },
            ),
            const SizedBox(height: 10),
            Column(
              children: CharacteristicsModel().characteristics[widget.indexOfCharacteristics].characteristicsDetails.map((e) {
                int indexOfAdditionalDetails = CharacteristicsModel().characteristics[widget.indexOfCharacteristics].characteristicsDetails.indexOf(e);
                return Column(
                  children: [
                    Row(
                      children: [
                        Checkbox(
                            visualDensity: const VisualDensity(horizontal: -4),
                            value: e.values.first,
                            onChanged: (bool? val) {
                              e[e.keys.first] = val!;
                              setState(() {

                              });
                            }
                        ),
                        const SizedBox(width: 10),
                        Text(
                            e.keys.first,
                            style: setTextStyle(15, FontWeight.w600)
                        )
                      ],
                    ),
                    if(indexOfAdditionalDetails +1 != CharacteristicsModel().characteristics[widget.indexOfCharacteristics].characteristicsDetails.length)
                      const Divider(height: 1)
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () {
            popScreen(context);
          },
          child: Text(
            'Cancel',
            style: setTextStyle(15, FontWeight.w400),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () {},
          child: Text(
            'Save',
            style: setTextStyle(15, FontWeight.w700, AppColors.primary),
          ),
        ),
      ],

    );
  }
}
