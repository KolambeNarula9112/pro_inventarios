import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

class PopupDialog {
  static void show(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text(
          "Characteristics Details",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(10.0),
          ),
        ),
        content: Builder(
          builder: (context) {
            return SingleChildScrollView(
              child: SizedBox(
                width: 504,
                height: 350,
                child: Column(
                  children: [
                    ..._buildListTilesWithDividers(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: Container(
                            width: 50,
                            height: 100,
                            //color: Colors.blue,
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
                        const SizedBox(
                          width: 20,
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            width: 80,
                            height: 100,
                            //color: Colors.red,
                            child: const Text(
                              'Create New',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  static List<Widget> _buildListTilesWithDividers() {
    final List<Widget> listTiles = [];
    for (int i = 0; i < 6; i++) {
      listTiles.add(
        ListTile(
          leading: Radio(
            value: i + 1,
            groupValue: 1,
            onChanged: (value) {},
          ),
          title: Text(
            _getOptionText(i),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              fontFamily: 'OpenSans',
            ),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 12,
          ),
          contentPadding: const EdgeInsets.only(right: 10),
          dense: true,
          visualDensity: const VisualDensity(vertical: -3),
        ),
      );
      // Add divider except for the last item
      if (i < 5) {
        listTiles.add(
          Container(
            margin: const EdgeInsets.only(right: 10),
            // Add horizontal margin
            child: const Divider(
              height: 0,
              thickness: 1,
              color: Colors.grey,
            ),
          ),
        );
      }
    }
    return listTiles;
  }

  static String _getOptionText(int index) {
    switch (index) {
      case 0:
        return 'Yellow';
      case 1:
        return 'Blue';
      case 2:
        return 'Blue & Grey';
      case 3:
        return 'Orange';
      case 4:
        return 'Sky Blue';
      case 5:
        return 'Green';
      default:
        return '';
    }
  }
}
