import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum Options {
  copy,
  copyall,
  createtemplate,
  assigntemplate,
  seereport,
}

class PopupMenuWidget {
  static void showPopupMenu(BuildContext context, Function callback,
      {double left = 10,double top = 88,double right = 180,double bottom = 0}) async {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;

    await showMenu(
      constraints: const BoxConstraints.tightFor(width: 163),
      color: AppColors.dependency,
      context: context,
      position: RelativeRect.fromLTRB(
        left,
        top,
        left+1,
        top+1,
      ),
      items: [
        buildPopupMenuItem(
          'Editor'.trr,
          Icons.more_vert, // Leading icon for Editor
          Icons.check, // Trailing icon for Editor
          Options.copy.index,
          callback,
          hasTrailingIcon: true,
          hasLeadingIcon: false,
        ),
        buildPopupMenuItem(
          'Delete'.trr,
          null,
          Icons.arrow_forward_ios,
          Options.copyall.index,
          callback,
          hasCheckbox: false,
          hasLeadingIcon: false,
          hasTrailingIcon: false,
        ),
        buildPopupMenuItem(
          'Duplicate'.trr,
          null,
          Icons.arrow_forward_ios,
          Options.copyall.index,
          callback,
          hasCheckbox: false,
          hasLeadingIcon: false,
          hasTrailingIcon: false,
        ),
        // buildPopupMenuItem(
        //   'Kitchen',
        //   null,
        //   Icons.arrow_forward_ios,
        //   Options.copyall.index,
        //   hasCheckbox: true,
        //   hasLeadingIcon: false,
        //   hasTrailingIcon: true,
        // ),
        // buildPopupMenuItem(
        //   'Bathroom',
        //   null,
        //   Icons.arrow_forward_ios,
        //   Options.copyall.index,
        //   hasCheckbox: true,
        //   hasLeadingIcon: false,
        //   hasTrailingIcon: true,
        // ),
      ],
    );
  }

  static PopupMenuItem buildPopupMenuItem(
    String title,
    IconData? leadingIcon,
    IconData? trailingIcon,
    int position,
    Function callback, {
    bool hasTrailingIcon = true,
    bool hasLeadingIcon = false,
    bool hasCheckbox = false,
  }) {
    return PopupMenuItem(
      value: position,
      height: 25,
      child: InkWell(
        onTap: () => callback(title),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: title == 'Editor'
                          ? 14
                          : 12, // Different font sizes based on title
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            Divider(
              color: title == "Editor" //AppColors.white,
                  ? AppColors.white
                  : AppColors.white.withOpacity(0.5),
              height: title == "Editor" ? 1 : 0.5,
            ),
          ],
        ),
      ),
    );
  }
}
