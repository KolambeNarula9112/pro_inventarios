import 'package:flutter/material.dart';

import '../../../component/popupmenu/popup_dependency.dart';
import '../../../theme/color.dart';

class SaleTVPage extends StatefulWidget {
  const SaleTVPage({Key? key}) : super(key: key);

  @override
  State<SaleTVPage> createState() => _SaleTVPageState();
}

class _SaleTVPageState extends State<SaleTVPage> {
  String selectedItem = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: AppColors.dependency,
            width: 191,
            height: 410,
            child: ListView(
              children: [
                ListTile(
                  contentPadding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 12,
                    vertical: -10,
                  ),
                  visualDensity: const VisualDensity(
                    horizontal: 0,
                    vertical: -4,
                  ),
                  title: const Text(
                    'Dependencies',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  trailing: Image.asset(
                    "assets/navigation.png",
                    height: 32,
                    width: 32,
                  ),
                ),
                const Divider(
                  color: Colors.white,
                  height: 0,
                ),
                buildListItem('Sale TV'),
                Divider(
                  color: AppColors.white.withOpacity(0.5),
                  height: 0,
                ),
                buildListItem('Bedroom 2'),
                Divider(
                  color: AppColors.white.withOpacity(0.5),
                   height: 0,
                ),
                buildListItem('Kitchen'),
                Divider(
                  color: AppColors.white.withOpacity(0.5),
                   height: 0,
                ),
                buildListItem('Bathroom 1'),
                Divider(
                  color: AppColors.white.withOpacity(0.5),
                   height: 0,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildListItem(String item) {
    bool isSelected = selectedItem == item;
    return ListTile(
      visualDensity: const VisualDensity(
        horizontal: 0,
        vertical: -4,
      ),
      title: GestureDetector(
        onTap: () {
          setState(() {
            selectedItem = item;
          });
        },
        child: Text(
          item,
          style: TextStyle(
              color: isSelected ? AppColors.primary : AppColors.white,
              fontSize: 14, // Change font size to 20 if selected
              fontWeight: isSelected
                  ? FontWeight.w700
                  : FontWeight.w400 //FontWeight.w700,
              ),
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 12,
        color: isSelected ? AppColors.primary : AppColors.white,
      ),
    );
  }
}
