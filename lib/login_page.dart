
import 'package:flutter/material.dart';

import 'color.dart';
import 'quarter.dart';

class ForgetPage extends StatefulWidget {
  const ForgetPage({super.key});

  @override
  State<ForgetPage> createState() => _ForgetPageState();
}

class _ForgetPageState extends State<ForgetPage> {

 // _ForgetPageState
 @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipOval(
                clipper: QuarterCircleClipper(),
                child: Container(
                  width: 0.12 * screenWidth, // Use a fraction of the screen width
                  height: 0.15 * screenWidth, // Use a fraction of the screen width
                  //color: AppColors.primary,
                ),
              ),
              Padding(
                padding:  EdgeInsets.only(left: 0.195 * screenWidth, top:0),
                child: Center(
                  child: Text(
                    "   Please Enter the Email Address\nWe will Send Your Reset Information",
                    style: TextStyle(
                      fontSize: 0.025 * screenWidth, // Use a fraction of the screen width
                      color: AppColors.text,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
            Padding(
              padding: EdgeInsets.only(top: 0.02 * screenWidth, left: 0.32 * screenWidth),
              child: Text(
                "Your Email",
                style: TextStyle(
                  fontSize: 0.02*screenWidth,
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 10,),
          Padding(
            padding:  EdgeInsets.only(top: 0, left: 0.32 * screenWidth),
            child: Row(
              children: [
                Container(
                  height: 0.05 * screenWidth, // Use a fraction of the screen width
                  width: 0.42 * screenWidth, // Use a fraction of the screen width
                  child: TextField(
                    textAlignVertical: TextAlignVertical.bottom,
                    decoration: InputDecoration(
                      hintText: 'Enter Your Email Address',
                      prefixIcon: Image.asset(
                        'assets/mail.png',
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: AppColors.text,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30,),
          Padding(
            padding: EdgeInsets.only(top: 0, left: 0.32 * screenWidth),
            child: Container(
              height: 0.05 * screenWidth, // Use a fraction of the screen width
                  width: 0.42 * screenWidth, // Use a fraction of the screen width
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.primary,
              ),
              child:  Center(
                child: Text(
                  "Reset Password",
                  style: TextStyle(
                    fontSize: 0.02 * screenWidth, // Use a fraction of the screen width
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                  ),
                ),
              ),
            ),
          ),
          Column(
            children: [
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 0.02 * screenWidth, left: 0.32 * screenWidth),
                    child: const Icon(Icons.arrow_back),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 0.02 * screenWidth, left: 0.01 * screenWidth),
                    child: Text(
                      "Back to Login",
                      style: TextStyle(
                        fontSize: 0.02 * screenWidth, // Use a fraction of the screen width
                        fontWeight: FontWeight.w600,
                        
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
          Padding(
            padding:  EdgeInsets.only(top: 0.01 * screenWidth, right: 0.05 * screenWidth),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.asset(
                  "assets/dot-rectangle.png",
                  width: 0.1 * screenWidth, // Use a fraction of the screen width
                  height: 0.052 * screenWidth, // Use a fraction of the screen width
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

  
//   @override
//   Widget build(BuildContext context) {
  
//     return Scaffold(
//         body: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 ClipOval(
//                   clipper: QuarterCircleClipper(),
//                   child: Container(
//                     width: 150,
//                     height: 150,
//                     color: AppColors.primary,
//                   ),
//                 ),
//                 //const SizedBox(width: 16), // Adjust spacing between the shape and text
//                 const Padding(
//                   padding: EdgeInsets.only(left: 110, top: 10),
//                   child: Center(
//                     child: Text(
//                       "    Please Enter the Email Address\nWe will Send Your Reset Information",
//                       style: TextStyle(
//                         fontSize: 20,
//                         color: AppColors.text,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const Padding(
//               padding: EdgeInsets.only(top: 0.0, left: 260),
//               child: Text(
//                 "Your Email",
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: AppColors.text,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(top: 10, left: 260),
//               child: Row(
//                 //crossAxisAlignment: CrossAxisAlignment.baseline,
//                 textBaseline: TextBaseline.alphabetic,
//                 children: [
//                   Container(
//                     height: 46,
//                     width: 350,
//                     child: TextField(
//                       maxLines: 1,
//                       textAlignVertical: TextAlignVertical.bottom,
//                       decoration: InputDecoration(
//                         hintText: 'Enter Your Email Address',
//                         // Set the hint text
//                         prefixIcon: Image.asset(
//                           'assets/mail.png',
//                         ),

//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide: const BorderSide(
//                             color: AppColors.text,
//                             // width: 1,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             // const SizedBox(height: 20,),
//             Padding(
//               padding: const EdgeInsets.only(top: 30.0, left: 260),
//               child: Container(
//                 width: 350,
//                 height: 50,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                   color: AppColors.primary,
//                 ),
//                 child: const Center(
//                   child: Text(
//                     "Reset Password",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w800,
//                       color: AppColors.text,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             const Column(
//               children: [
//                 Row(
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(top: 10.0, left: 260),
//                       child: Icon(Icons.arrow_back),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(top: 10.0, left: 10),
//                       child: Text(
//                         "Back to Login",
//                         style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     )
//                   ],
//                 )
//               ],
//             ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 13,right: 40),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   Image.asset("assets/dot-rectangle.png",
//                  )
//                 ],
//                             ),
//               )
//           ],
//         ),
//       );
    
//   }
// }
