import 'package:flutter/material.dart';

class GeneralInformation extends StatelessWidget {
  const GeneralInformation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: Row(
              children: [
                // Label
                const Text(
                  "Property ID",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
               
                const SizedBox(width: 16),
              
                Expanded(
                  child: TextFormField(
                    decoration: const InputDecoration(
                  
                      hintText: 'Enter Property ID',
                    ),
                    // Handle the entered text using onChanged or controller
                    // onChanged: (value) {
                    //   // Handle the value change
                    // },
                  ),
                ),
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
