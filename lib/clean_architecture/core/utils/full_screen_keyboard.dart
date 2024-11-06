import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/blue_white.dart';

// class FullScreenKeyboard extends StatefulWidget{
//   const FullScreenKeyboard({super.key});
//
//   @override
//   State<FullScreenKeyboard> createState() => _FullScreenKeyboard();
//
// }
//
// class _FullScreenKeyboard extends State<FullScreenKeyboard> {
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     throw UnimplementedError();
//   }
// }

void fullScreenKeyboard(
    BuildContext context, String initText, Function callBack) {
  showDialog(
    context: context,
    builder: (context) {
      TextEditingController txtCtrl = TextEditingController();
      txtCtrl.text = initText;
      return Scaffold(
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.all(2),
            child: Container(
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade800, width: 2),
                  borderRadius: BorderRadius.circular(5)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5.0),
                child: Container(
                  color: Colors.white,
                  child: Column(
                    children: [
                      //Expanded(child: Container()),
                      Row(
                        children: [
                          //const SizedBox(width: 10),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: TextField(
                                textCapitalization: TextCapitalization.sentences,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                ),
                                maxLines: null,
                                autofocus: true,
                                controller: txtCtrl,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: TextButton(
                                onPressed: () {
                                  callBack.call(txtCtrl.text);
                                  Get.back();
                                },
                                child: const Text(
                                  'Done',
                                  style: TextStyle(color: Bw.deepBlue),
                                )),
                          ),
                          //const SizedBox(width: 200),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ));
    },
  );
}
