import 'package:fabioo/routes.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_widget_cache.dart';

import '../../../component/camera/camera_modeule.dart';
import '../../../widgets/appbar.dart';
import '../../../widgets/drawer.dart';

class Dependencies extends StatefulWidget {
  const Dependencies({super.key});

  @override
  State<Dependencies> createState() => _DependenciesState();
}

class _DependenciesState extends State<Dependencies> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      // Replace Get.toNamed() with your navigation logic
      Get.toNamed(RoutesClass.dependency);
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: const MyAppBar(
        title: "",
      ),
      drawer: const MyDrawer(),
      body: SingleChildScrollView(
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: 0.09 * screenWidth,
                    top: 0.01 * screenWidth,
                  ),
                  child: Container(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.6 * screenWidth
                        : 0.05 * screenWidth,
                    height: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.075 * screenHeight
                        : 0.05 * screenHeight,
                    // color: Colors.green,
                    child: Text(
                      "Description",
                      style: TextStyle(
                        fontSize: 0.015 * screenWidth,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: 0.09 * screenWidth,
                  ),
                  child: Container(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.6 * screenWidth
                        : 0.05 * screenWidth,
                    height: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.18 * screenHeight
                        : 0.05 * screenHeight,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      border: Border.all(
                        color: AppColors.divider.withOpacity(0.5),
                      ),
                    ),
                    child: TextField(
                      maxLines: 4,
                      minLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Write Description',
                        hintStyle: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: AppColors.text.withOpacity(0.3),
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.only(
                          left: 10,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: 0.09 * screenWidth,
                    top: 0.005 * screenHeight,
                  ),
                  child: Container(
                    width: 510,
                    //color: Colors.amber,
                    child: CameraModule(),
                  ),
                ),
              ],
            ),
            const SizedBox(
              width: 83,
            ),
            Column(
              children: [
                Container(
                  color: AppColors.dependency,
                  width: 180,
                  height: 320,
                  child: ListView(
                    children: [
                      ListTile(
                        contentPadding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 12,
                          vertical: -10,
                        ),
                        visualDensity: const VisualDensity(
                          horizontal: 0,
                          vertical: -4,
                        ),
                        title: const Text(
                          'Dependencies',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        trailing: Image.asset(
                          "assets/navigation.png",
                          height: 32,
                          width: 32,
                        ),
                      ),
                      const Divider(
                        color: AppColors.white,
                        height: 0,
                      ),
                      const ListTile(
                        visualDensity: VisualDensity(
                          horizontal: 0,
                          vertical: -4,
                        ),
                        title: Text(
                          'Sale TV',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          size: 12,
                          color: AppColors.white,
                        ),
                      ),
                     const Divider(
                        color: AppColors.white,
                        height: 0,
                      ),
                      const ListTile(
                        visualDensity: VisualDensity(
                          horizontal: 0,
                          vertical: -4,
                        ),
                        title: Text(
                          'Bedroom 2',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          size: 12,
                          color: AppColors.white,
                        ),
                      ), const Divider(
                        color: AppColors.white,
                        height: 0,
                      ),
                      const ListTile(
                        visualDensity: VisualDensity(
                          horizontal: 0,
                          vertical: -4,
                        ),
                        title: Text(
                          'Kitchen',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          size: 12,
                          color: AppColors.white,
                        ),
                      ), const Divider(
                        color: AppColors.white,
                        height: 0,
                      ),
                      const ListTile(
                        visualDensity: VisualDensity(
                          horizontal: 0,
                          vertical: -4,
                        ),
                        title: Text(
                          'Bathroom 1',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          size: 12,
                          color: AppColors.white,
                        ),
                      ),
                       const Divider(
                        color: AppColors.white,
                        height: 0,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.only(
//                     left: 0.09 * screenWidth,
//                     top: 0.01 * screenWidth,
//                   ),
//                   child: Container(
//                     // width: 477,
//                     // height: 25,
//                     width: MediaQuery.of(context).size.shortestSide < 600
//                         ? 0.6 * screenWidth
//                         : 0.05 * screenWidth,
//                     height: MediaQuery.of(context).size.shortestSide < 600
//                         ? 0.075 * screenHeight
//                         : 0.05 * screenHeight,

//                     child: Text(
//                       "Description",
//                       style: TextStyle(
//                         fontSize: 0.015 * screenWidth,
//                         //fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.text,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             // Padding(
//             //   padding: EdgeInsets.only(
//             //     left: 0.09 * screenWidth,
//             //   ),
//             //   child: Row(
//             //     children: [
//             //       Container(
//             //         width: MediaQuery.of(context).size.shortestSide < 600
//             //             ? 0.6 * screenWidth
//             //             : 0.05 * screenWidth,
//             //         height: MediaQuery.of(context).size.shortestSide < 600
//             //             ? 0.18 * screenHeight
//             //             : 0.05 * screenHeight,
//             //         // height: 73,
//             //         decoration: BoxDecoration(
//             //           borderRadius: BorderRadius.circular(
//             //             3,
//             //           ),
//             //           border: Border.all(
//             //             color: AppColors.divider.withOpacity(0.5),
//             //           ),
//             //         ),
//             //         child: TextField(
//             //           maxLines: 4,
//             //           minLines: 3,
//             //           decoration: InputDecoration(
//             //             hintText: 'Write Decsription',
//             //             hintStyle: TextStyle(
//             //               fontSize: 10,
//             //               fontWeight: FontWeight.w400,
//             //               color: AppColors.text.withOpacity(
//             //                 0.3,
//             //               ),
//             //             ),
//             //             border: InputBorder.none,
//             //             contentPadding: const EdgeInsets.only(
//             //               left: 10,
//             //             ),
//             //           ),
//             //         ),
//             //       ),
//             //     ],
//             //   ),
//             // ),
//             // Padding(
//             //   padding: EdgeInsets.only(
//             //     left: 0.09 * screenWidth,
//             //     top: 0.05 * screenHeight,
//             //   ),
//             //   child: Row(
//             //     children: [
//             //       CameraModule(),
//             //     ],
//             //   ),
//             // )
//           ],
//         ),
//       ),
//     );
//   }
// }
