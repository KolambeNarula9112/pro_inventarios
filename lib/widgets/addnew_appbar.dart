import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/model/dependenciesModel/dependencies_types_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:flutter/material.dart';

class AddnewAppBar extends StatefulWidget implements PreferredSizeWidget {
  final String title;
  final int depIndex;
  final bool isTemplate;
  final Function callback;
  final Function refreshParentCallback;

  const AddnewAppBar(
      {super.key,
      this.depIndex = -1,
      this.isTemplate = false,
      required this.title,
      required this.callback,
      required this.refreshParentCallback});

  @override
  State<AddnewAppBar> createState() => _Addnewappbar();

  @override
  Size get preferredSize => const Size.fromHeight(60.0);
}

class _Addnewappbar extends State<AddnewAppBar> {
  // Set your preferred height

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const SizedBox(
                  width: 20,
                ),
                InkWell(
                  onTap: Navigator.of(context).pop,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(
                      "assets/back_arrow.png",
                      width: 17,
                      height: 12,
                      color: AppColors.text,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
                Text(
                  widget.title,
                  style: TextConstants.bodyTextStyle4.copyWith(
                    fontSize: 14,
                    color: Bw.deepBlue,
                  ),
                ),
                const SizedBox(
                  width: 15,
                ),
                const Icon(
                  Icons.circle,
                  size: 3,
                  color: AppColors.text,
                ),
                const SizedBox(
                  width: 15,
                ),
                Text(
                  "Add New",
                  style: TextConstants.bodyTextStyle1.copyWith(
                    fontSize: 14,
                    color: AppColors.text,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                //
                // SizedBox(
                //   // width: 245,
                //   // height: 33,
                //   // color: Colors.red,
                //   width: MediaQuery.of(context).size.shortestSide < 600
                //       ? 0.25 * screenWidth
                //       : 0.05 * screenWidth,
                //   height: MediaQuery.of(context).size.shortestSide < 600
                //       ? 0.08 * screenHeight
                //       : 0.05 * screenHeight,
                //
                //   child: Padding(
                //     padding: EdgeInsets.only(
                //       top: 0.007 * screenWidth,
                //       left: 0.02 * screenWidth,
                //     ),
                //     child: TextFormField(
                //       decoration: InputDecoration(
                //         hintText: "",
                //         border: const UnderlineInputBorder(
                //           borderSide: BorderSide(
                //               width: 1), // Adjust border width as needed
                //         ),
                //         contentPadding: EdgeInsets.symmetric(
                //           // horizontal: 5, vertical: 5
                //           horizontal:
                //               MediaQuery.of(context).size.shortestSide < 600
                //                   ? 0.001 * screenWidth
                //                   : 0.03 * screenWidth,
                //           vertical:
                //               MediaQuery.of(context).size.shortestSide < 600
                //                   ? 0.009 * screenWidth
                //                   : 0.03 * screenWidth,
                //         ),
                //         suffixIcon: IconButton(
                //           visualDensity: const VisualDensity(
                //             horizontal: -4,
                //             vertical: -4,
                //           ),
                //           padding: const EdgeInsets.only(left: 26),
                //           icon: const Icon(Icons.search),
                //           onPressed: () {
                //             // Add onPressed logic for search button
                //           },
                //         ),
                //       ),
                //       style: TextConstants.headingTextStyle1.copyWith(
                //         color: AppColors.searchfield.withOpacity(0.5),
                //         fontSize: MediaQuery.of(context).size.shortestSide < 600
                //             ? 0.022 * screenWidth
                //             : 0.05 * screenWidth,
                //       ),
                //     ),
                //   ),
                // ),
                //
                const SizedBox(
                  width: 30,
                ),
                InkWell(
                  onTap: () => selectAll(
                      isTemplate: widget.isTemplate,
                      type: widget.title,
                      depIndex: widget.depIndex,
                      callback: widget.callback,
                      refreshCallback: widget.refreshParentCallback),
                  child: Text(
                    "Select All".trr,
                    style: TextConstants.bodyTextStyle1.copyWith(
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 30,
                ),
                InkWell(
                  onTap: () => clearAll(
                      isTemplate: widget.isTemplate,
                      type: widget.title,
                      depIndex: widget.depIndex,
                      callback: widget.callback,
                      refreshCallback: widget.refreshParentCallback),
                  child: Text(
                    "Clear All".trr,
                    style: TextConstants.bodyTextStyle1.copyWith(
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            )

            // const SizedBox(
            //   width: 250,
            // ),
            //Spacer(),
          ],
        ),
      ),
    );
  }
}
