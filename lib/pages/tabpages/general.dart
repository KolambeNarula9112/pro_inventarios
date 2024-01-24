// import 'package:flutter/material.dart';

// class GeneralInformation extends StatelessWidget {
//   const GeneralInformation({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           Expanded(
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(left: 80),
//                   child: Column(
//                     children: [
//                       //1
//                       Container(
//                         color: Colors.blue,
//                         width: 310,
//                         // height: 50,
//                         child: Row(
//                           children: [
//                             const Padding(
//                               padding: EdgeInsets.only(top: 5),
//                               child: Text(
//                                 "Property ID",
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 180,
//                             ),
//                             Expanded(
//                               child: Padding(
//                                 padding: const EdgeInsets.only(top: 0),
//                                 child: TextFormField(
//                                   decoration: const InputDecoration(
//                                     isDense: true,
//                                     hintText: "Location",
//                                     hintStyle: TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w400,
//                                     ),
//                                     border: InputBorder.none,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Container(
//                         width: 330,
//                         height: 1,
//                         color: Colors.red,
//                       ),
// //2
//                      Container(
//                         color: Colors.blue,
//                         width: 310,
//                         // height: 50,
//                         child: Row(
//                           children: [
//                             const Padding(
//                               padding: EdgeInsets.only(top: 5),
//                               child: Text(
//                                 "Property ID",
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 180,
//                             ),
//                             Expanded(
//                               child: Padding(
//                                 padding: const EdgeInsets.only(top: 0),
//                                 child: TextFormField(
//                                   decoration: const InputDecoration(
//                                     isDense: true,
//                                     hintText: "Location",
//                                     hintStyle: TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w400,
//                                     ),
//                                     border: InputBorder.none,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Container(
//                         width: 330,
//                         height: 1,
//                         color: Colors.red,
//                       ),
//                       //3
//                       Container(
//                         color: Colors.blue,
//                         width: 310,
//                         // height: 50,
//                         child: Row(
//                           children: [
//                             const Padding(
//                               padding: EdgeInsets.only(top: 5),
//                               child: Text(
//                                 "Property ID",
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 180,
//                             ),
//                             Expanded(
//                               child: Padding(
//                                 padding: const EdgeInsets.only(top: 0),
//                                 child: TextFormField(
//                                   decoration: const InputDecoration(
//                                     isDense: true,
//                                     hintText: "Location",
//                                     hintStyle: TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w400,
//                                     ),
//                                     border: InputBorder.none,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Container(
//                         width: 330,
//                         height: 1,
//                         color: Colors.red,
//                       ),
//                       //4
//                       Container(
//                         color: Colors.blue,
//                         width: 310,
//                         // height: 50,
//                         child: Row(
//                           children: [
//                             const Padding(
//                               padding: EdgeInsets.only(top: 5),
//                               child: Text(
//                                 "Property ID",
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 180,
//                             ),
//                             Expanded(
//                               child: Padding(
//                                 padding: const EdgeInsets.only(top: 0),
//                                 child: TextFormField(
//                                   decoration: const InputDecoration(
//                                     isDense: true,
//                                     hintText: "Location",
//                                     hintStyle: TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w400,
//                                     ),
//                                     border: InputBorder.none,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Container(
//                         width: 330,
//                         height: 1,
//                         color: Colors.red,
//                       ),
//                       //5
//                       Container(
//                         color: Colors.blue,
//                         width: 310,
//                         // height: 50,
//                         child: Row(
//                           children: [
//                             const Padding(
//                               padding: EdgeInsets.only(top: 5),
//                               child: Text(
//                                 "Property ID",
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 180,
//                             ),
//                             Expanded(
//                               child: Padding(
//                                 padding: const EdgeInsets.only(top: 0),
//                                 child: TextFormField(
//                                   decoration: const InputDecoration(
//                                     isDense: true,
//                                     hintText: "Location",
//                                     hintStyle: TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w400,
//                                     ),
//                                     border: InputBorder.none,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Container(
//                         width: 330,
//                         height: 1,
//                         color: Colors.red,
//                       ),
//                       //6
//                       Container(
//                         color: Colors.blue,
//                         width: 310,
//                         // height: 50,
//                         child: Row(
//                           children: [
//                             const Padding(
//                               padding: EdgeInsets.only(top: 5),
//                               child: Text(
//                                 "Property ID",
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 180,
//                             ),
//                             Expanded(
//                               child: Padding(
//                                 padding: const EdgeInsets.only(top: 0),
//                                 child: TextFormField(
//                                   decoration: const InputDecoration(
//                                     isDense: true,
//                                     hintText: "Location",
//                                     hintStyle: TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w400,
//                                     ),
//                                     border: InputBorder.none,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Container(
//                         width: 330,
//                         height: 1,
//                         color: Colors.red,
//                       ),
//                       //7
//                        Container(
//                         color: Colors.blue,
//                         width: 310,
//                         // height: 50,
//                         child: Row(
//                           children: [
//                             const Padding(
//                               padding: EdgeInsets.only(top: 5),
//                               child: Text(
//                                 "Property ID",
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 180,
//                             ),
//                             Expanded(
//                               child: Padding(
//                                 padding: const EdgeInsets.only(top: 0),
//                                 child: TextFormField(
//                                   decoration: const InputDecoration(
//                                     isDense: true,
//                                     hintText: "Location",
//                                     hintStyle: TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w400,
//                                     ),
//                                     border: InputBorder.none,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Container(
//                         width: 330,
//                         height: 1,
//                         color: Colors.red,
//                       ),
                      
