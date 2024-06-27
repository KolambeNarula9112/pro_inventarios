import 'dart:ffi';

import 'package:flutter/material.dart';
import '../../../../model/inspectionModel/dependencies.dart';
import '../../../../theme/color.dart';
import '../../../../widgets/text_style.dart';

class TemplateDialog extends StatefulWidget {
  final String type;
  final String value;
  final Function onSave;
  const TemplateDialog(
      {super.key,
      required this.type,
      required this.value,
      required this.onSave});

  @override
  State<TemplateDialog> createState() => _TemplateDialog();
}

class _TemplateDialog extends State<TemplateDialog> {
  TextEditingController nameController = TextEditingController();
  @override
  void initState() {
    nameController.text = widget.value;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      content: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Edit ${widget.type}',
            style: setTextStyle(14, FontWeight.w500),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: 260,
            child: TextFormField(
              controller: nameController,
              cursorColor: Colors.black,
              decoration: InputDecoration(
                hintText: 'Enter',
                hintStyle: setTextStyle(
                  16,
                  FontWeight.w400,
                  Colors.black.withOpacity(0.3),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: const BorderSide(
                        width: 0.5, color: Color.fromRGBO(166, 166, 166, 1))),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: const BorderSide(
                        width: 0.5, color: Color.fromRGBO(166, 166, 166, 1))),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: GestureDetector(
              onTap: () => widget.onSave.call(nameController.text),
              // {
              // setState(() {
              //   Characteristics
              //   newCharacteristic =
              //   Characteristics
              //       .fromJson({
              //     'name':
              //     nameController
              //         .text
              //   });
              //   characteristics.add(
              //       newCharacteristic);
              //   Constants
              //       .template
              //       .dependencies?[
              //   currentIndex]
              //       .areas?[
              //   areaCurrentIndex]
              //       .characteristics =
              //       characteristics;
              //
              //   Constants.myLocalDB.put(
              //       Constants
              //           .currentTemplateId,
              //       Constants.template
              //           .toJson());
              // });
              //
              // popScreen(context);
              // },
              child: Text(
                'Save',
                style: setTextStyle(15, FontWeight.w700, AppColors.primary),
              ),
            ),
          )
        ],
      ),
    );
  }
}
