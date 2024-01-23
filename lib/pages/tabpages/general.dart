import 'package:flutter/material.dart';

class GeneralInformation extends StatelessWidget {
  const GeneralInformation({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left:80),
            child: Container(
              width: 310,
              color: Colors.blue,
            ),
          ),
          Container(
            width: 50, // Fixed width for the second section
            color: Colors.green,
            // Content for the second section (2:1:2 ratio)
          ),
          Container(
            width: 310,
            color: Colors.blue,
          ),
        ],
      ),
    );
  }
}
// children: [
        //   Container(
        //     width: 500,
        //     height: 50,
        //     //color: Colors.red,
        //     child: Row(
        //       children: [
        //         const Text("Property Id"),
        //         const SizedBox(
        //           width: 130,
        //         ),
        //         Expanded(
        //           child: TextFormField(
        //             decoration: const InputDecoration(
        //               hintText: "Enter Property ID",
        //               border: InputBorder.none,
        //             ),
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),
        //   Padding(
        //     padding: const EdgeInsets.only(right: 150),
        //     child: Container(
        //       width: 500,
        //       height: 15,
        //       color: Colors.blue, 
        //     ),
        //   ),
        // ],
// body: Column(
      //   children: [
      //     Padding(
      //       padding: EdgeInsets.only(
      //         left: 0.1 * MediaQuery.of(context).size.width,
      //         //top: 0.02 * MediaQuery.of(context).size.width,
      //       ),
      //       child: Row(
      //         crossAxisAlignment: CrossAxisAlignment.start,
      //         children: [
      //           // Label with line
      //           Container(
      //             child: Column(
      //               children: [
      //                 Padding(
      //                   padding: EdgeInsets.only(
      //                     top: 0.005 * MediaQuery.of(context).size.width,
      //                   ),
      //                   child: const Text(
      //                     "Property ID",
      //                     style: TextStyle(
      //                       fontSize: 14,
      //                       fontWeight: FontWeight.w600,
      //                     ),
      //                   ),
      //                 ),
      //                 // Container(
      //                 //   height: 1,
      //                 //   width: 200,
      //                 //   color: Colors.red,
      //                 // ),
      //               ],
      //             ),
      //           ),

      //           const SizedBox(
      //             width: 10, // Adjust the spacing between text and TextFormField
      //           ),

      //           Expanded(
      //             child: TextFormField(
      //               decoration: const InputDecoration(
      //                 hintText: 'Enter Property ID',
      //                 hintStyle: TextStyle(
      //                   fontSize: 12,
      //                   fontWeight: FontWeight.w400,
      //                 ),
      //                 // focusedBorder: UnderlineInputBorder(
      //                 //   borderSide: BorderSide(color: Colors.red),
      //                 // ),
      //                 // enabledBorder: UnderlineInputBorder(
      //                 //   borderSide: BorderSide(color: Colors.red),
      //                 // ),
      //               ),
      //             ),
      //           ),
      //         ],
      //       ),
      //     ),
      //   ],
      // ),












// import 'package:flutter/material.dart';
// import 'package:flutter/material.dart';

// class GeneralInformation extends StatelessWidget {
//   const GeneralInformation({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           Padding(
//             padding: EdgeInsets.only(
//               left: 0.1 * MediaQuery.of(context).size.width,
//               //top: 0.02 * MediaQuery.of(context).size.width,
//             ),
//             child: Row(
//               children: [
//                 // Label with line
//                 Container(
//                   child: Column(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(
//                           top: 0.005 * MediaQuery.of(context).size.width,
//                         ),
//                         child: const Text(
//                           "Property ID",
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                       Container(
//                         height: 1,
//                         width: 200,
//                         color: Colors.red,
//                       ),
//                     ],
//                   ),
//                 ),

//                 Expanded(
//                   child: TextFormField(
//                     decoration: const InputDecoration(
//                         hintText: 'Enter Property ID',
//                         hintStyle: TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.w400,
//                         ),
//                         //border: InputBorder.none,
//                         focusedBorder: UnderlineInputBorder(
//                           borderSide: BorderSide(color: Colors.red),
//                         ),
//                         enabledBorder: UnderlineInputBorder(
//                             borderSide: BorderSide(color: Colors.red))),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         // crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           Padding(
//             padding: EdgeInsets.only(
//               left: 0.1 * MediaQuery.of(context).size.width,
//               top: 0.02 * MediaQuery.of(context).size.width,
//             ),
//             child: const Row(
//               children: [
//                 Text(
//                   "Property ID",
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
