import 'dart:convert';

import 'package:fabioo/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({Key? key});

  Future<List<Map<String, dynamic>>> _loadItems() async {
    String jsonString = await rootBundle.loadString('assets/navigation.json');
    List<Map<String, dynamic>> items =
        List<Map<String, dynamic>>.from(json.decode(jsonString)['items']);
    return items;
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Drawer(
      width: 0.2 * screenWidth,
      child: FutureBuilder(
        future: _loadItems(),
        builder: (context, AsyncSnapshot<List<Map<String, dynamic>>> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Container();
          } else if (snapshot.hasError) {
            print("Error loading data: ${snapshot.error}");
            return const Text('Error loading data');
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Text('No data available');
          }

          List<Map<String, dynamic>> items = snapshot.data!;

          return Column(
            children: [
              Container(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.2 * screenWidth
                    : 0.05 * screenWidth,
                height: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.173 * screenHeight
                    : 0.05 * screenHeight,
                child: const Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        top: 10,
                      ),
                      child: CircleAvatar(
                        radius: 18,
                        backgroundImage: AssetImage("assets/profile_pic.png"),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      'Daniel Christiania',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                color: AppColors.line.withOpacity(0.3),
                height: 10,
              ),
              for (var item in items)
                Column(
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 20.0, top: 15, bottom: 10),
                          child: _getIconData(
                            item['icon'],

                          ),
                        ),
                        // const SizedBox(
                        //   width: 8,
                        // ),
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 10.0, top: 15, bottom: 10),
                          child: Text(
                            item['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      color: AppColors.line.withOpacity(0.3),
                      height: 0,
                      indent: 20,
                      endIndent: 20,
                    ),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }
}

Widget _getIconData(String iconName) {
  switch (iconName) {
    case 'assignment':
      return Image.asset('assets/inspection_search.png', width: 16, height: 16);
    case 'calendar_today':
      return Image.asset('assets/calendar.png', width: 16, height: 16);
    case 'headset':
      return Image.asset('assets/support.png', width: 16, height: 16);
    case 'settings':
      return Image.asset('assets/settings.png', width: 16, height: 16);
    case 'lock_open':
      return Image.asset('assets/resetpassword.png', width: 16, height: 16);
    default:
      return Image.asset('assets/error_icon.png', width: 16, height: 16);
  }
}
//               for (var item in items)
//                 Column(
//                   children: [
//                     ListTile(
//                       dense: true,
//                       //contentPadding: EdgeInsets.symmetric(vertical: 0),
//                       leading: Icon(
//                         _getIconData(
//                           item['icon'],
//                         ),
//                         size: 16,
//                       ),
//                       title: Text(
//                         item['name'],
//                         style: const TextStyle(
//                           fontWeight: FontWeight.w500,
//                           fontSize: 10,
//                         ),
//                       ),
//                       onTap: () {
//                         Navigator.pushNamed(
//                           context,
//                           item['route'],
//                         );
//                       },
//                     ),
                    
//                   ],
//                 ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

