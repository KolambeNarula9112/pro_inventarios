import 'package:fabioo/component/dropdown/drop_key1.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

class Keys extends StatefulWidget {
  const Keys({super.key});

  @override
  State<Keys> createState() => _KeysState();
}

class _KeysState extends State<Keys> {
  String? selectedValue1;
  String? selectedValue2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 250,
                    height: 50,
                    child: Dropdown(
                      onItemSelected: (String? value) {
                        setState(() {
                          selectedValue1 = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(
                width: 30,
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 17),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      width: 50,
                      height: 30,
                      // color: Colors.red,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.divider,
                        ),
                        borderRadius: BorderRadius.circular(5),
                        color: AppColors.container,
                      ),
                      child: const Center(
                        child: Text(
                          "No",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 25,
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 17),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.delete, width: 1.5),
                      ),
                      child: const CircleAvatar(
                        backgroundColor: AppColors.container,
                        radius: 10,
                        child: Icon(
                          Icons.horizontal_rule_sharp,
                          size: 10,
                          color: AppColors.delete,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(
                width: 80,
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 17),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // decoration: const BoxDecoration(
                    //   shape: BoxShape.circle,
                    //   color: AppColors.primary,
                    // ),
                    CircleAvatar(
                      backgroundColor: AppColors.primary,
                      radius: 15,
                      child: Icon(
                        Icons.add,
                        size: 22,
                        color: AppColors.searchfield,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 250,
                    height: 50,
                    child: Dropdown(
                      onItemSelected: (String? value) {
                        setState(() {
                          selectedValue1 = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(
                width: 30,
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 17),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      width: 50,
                      height: 30,
                      // color: Colors.red,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.divider,
                        ),
                        borderRadius: BorderRadius.circular(5),
                        color: AppColors.container,
                      ),
                      child: const Center(
                        child: Text(
                          "No",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 25,
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 17),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.delete, width: 1.5),
                      ),
                      child: const CircleAvatar(
                        backgroundColor: AppColors.container,
                        radius: 10,
                        child: Icon(
                          Icons.horizontal_rule_sharp,
                          size: 10,
                          color: AppColors.delete,
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
