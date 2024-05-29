import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum Options {
  copy,
  copyall,
  createtemplate,
  assigntemplate,
  seereport,
  send,
  delete
}

void showPopupMenuTemplate(BuildContext context, Function callback) async {
  final RenderBox overlay =
      Overlay.of(context).context.findRenderObject() as RenderBox;

  await showMenu(
    color: Colors.white,
    context: context,
    position: RelativeRect.fromLTRB(
      overlay.size.width / 1, // adjust this value to change horizontal position
      overlay.size.height /
          2.4, // adjust this value to change vertical position
      overlay.size.width,
      overlay.size.height * 2, // adjust this value to change vertical position
    ),
    items: [
      buildPopupMenuItem(
          'Edit', Icons.exit_to_app, Options.delete.index, callback),
      buildPopupMenuItem(
          'Delete', Icons.exit_to_app, Options.delete.index, callback),
    ],
  );
}

PopupMenuItem buildPopupMenuItem(
    String title, IconData iconData, int position, Function callback) {
  return PopupMenuItem(
    value: position,
    height: 25,
    child: InkWell(
      onTap: () {
        callback(title);
        Get.back();
      },
      child: Column(
        children: [
          Row(
            children: [
              Text(
                title,
              ),
            ],
          ),
          if (position != Options.delete.index)
            Divider(
              color: AppColors.text.withOpacity(0.5),
              height: 10,
            ),
        ],
      ),
    ),
  );
}
