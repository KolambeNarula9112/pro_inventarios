import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

class PopupDialog extends StatefulWidget {
  const PopupDialog({Key? key}) : super(key: key);

  @override
  _PopupDialoggState createState() => _PopupDialoggState();
}

class _PopupDialoggState extends State<PopupDialog> {
  int _selectedValue = 1; // Initially selected radio button value

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      title: const Text(
        'Non-Conformities',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: Colors.black, // Change color if needed
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // Add this line
          children: [
            SizedBox(
              width: 504,
              child: RadioListTile(
                contentPadding: EdgeInsets.zero,
                visualDensity: const VisualDensity(
                  horizontal: -4,
                  vertical: -4,
                ),
                title: const Text(
                  'Yellow',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text),
                ),
                value: 1,
                groupValue: _selectedValue,
                onChanged: (value) {
                  setState(() {
                    _selectedValue = value as int;
                  });
                },
                secondary: const Icon(
                  Icons.arrow_forward_ios,
                  size: 12,
                  weight: 1,
                  color: AppColors.text,
                ),
              ),
            ),
            const Divider(
              color: AppColors.divider,
              height: 0,
            ),
            RadioListTile(
              contentPadding: EdgeInsets.zero,
              visualDensity: const VisualDensity(
                horizontal: -4,
                vertical: -4,
              ),
              title: const Text(
                'Blue',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text),
              ),
              value: 2,
              groupValue: _selectedValue,
              onChanged: (value) {
                setState(() {
                  _selectedValue = value as int;
                });
              },
              secondary: const Icon(
                Icons.arrow_forward_ios,
                size: 12,
                weight: 1,
                color: AppColors.text,
              ),
            ),
            const Divider(
              color: AppColors.divider,
              height: 0,
            ),
            RadioListTile(
              contentPadding: EdgeInsets.zero,
              visualDensity: const VisualDensity(
                horizontal: -4,
                vertical: -4,
              ),
              title: const Text(
                'Blue & Grey',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text),
              ),
              value: 3,
              groupValue: _selectedValue,
              onChanged: (value) {
                setState(() {
                  _selectedValue = value as int;
                });
              },
              secondary: const Icon(
                Icons.arrow_forward_ios,
                size: 12,
                weight: 1,
                color: AppColors.text,
              ),
            ),
            const Divider(
              color: AppColors.divider,
              height: 0,
            ),
            RadioListTile(
              contentPadding: EdgeInsets.zero,
              visualDensity: const VisualDensity(
                horizontal: -4,
                vertical: -4,
              ),
              title: const Text(
                'Orange',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text),
              ),
              value: 4,
              groupValue: _selectedValue,
              onChanged: (value) {
                setState(() {
                  _selectedValue = value as int;
                });
              },
              secondary: const Icon(
                Icons.arrow_forward_ios,
                size: 12,
                weight: 1,
                color: AppColors.text,
              ),
            ),
            const Divider(
              color: AppColors.divider,
              height: 0,
            ),
            RadioListTile(
              contentPadding: EdgeInsets.zero,
              visualDensity: const VisualDensity(
                horizontal: -4,
                vertical: -4,
              ),
              title: const Text(
                'Sky Blue',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text),
              ),
              value: 5,
              groupValue: _selectedValue,
              onChanged: (value) {
                setState(() {
                  _selectedValue = value as int;
                });
              },
              secondary: const Icon(
                Icons.arrow_forward_ios,
                size: 12,
                weight: 1,
                color: AppColors.text,
              ),
            ),
            const Divider(
              color: AppColors.divider,
              height: 0,
            ),
            RadioListTile(
              contentPadding: EdgeInsets.zero,
              visualDensity: const VisualDensity(
                horizontal: -4,
                vertical: -4,
              ),
              title: const Text(
                'Green',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text),
              ),
              value: 6,
              groupValue: _selectedValue,
              onChanged: (value) {
                setState(() {
                  _selectedValue = value as int;
                });
              },
              secondary: const Icon(
                Icons.arrow_forward_ios,
                size: 12,
                weight: 1,
                color: AppColors.text,
              ),
            ),
          ],
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () {
            Navigator.pop(context, 'Cancel');
          },
          child: Container(
            width: 85,
            height: 20,
            child: const Text(
              'Cancel',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.text,
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: () {},
          child: Container(
            width: 85,
            height: 20,
            child: Text(
              'Create New'.trr,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