//                     ],
//                   ),
//                 ),
//                 Container(
//                   width: 20,
//                   color: Colors.green,
//                   height: double.infinity,
//                 ),
//                 Container(
//                   width: 320,
//                   color: Colors.red,
//                   height: double.infinity,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

//      //second container
//             // Container(
//             //   width: 50,
//             //   color: Colors.green,
//             // ),
//             /////3rd container
//             // Column(
//             //   children: [
//             //     //Surveyor
//             //     Container(
//             //       width: 310,
//             //       color: Colors.blue,
//             //       child: Row(
//             //         children: [
//             //           const Padding(
//             //             padding: EdgeInsets.only(top: 25),
//             //             child: Text(
//             //               "Surveyor",
//             //               style: TextStyle(
//             //                 fontSize: 14,
//             //                 fontWeight: FontWeight.w600,
//             //               ),
//             //             ),
//             //           ),
//             //           const SizedBox(
//             //             width: 185,
//             //           ),
//             //           Expanded(
//             //             child: Padding(
//             //               padding: const EdgeInsets.only(top: 20),
//             //               child: TextFormField(
//             //                 decoration: const InputDecoration(
//             //                   isDense: true,
//             //                   hintText: "Sao Paulo",
//             //                   hintStyle: TextStyle(
//             //                     fontSize: 12,
//             //                     fontWeight: FontWeight.w400,
//             //                   ),
//             //                   border: InputBorder.none,
//             //                 ),
//             //               ),
//             //             ),
//             //           ),
//             //           const Divider(
//             //             height: 0,
//             //           )
//             //         ],
//             //       ),
//             //     ),
//             //     //Purpose
//             //     Container(
//             //       width: 310,
//             //       color: const Color.fromRGBO(33, 150, 243, 1),
//             //       child: Row(
//             //         children: [
//             //           const Padding(
//             //             padding: EdgeInsets.only(top: 25),
//             //             child: Text(
//             //               "Purpose",
//             //               style: TextStyle(
//             //                 fontSize: 14,
//             //                 fontWeight: FontWeight.w600,
//             //               ),
//             //             ),
//             //           ),
//             //           const SizedBox(
//             //             width: 190,
//             //           ),
//             //           Expanded(
//             //             child: Padding(
//             //               padding: const EdgeInsets.only(top: 20),
//             //               child: TextFormField(
//             //                 decoration: const InputDecoration(
//             //                   isDense: true,
//             //                   hintText: "Residental",
//             //                   hintStyle: TextStyle(
//             //                     fontSize: 12,
//             //                     fontWeight: FontWeight.w400,
//             //                   ),
//             //                   border: InputBorder.none,
//             //                 ),
//             //               ),
//             //             ),
//             //           ),
//             //           const Divider(
//             //             height: 0,
//             //           )
//             //         ],
//             //       ),
//             //     ),
//             //     //Furnished
//             //     Container(
//             //       width: 310,
//             //       color: Colors.blue,
//             //       child: Row(
//             //         children: [
//             //           const Padding(
//             //             padding: EdgeInsets.only(top: 25),
//             //             child: Text(
//             //               "Furnished",
//             //               style: TextStyle(
//             //                 fontSize: 14,
//             //                 fontWeight: FontWeight.w600,
//             //               ),
//             //             ),
//             //           ),
//             //           const SizedBox(
//             //             width: 180,
//             //           ),
//             //           Expanded(
//             //             child: Padding(
//             //               padding: const EdgeInsets.only(top: 20),
//             //               child: TextFormField(
//             //                 decoration: const InputDecoration(
//             //                   isDense: true,
//             //                   hintText: "Sao Paulo",
//             //                   hintStyle: TextStyle(
//             //                     fontSize: 12,
//             //                     fontWeight: FontWeight.w400,
//             //                   ),
//             //                   border: InputBorder.none,
//             //                 ),
//             //               ),
//             //             ),
//             //           ),
//             //           const Divider(
//             //             height: 0,
//             //           )
//             //         ],
//             //       ),
//             //     ),
//             //     //real date
//             //     Container(
//             //       width: 310,
//             //       color: Colors.blue,
//             //       child: Row(
//             //         children: [
//             //           const Padding(
//             //             padding: EdgeInsets.only(top: 25),
//             //             child: Text(
//             //               "Real Date",
//             //               style: TextStyle(
//             //                 fontSize: 14,
//             //                 fontWeight: FontWeight.w600,
//             //               ),
//             //             ),
//             //           ),
//             //           const SizedBox(
//             //             width: 155,
//             //           ),
//             //           Expanded(
//             //             child: Padding(
//             //               padding: const EdgeInsets.only(top: 20),
//             //               child: TextFormField(
//             //                 decoration: const InputDecoration(
//             //                   isDense: true,
//             //                   hintText: "08:30 MP",
//             //                   hintStyle: TextStyle(
//             //                     fontSize: 12,
//             //                     fontWeight: FontWeight.w400,
//             //                   ),
//             //                   border: InputBorder.none,
//             //                 ),
//             //               ),
//             //             ),
//             //           ),
//             //           Padding(
//             //             padding: const EdgeInsets.only(top: 25),
//             //             child: Image.asset(
//             //               "assets/forwardbutton.png",
//             //             ),
//             //           ),
//             //           const Divider(
//             //             height: 0,
//             //           )
//             //         ],
//             //       ),
//             //     ),
//             //     //city
//             //     Container(
//             //       width: 310,
//             //       color: Colors.blue,
//             //       child: Row(
//             //         children: [
//             //           const Padding(
//             //             padding: EdgeInsets.only(top: 25),
//             //             child: Text(
//             //               "City",
//             //               style: TextStyle(
//             //                 fontSize: 14,
//             //                 fontWeight: FontWeight.w600,
//             //               ),
//             //             ),
//             //           ),
//             //           const SizedBox(
//             //             width: 220,
//             //           ),
//             //           Expanded(
//             //             child: Padding(
//             //               padding: const EdgeInsets.only(top: 20),
//             //               child: TextFormField(
//             //                 decoration: const InputDecoration(
//             //                   isDense: true,
//             //                   hintText: "Sao Paulo",
//             //                   hintStyle: TextStyle(
//             //                     fontSize: 12,
//             //                     fontWeight: FontWeight.w400,
//             //                   ),
//             //                   border: InputBorder.none,
//             //                 ),
//             //               ),
//             //             ),
//             //           ),
//             //           const Divider(
//             //             height: 0,
//             //           )
//             //         ],
//             //       ),
//             //     ),
//             //     //State
//             //     Container(
//             //       width: 310,
//             //       color: Colors.blue,
//             //       child: Row(
//             //         children: [
//             //           const Padding(
//             //             padding: EdgeInsets.only(top: 25),
//             //             child: Text(
//             //               "State",
//             //               style: TextStyle(
//             //                 fontSize: 14,
//             //                 fontWeight: FontWeight.w600,
//             //               ),
//             //             ),
//             //           ),
//             //           const SizedBox(
//             //             width: 185,
//             //           ),
//             //           Expanded(
//             //             child: Padding(
//             //               padding: const EdgeInsets.only(top: 20),
//             //               child: TextFormField(
//             //                 decoration: const InputDecoration(
//             //                   isDense: true,
//             //                   hintText: "Residental",
//             //                   hintStyle: TextStyle(
//             //                     fontSize: 12,
//             //                     fontWeight: FontWeight.w400,
//             //                   ),
//             //                   border: InputBorder.none,
//             //                 ),
//             //               ),
//             //             ),
//             //           ),
//             //           const Divider(
//             //             height: 0,
//             //           )
//             //         ],
//             //       ),
//             //     ),
//             //     //Country
//             //     Container(
//             //       width: 310,
//             //       color: Colors.blue,
//             //       child: Row(
//             //         children: [
//             //           const Padding(
//             //             padding: EdgeInsets.only(top: 25),
//             //             child: Text(
//             //               "Country",
//             //               style: TextStyle(
//             //                 fontSize: 14,
//             //                 fontWeight: FontWeight.w600,
//             //               ),
//             //             ),
//             //           ),
//             //           const SizedBox(
//             //             width: 172,
//             //           ),
//             //           Expanded(
//             //             child: Padding(
//             //               padding: const EdgeInsets.only(top: 20),
//             //               child: TextFormField(
//             //                 decoration: const InputDecoration(
//             //                   isDense: true,
//             //                   hintText: "Sao Paulo",
//             //                   hintStyle: TextStyle(
//             //                     fontSize: 12,
//             //                     fontWeight: FontWeight.w400,
//             //                   ),
//             //                   border: InputBorder.none,
//             //                 ),
//             //               ),
//             //             ),
//             //           ),
//             //           const Divider(
//             //             height: 0,
//             //           )
//             //         ],
//             //       ),
//             //     ),
//             //   ],
//             // ),
// // Container(
// //             width: 50, // Fixed width for the second section
// //             color: Colors.green,
// //             // Content for the second section (2:1:2 ratio)
// //           ),
// //           Container(
// //             width: 310,
// //             color: Colors.blue,
// //           ),