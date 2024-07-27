import 'package:fabioo/clean_architecture/features/area_master/presentation/controllers/area_master_controller.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddAreaDialog extends StatefulWidget {
  final Function callback;

  const AddAreaDialog({super.key, required this.callback});

  @override
  State<AddAreaDialog> createState() => _AddAreaDialog();
}

class _AddAreaDialog extends State<AddAreaDialog> {
  TextEditingController nameController = TextEditingController();
  final AreaMasterController areaMasterController = Get.find();
  int totalItems = 0;
  int itemCount = 0;

  @override
  Widget build(BuildContext context) {
    totalItems = areaMasterController.areaMaster.length;
    return AlertDialog(
      surfaceTintColor: Colors.white,
      scrollable: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Areas",
            style: TextConstants.bodyTextStyle4.copyWith(fontSize: 18),
          ),
          InkWell(
            onTap: () {},
            child: Icon(
              Icons.add_circle_outline,
              color: Colors.blue[800],
            ),
          )
        ],
      ),
      content: SizedBox(
        width: 0.75 * MediaQuery.of(context).size.width,
        child: areaMasterController.areaMaster.isNotEmpty
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: areaMasterController.areaMaster.map((e) {
                  return Text("jdfhjgh");
                }).toList(),
              )
            : Text("mhfghf"),
      ),
    );
  }
}
