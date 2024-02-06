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
  static void showPopupMenu(BuildContext context) async {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;

    await showMenu(
      constraints: const BoxConstraints.tightFor(width: 153),
      color: AppColors.dependency,
      context: context,
      position: const RelativeRect.fromLTRB(
        500,
        88,
        180,
        0,
      ),
      items: [
        buildPopupMenuItem(
          'Editor',
          Icons.more_vert, // Leading icon for Editor
          Icons.check, // Trailing icon for Editor
          Options.copy.index,
          hasTrailingIcon: true,
          hasLeadingIcon: true,
        ),
        buildPopupMenuItem(
          'Sale TV',
          null,
          Icons.arrow_forward_ios,
          Options.copyall.index,
          hasCheckbox: true,
          hasLeadingIcon: false,
          hasTrailingIcon: true,
        ),
        buildPopupMenuItem(
          'Bedroom',
          null,
          Icons.arrow_forward_ios,
          Options.copyall.index,
          hasCheckbox: true,
          hasLeadingIcon: false,
          hasTrailingIcon: true,
        ),
        buildPopupMenuItem(
          'Kitchen',
          null,
          Icons.arrow_forward_ios,
          Options.copyall.index,
          hasCheckbox: true,
          hasLeadingIcon: false,
          hasTrailingIcon: true,
        ),
        buildPopupMenuItem(
          'Bathroom',
          null,
          Icons.arrow_forward_ios,
          Options.copyall.index,
          hasCheckbox: true,
          hasLeadingIcon: false,
          hasTrailingIcon: true,
        ),
      ],
    );
  }

  static PopupMenuItem buildPopupMenuItem(
    String title,
    IconData? leadingIcon,
    IconData? trailingIcon,
    int position, {
    bool hasTrailingIcon = true,
    bool hasLeadingIcon = false,
    bool hasCheckbox = false,
  }) {
    return PopupMenuItem(
      value: position,
      height: 25,
      child: Column(
        children: [
          Row(
            children: [
              if (hasCheckbox)
                const Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: Icon(
                    Icons.check_box_outline_blank,
                    color: AppColors.white,
                    size: 10,
                  ),
                ),
              if (hasLeadingIcon)
                Expanded(
                  flex: 1,
                  child: Row(
                    children: [
                      Icon(
                        leadingIcon,
                        color: AppColors.white,
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ),
              Expanded(
                flex: 2,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: title == 'Editor'
                        ? 12
                        : 10, // Different font sizes based on title
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (hasTrailingIcon && trailingIcon != null)
                Expanded(
                  flex: 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        trailingIcon,
                        color: AppColors.white,
                      ),
                    ],
                  ),
                ),
            ],
          ),
          // if (title == 'Editor')
          //   const Divider(
          //     color: AppColors.white,
          //     height: 10,
          //   ),
          Divider(
            color: title == "Editor" //AppColors.white,
                ? AppColors.white
                : AppColors.white.withOpacity(0.5),
            height: title == "Editor" ? 1 : 0.5,
          ),
        ],
      ),
    );
  }
}
