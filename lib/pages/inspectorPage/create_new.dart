// import 'package:fabioo/theme/color.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import '../../theme/theme.dart';
// import '../../widgets/drawer/drawer.dart';

// class CreateNew extends StatefulWidget {
//   const CreateNew({super.key});

//   @override
//   State<CreateNew> createState() => _CreateNewState();
// }

// class _CreateNewState extends State<CreateNew> {
//   @override
//   Widget build(BuildContext context) {
//     double screenWidth = MediaQuery.of(context).size.width;
//     double screenHeight = MediaQuery.of(context).size.height;
//     return Scaffold(
//       drawer: MyDrawer(),
//       appBar: AppBar(
//         // backgroundColor: Colors.red,
//         toolbarHeight: 40,
//         title: Row(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 Get.back(); // Use Get.back() to navigate back
//               },
//               child: Image.asset(
//                 "assets/back_arrow.png",
//                 width: MediaQuery.of(context).size.shortestSide < 600
//                     ? 0.04 * screenWidth
//                     : 0.05 * screenWidth,
//                 height: MediaQuery.of(context).size.shortestSide < 600
//                     ? 0.04 * screenHeight
//                     : 0.05 * screenHeight,
//               ),
//             ),
//             const SizedBox(
//               width: 20,
//             ),
//             Text(
//               "Create New",
//               style: TextConstants.bodyTextStyle4.copyWith(
//                 //fontSize: 18,
//                 fontSize: MediaQuery.of(context).size.shortestSide < 600
//                     ? 0.023 * screenWidth
//                     : 0.05 * screenWidth,
//               ),
//             ),
//           ],
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(
//               width: MediaQuery.of(context).size.shortestSide < 600
//                   ? 1 * screenWidth
//                   : 1 * screenWidth,
//               height: MediaQuery.of(context).size.shortestSide < 600
//                   ? 0.001 * screenHeight
//                   : 0.05 * screenHeight,
//               color: AppColors.line,
//             ),
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(
//                   width: 30,
//                 ),
//                 Column(
//                   children: [
//                     Container(
//                       width: 130,
//                       height: 180,
//                       //color: Colors.red,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(left: 45, top: 15),
//                             child: Text(
//                               "Profile",
//                               style: TextConstants.bodyTextStyle1.copyWith(
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ),
//                           const Padding(
//                             padding: EdgeInsets.only(
//                               left: 30,
//                               top: 5,
//                             ),
//                             child: CircleAvatar(
//                               radius: 33,
//                               backgroundColor: Colors.black,
//                               backgroundImage: AssetImage(
//                                 "assets/profile_pic.png",
//                               ),
//                             ),
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               left: 20,
//                               top: 10,
//                             ),
//                             child: GestureDetector(
//                               onTap: () {},
//                               child: Container(
//                                 width: 84,
//                                 height: 24,
//                                 // color: Colors.black,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(
//                                     3,
//                                   ),
//                                   border: Border.all(
//                                     color: AppColors.primary,
//                                   ),
//                                 ),
//                                 child: Center(
//                                   child: Text(
//                                     "Upload",
//                                     style:
//                                         TextConstants.bodyTextStyle1.copyWith(
//                                       fontSize: 12,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           )
//                         ],
//                       ),
//                     )
//                   ],
//                 ),
//                 //----------------------------------------------------------------
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     Container(
//                       width: 275,
//                       height: 190,
//                       //color: Colors.blue,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               top: 12,
//                             ),
//                             child: Text(
//                               "First Name",
//                               style: TextConstants.bodyTextStyle1.copyWith(
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 5,
//                           ),
//                           Container(
//                             width: 280,
//                             height:
//                                 MediaQuery.of(context).size.shortestSide < 600
//                                     ? 0.07 * screenHeight
//                                     : 0.13 * screenHeight,
//                             //color: AppColors.divider.withOpacity(0.1),
//                             decoration: BoxDecoration(
//                               color: AppColors.divider.withOpacity(0.1),
//                               border: Border.all(
//                                 color:
//                                     AppColors.divider, // Set border color here
//                                 width: 0.1 // Set border width here
//                               ),
//                             ),
//                             child: TextFormField(
//                               decoration: InputDecoration(
//                                 hintText: 'First Name',
//                                 hintStyle:
//                                     TextConstants.headingTextStyle1.copyWith(
//                                   // fontSize: 12,
//                                   fontSize:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.015 * screenWidth
//                                           : 0.02 * screenWidth,
//                                   color: AppColors.text.withOpacity(0.5),
//                                 ),
//                                 contentPadding: EdgeInsets.symmetric(
//                                   horizontal:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.015 * screenWidth
//                                           : 0.02 * screenWidth,
//                                   vertical:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.02 * screenWidth
//                                           : 0.03 * screenWidth,
//                                 ),
//                                 border: const OutlineInputBorder(
//                                   borderRadius: BorderRadius.all(
//                                     Radius.circular(5),
//                                   ),
//                                 ),
//                                 // border: OutlineInputBorder(
//                                 //   borderRadius: BorderRadius.circular(5),
//                                 //   borderSide: const BorderSide(
//                                 //     color: AppColors.divider,
//                                 //   ),
//                                 // ),
//                               ),
//                             ),
//                           ),
//                           // const SizedBox(
//                           //   height: 5,
//                           // ),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               top: 12,
//                             ),
//                             child: Text(
//                               "Phone No.",
//                               style: TextConstants.bodyTextStyle1.copyWith(
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 5,
//                           ),
//                           Container(
//                             width: 280,
//                             height:
//                                 MediaQuery.of(context).size.shortestSide < 600
//                                     ? 0.07 * screenHeight
//                                     : 0.13 * screenHeight,
//                             color: AppColors.divider.withOpacity(0.1),
//                             child: TextFormField(
//                               keyboardType: TextInputType.phone,
//                               decoration: InputDecoration(
//                                 contentPadding: EdgeInsets.symmetric(
//                                   horizontal:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.015 * screenWidth
//                                           : 0.02 * screenWidth,
//                                   vertical:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.02 * screenWidth
//                                           : 0.03 * screenWidth,
//                                 ),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(5),
//                                   borderSide: const BorderSide(
//                                     color: AppColors.text,
//                                   ),
//                                 ),
//                                 prefixText: "+91 ",
//                                 labelText: 'Phone number',
//                                 labelStyle:
//                                     TextConstants.headingTextStyle1.copyWith(
//                                   // fontSize: 12,
//                                   fontSize:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.015 * screenWidth
//                                           : 0.02 * screenWidth,
//                                   color: AppColors.text.withOpacity(0.5),
//                                 ),
//                                 hintStyle:
//                                     TextConstants.headingTextStyle1.copyWith(
//                                   // fontSize: 12,
//                                   fontSize:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.015 * screenWidth
//                                           : 0.02 * screenWidth,
//                                   color: AppColors.text.withOpacity(0.5),
//                                 ),
//                               ),
//                             ),
//                           ),

//                           Padding(
//                             padding: const EdgeInsets.only(
//                               top: 12,
//                             ),
//                             child: Text(
//                               "Email Address",
//                               style: TextConstants.bodyTextStyle1.copyWith(
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 5,
//                           ),
//                           Container(
//                             width: 280,
//                             height:
//                                 MediaQuery.of(context).size.shortestSide < 600
//                                     ? 0.07 * screenHeight
//                                     : 0.13 * screenHeight,
//                             color: AppColors.divider.withOpacity(0.1),
//                             child: TextFormField(
//                               // controller:
//                               //     controller.emailController,
//                               // textAlignVertical:
//                               //     TextAlignVertical.center,
//                               decoration: InputDecoration(
//                                 hintText: 'Email Address',
//                                 hintStyle:
//                                     TextConstants.headingTextStyle1.copyWith(
//                                   // fontSize: 12,
//                                   fontSize:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.015 * screenWidth
//                                           : 0.02 * screenWidth,
//                                   color: AppColors.text.withOpacity(0.5),
//                                 ),
//                                 contentPadding: EdgeInsets.symmetric(
//                                   horizontal:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.015 * screenWidth
//                                           : 0.02 * screenWidth,
//                                   vertical:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.02 * screenWidth
//                                           : 0.03 * screenWidth,
//                                 ),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(
//                                     5,
//                                   ),
//                                   borderSide: const BorderSide(
//                                     color: AppColors.text,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     )
//                   ],
//                 ),
// //-------------------------------------

//                 const SizedBox(
//                   width: 60,
//                 ),
//                 //----------------------------------------------------------------
//                 Column(
//                   children: [
//                     Container(
//                       width: 275,
//                       height: 190,
//                       //color: Colors.blue,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               top: 12,
//                             ),
//                             child: Text(
//                               "Surname Name",
//                               style: TextConstants.bodyTextStyle1.copyWith(
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 5,
//                           ),
//                           Container(
//                             width: 280,
//                             height:
//                                 MediaQuery.of(context).size.shortestSide < 600
//                                     ? 0.07 * screenHeight
//                                     : 0.13 * screenHeight,
//                             color: AppColors.divider.withOpacity(0.1),
//                             child: TextFormField(
//                               decoration: InputDecoration(
//                                 hintText: 'Surname Name',
//                                 hintStyle:
//                                     TextConstants.headingTextStyle1.copyWith(
//                                   // fontSize: 12,
//                                   fontSize:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.015 * screenWidth
//                                           : 0.02 * screenWidth,
//                                   color: AppColors.text.withOpacity(0.5),
//                                 ),
//                                 contentPadding: EdgeInsets.symmetric(
//                                   horizontal:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.015 * screenWidth
//                                           : 0.02 * screenWidth,
//                                   vertical:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.02 * screenWidth
//                                           : 0.03 * screenWidth,
//                                 ),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(5),
//                                   borderSide: const BorderSide(
//                                     color: AppColors.divider,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                           // const SizedBox(
//                           //   height: 5,
//                           // ),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                               top: 12,
//                             ),
//                             child: Text(
//                               "Status",
//                               style: TextConstants.bodyTextStyle1.copyWith(
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 5,
//                           ),
//                           Container(
//                             width: 280,
//                             height:
//                                 MediaQuery.of(context).size.shortestSide < 600
//                                     ? 0.07 * screenHeight
//                                     : 0.13 * screenHeight,
//                             color: AppColors.divider.withOpacity(0.1),
//                             child: TextFormField(
//                               decoration: InputDecoration(
//                                 hintText: 'Status',
//                                 hintStyle:
//                                     TextConstants.headingTextStyle1.copyWith(
//                                   // fontSize: 12,
//                                   fontSize:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.015 * screenWidth
//                                           : 0.02 * screenWidth,
//                                   color: AppColors.text.withOpacity(0.5),
//                                 ),
//                                 contentPadding: EdgeInsets.symmetric(
//                                   horizontal:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.015 * screenWidth
//                                           : 0.02 * screenWidth,
//                                   vertical:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.02 * screenWidth
//                                           : 0.03 * screenWidth,
//                                 ),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(5),
//                                   borderSide: const BorderSide(
//                                     color: AppColors.divider,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),

//                           Padding(
//                             padding: const EdgeInsets.only(
//                               top: 12,
//                             ),
//                             child: Text(
//                               "User Type",
//                               style: TextConstants.bodyTextStyle1.copyWith(
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 5,
//                           ),
//                           Container(
//                             width: 280,
//                             height:
//                                 MediaQuery.of(context).size.shortestSide < 600
//                                     ? 0.07 * screenHeight
//                                     : 0.13 * screenHeight,
//                             color: AppColors.divider.withOpacity(0.1),
//                             child: TextFormField(
//                               decoration: InputDecoration(
//                                 hintText: 'User Type',
//                                 hintStyle:
//                                     TextConstants.headingTextStyle1.copyWith(
//                                   // fontSize: 12,
//                                   fontSize:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.015 * screenWidth
//                                           : 0.02 * screenWidth,
//                                   color: AppColors.text.withOpacity(0.5),
//                                 ),
//                                 contentPadding: EdgeInsets.symmetric(
//                                   horizontal:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.015 * screenWidth
//                                           : 0.02 * screenWidth,
//                                   vertical:
//                                       MediaQuery.of(context).size.shortestSide <
//                                               600
//                                           ? 0.02 * screenWidth
//                                           : 0.03 * screenWidth,
//                                 ),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(
//                                     5,
//                                   ),
//                                   borderSide: const BorderSide(
//                                     color: AppColors.text,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     )
//                   ],
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.only(left: 115, top: 10),
//               child: Column(
//                 children: [
//                   Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Container(
//                         width: 610,
//                         height: 20,
//                         // color: Colors.green,
//                         child: Text(
//                           "Location",
//                           style: TextConstants.bodyTextStyle1.copyWith(
//                             fontSize: 12,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 0,
//                       ),
//                       Container(
//                         width: 610,
//                         height: 31,
//                         color: AppColors.divider.withOpacity(0.1),
//                         child: TextFormField(
//                           decoration: InputDecoration(
//                             hintText: 'Pin Your Location',
//                             hintStyle: TextConstants.headingTextStyle1.copyWith(
//                               // fontSize: 12,
//                               fontSize:
//                                   MediaQuery.of(context).size.shortestSide < 600
//                                       ? 0.015 * screenWidth
//                                       : 0.02 * screenWidth,
//                               color: AppColors.text.withOpacity(0.5),
//                             ),
//                             suffixIcon: Icon(
//                               Icons.location_on_outlined,
//                               color: AppColors.divider.withOpacity(0.5),
//                               size:
//                                   MediaQuery.of(context).size.shortestSide < 600
//                                       ? 0.03 * screenWidth
//                                       : 0.05 * screenWidth,
//                             ),
//                             contentPadding: EdgeInsets.symmetric(
//                               horizontal:
//                                   MediaQuery.of(context).size.shortestSide < 600
//                                       ? 0.015 * screenWidth
//                                       : 0.02 * screenWidth,
//                               vertical:
//                                   MediaQuery.of(context).size.shortestSide < 600
//                                       ? 0.02 * screenWidth
//                                       : 0.03 * screenWidth,
//                             ),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(
//                                 5,
//                               ),
//                               borderSide: const BorderSide(
//                                 color: AppColors.text,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(top: 30),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Container(
//                     width: 131,
//                     height: 42,
//                     // color: AppColors.primary,
//                     decoration: BoxDecoration(
//                       color: AppColors.primary,
//                       borderRadius: BorderRadius.circular(
//                         5,
//                       ),
//                     ),
//                     child: Center(
//                       child: Text(
//                         "Save",
//                         style: TextConstants.bodyTextStyle5.copyWith(
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
