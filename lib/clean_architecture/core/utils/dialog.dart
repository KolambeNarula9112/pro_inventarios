import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/blue_white.dart';

deleteDialog(
  BuildContext context,
  Function callBack,
) {
  return showDialog(
      context: context,
      builder: (context) {
        Widget cancelButton = TextButton(
          child: const Text("Cancel", style: TextStyle(color: Bw.deepBlue)),
          onPressed: () => Get.back(),
        );
        Widget continueButton = TextButton(
          child: const Text("Continue", style: TextStyle(color: Bw.deepBlue)),
          onPressed: () {
            // controller.deleteTemplate(
            //     template.id!);
            callBack.call();
            Get.back();
          },
        );
        // set up the AlertDialog
        AlertDialog alert = AlertDialog(
          title: const Text("Delete"),
          content: const Text("Are you sure you want to delete?"),
          actions: [
            cancelButton,
            continueButton,
          ],
        );

        return alert;
      });
}
