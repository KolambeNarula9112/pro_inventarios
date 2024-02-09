import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

class NonConformities extends StatefulWidget {
  const NonConformities({super.key});

  @override
  State<NonConformities> createState() => _NonConformitiesState();
}

class _NonConformitiesState extends State<NonConformities> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(
          left: 77,
          top: 5,
        ),
        child: Container(
          width: 675,
          height: 55,
          color: AppColors.divider.withOpacity(
            0.1,
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  color: Colors.red,
                ),
                const SizedBox(
                  width: 10,
                ),
                Container(
                  width: 46,
                  height: 46,
                  color: Colors.red,
                ),
                const SizedBox(
                  width: 10,
                ),
                Container(
                  width: 545,
                  height: 46,
                  // color: Colors.red,
                  child: const Padding(
                    padding: EdgeInsets.only(
                      top: 10,
                    ),
                    child: Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut consectetur\nadipiscing elit, sed do eiusmod tempor incididunt ut",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
