import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

import '../popupmenu/pop_character.dart';
import '../popupmenu/pop_comodities.dart';

class AddConformities extends StatefulWidget {
  const AddConformities({super.key});

  @override
  State<AddConformities> createState() => _AddConformitiesState();
}

class _AddConformitiesState extends State<AddConformities> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 90),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                'No Data Available'.trr,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w400,
                  color: AppColors.text.withOpacity(0.2),
                ),
              ),
              const SizedBox(
                height: 40,
              ),
              GestureDetector(
                onTap: () {
                  showDialog(
                    barrierDismissible: false,
                    context: context,
                    builder: (BuildContext context) {
                      return const PopupDialogg();
                    },
                  );
                },
                child: Container(
                  width: 160,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      5,
                    ),
                    color: AppColors.primary,
                  ),
                  child: const Center(
                    child: Text(
                      "Add",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
