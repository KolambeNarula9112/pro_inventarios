import 'dart:math';

import 'package:flutter/material.dart';

import '../../../component/popupmenu/popup_dependency.dart';
import '../../../theme/color.dart';
import 'dart:math' as math;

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
      body: Row(
        children: [
          Column(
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
          Column(
            children: [
              Container(
                height: 70,
                width: 450,
                color: Colors.amber,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 20,
                        top: 18,
                      ),
                      child: Image.asset(
                        "assets/backarrow.png",
                        height: 18,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(width: 150,),
                    const Padding(
                      padding: EdgeInsets.only(
                        // left: 20,
                        top: 20,
                      ),
                      child: Text(
                        "Photos",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                      const SizedBox(width: 150,),
                      Padding(
                      padding: const EdgeInsets.only(
                        // left: 20,
                        top: 20,
                      ),
                     child: Image.asset(
                          "assets/attachment.png",
                          height: 20 ,
                          
                        ),
                    )
                  ],
                ),
              )
            ],
          )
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


//  Transform(
//                     alignment: Alignment.center,
//                     transform: Matrix4.rotationY(math.pi),