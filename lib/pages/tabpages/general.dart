import 'package:flutter/material.dart';

class GeneralInformation extends StatelessWidget {
  const GeneralInformation({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 80),
              //first container
              //Property id
              child: Container(
                width: 310,
                height: 50,
                // color: Colors.blue,
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 25),
                      child: Text(
                        "Property ID",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 180,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: TextFormField(
                          decoration: const InputDecoration(
                            isDense: true,
                            hintText: "Location",
                            hintStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 0.5,
                color: Colors.red,
              ),
            ),
            //Type
            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 50,
                // color: Colors.blue,
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 25),
                      child: Text(
                        "Type",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 240,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: TextFormField(
                          decoration: const InputDecoration(
                            isDense: true,
                            hintText: "Type",
                            hintStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 0.5,
                color: Colors.red,
              ),
            ),
            //area
            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 50,
                // color: Colors.blue,
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 25),
                      child: Text(
                        "Area",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(
                        width: 240,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: TextFormField(
                          decoration: const InputDecoration(
                            isDense: true,
                            hintText: "Area",
                            hintStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 0.5,
                color: Colors.red,
              ),
            ),
            //date
            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 50,
                // color: Colors.blue,
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 25),
                      child: Text(
                        "Date",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(
                        width: 240,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: TextFormField(
                          decoration: const InputDecoration(
                            isDense: true,
                            hintText: "Date",
                            hintStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 0.5,
                color: Colors.red,
              ),
            ),
            //cep
            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 50,
                // color: Colors.blue,
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 25),
                      child: Text(
                        "Cep",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(
                        width: 220,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: TextFormField(
                          decoration: const InputDecoration(
                            isDense: true,
                            hintText: "Location",
                            hintStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 0.5,
                color: Colors.red,
              ),
            ),
            //street no
            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 50,
                // color: Colors.blue,
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 25),
                      child: Text(
                        "Street Number",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(
                     width: 150,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: TextFormField(
                          decoration: const InputDecoration(
                            isDense: true,
                            hintText: "Location",
                            hintStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 0.5,
                color: Colors.red,
              ),
            ),
//Neighborhood
            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 50,
                // color: Colors.blue,
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 25),
                      child: Text(
                        "Neighborhood",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 175,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: TextFormField(
                          decoration: const InputDecoration(
                            isDense: true,
                            hintText: "Area",
                            hintStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 0.5,
                color: Colors.red,
              ),
            ),
             Padding(
              padding: const EdgeInsets.only(left: 80),
              child: Container(
                width: 310,
                height: 10,
                // color: Colors.red,
              ),
            ),
            //second container
            // Container(
            //   width: 50,
            //   color: Colors.green,
            // ),
            /////3rd container
            // Column(
            //   children: [
            //     //Surveyor
            //     Container(
            //       width: 310,
            //       color: Colors.blue,
            //       child: Row(
            //         children: [
            //           const Padding(
            //             padding: EdgeInsets.only(top: 25),
            //             child: Text(
            //               "Surveyor",
            //               style: TextStyle(
            //                 fontSize: 14,
            //                 fontWeight: FontWeight.w600,
            //               ),
            //             ),
            //           ),
            //           const SizedBox(
            //             width: 185,
            //           ),
            //           Expanded(
            //             child: Padding(
            //               padding: const EdgeInsets.only(top: 20),
            //               child: TextFormField(
            //                 decoration: const InputDecoration(
            //                   isDense: true,
            //                   hintText: "Sao Paulo",
            //                   hintStyle: TextStyle(
            //                     fontSize: 12,
            //                     fontWeight: FontWeight.w400,
            //                   ),
            //                   border: InputBorder.none,
            //                 ),
            //               ),
            //             ),
            //           ),
            //           const Divider(
            //             height: 0,
            //           )
            //         ],
            //       ),
            //     ),
            //     //Purpose
            //     Container(
            //       width: 310,
            //       color: const Color.fromRGBO(33, 150, 243, 1),
            //       child: Row(
            //         children: [
            //           const Padding(
            //             padding: EdgeInsets.only(top: 25),
            //             child: Text(
            //               "Purpose",
            //               style: TextStyle(
            //                 fontSize: 14,
            //                 fontWeight: FontWeight.w600,
            //               ),
            //             ),
            //           ),
            //           const SizedBox(
            //             width: 190,
            //           ),
            //           Expanded(
            //             child: Padding(
            //               padding: const EdgeInsets.only(top: 20),
            //               child: TextFormField(
            //                 decoration: const InputDecoration(
            //                   isDense: true,
            //                   hintText: "Residental",
            //                   hintStyle: TextStyle(
            //                     fontSize: 12,
            //                     fontWeight: FontWeight.w400,
            //                   ),
            //                   border: InputBorder.none,
            //                 ),
            //               ),
            //             ),
            //           ),
            //           const Divider(
            //             height: 0,
            //           )
            //         ],
            //       ),
            //     ),
            //     //Furnished
            //     Container(
            //       width: 310,
            //       color: Colors.blue,
            //       child: Row(
            //         children: [
            //           const Padding(
            //             padding: EdgeInsets.only(top: 25),
            //             child: Text(
            //               "Furnished",
            //               style: TextStyle(
            //                 fontSize: 14,
            //                 fontWeight: FontWeight.w600,
            //               ),
            //             ),
            //           ),
            //           const SizedBox(
            //             width: 180,
            //           ),
            //           Expanded(
            //             child: Padding(
            //               padding: const EdgeInsets.only(top: 20),
            //               child: TextFormField(
            //                 decoration: const InputDecoration(
            //                   isDense: true,
            //                   hintText: "Sao Paulo",
            //                   hintStyle: TextStyle(
            //                     fontSize: 12,
            //                     fontWeight: FontWeight.w400,
            //                   ),
            //                   border: InputBorder.none,
            //                 ),
            //               ),
            //             ),
            //           ),
            //           const Divider(
            //             height: 0,
            //           )
            //         ],
            //       ),
            //     ),
            //     //real date
            //     Container(
            //       width: 310,
            //       color: Colors.blue,
            //       child: Row(
            //         children: [
            //           const Padding(
            //             padding: EdgeInsets.only(top: 25),
            //             child: Text(
            //               "Real Date",
            //               style: TextStyle(
            //                 fontSize: 14,
            //                 fontWeight: FontWeight.w600,
            //               ),
            //             ),
            //           ),
            //           const SizedBox(
            //             width: 155,
            //           ),
            //           Expanded(
            //             child: Padding(
            //               padding: const EdgeInsets.only(top: 20),
            //               child: TextFormField(
            //                 decoration: const InputDecoration(
            //                   isDense: true,
            //                   hintText: "08:30 MP",
            //                   hintStyle: TextStyle(
            //                     fontSize: 12,
            //                     fontWeight: FontWeight.w400,
            //                   ),
            //                   border: InputBorder.none,
            //                 ),
            //               ),
            //             ),
            //           ),
            //           Padding(
            //             padding: const EdgeInsets.only(top: 25),
            //             child: Image.asset(
            //               "assets/forwardbutton.png",
            //             ),
            //           ),
            //           const Divider(
            //             height: 0,
            //           )
            //         ],
            //       ),
            //     ),
            //     //city
            //     Container(
            //       width: 310,
            //       color: Colors.blue,
            //       child: Row(
            //         children: [
            //           const Padding(
            //             padding: EdgeInsets.only(top: 25),
            //             child: Text(
            //               "City",
            //               style: TextStyle(
            //                 fontSize: 14,
            //                 fontWeight: FontWeight.w600,
            //               ),
            //             ),
            //           ),
            //           const SizedBox(
            //             width: 220,
            //           ),
            //           Expanded(
            //             child: Padding(
            //               padding: const EdgeInsets.only(top: 20),
            //               child: TextFormField(
            //                 decoration: const InputDecoration(
            //                   isDense: true,
            //                   hintText: "Sao Paulo",
            //                   hintStyle: TextStyle(
            //                     fontSize: 12,
            //                     fontWeight: FontWeight.w400,
            //                   ),
            //                   border: InputBorder.none,
            //                 ),
            //               ),
            //             ),
            //           ),
            //           const Divider(
            //             height: 0,
            //           )
            //         ],
            //       ),
            //     ),
            //     //State
            //     Container(
            //       width: 310,
            //       color: Colors.blue,
            //       child: Row(
            //         children: [
            //           const Padding(
            //             padding: EdgeInsets.only(top: 25),
            //             child: Text(
            //               "State",
            //               style: TextStyle(
            //                 fontSize: 14,
            //                 fontWeight: FontWeight.w600,
            //               ),
            //             ),
            //           ),
            //           const SizedBox(
            //             width: 185,
            //           ),
            //           Expanded(
            //             child: Padding(
            //               padding: const EdgeInsets.only(top: 20),
            //               child: TextFormField(
            //                 decoration: const InputDecoration(
            //                   isDense: true,
            //                   hintText: "Residental",
            //                   hintStyle: TextStyle(
            //                     fontSize: 12,
            //                     fontWeight: FontWeight.w400,
            //                   ),
            //                   border: InputBorder.none,
            //                 ),
            //               ),
            //             ),
            //           ),
            //           const Divider(
            //             height: 0,
            //           )
            //         ],
            //       ),
            //     ),
            //     //Country
            //     Container(
            //       width: 310,
            //       color: Colors.blue,
            //       child: Row(
            //         children: [
            //           const Padding(
            //             padding: EdgeInsets.only(top: 25),
            //             child: Text(
            //               "Country",
            //               style: TextStyle(
            //                 fontSize: 14,
            //                 fontWeight: FontWeight.w600,
            //               ),
            //             ),
            //           ),
            //           const SizedBox(
            //             width: 172,
            //           ),
            //           Expanded(
            //             child: Padding(
            //               padding: const EdgeInsets.only(top: 20),
            //               child: TextFormField(
            //                 decoration: const InputDecoration(
            //                   isDense: true,
            //                   hintText: "Sao Paulo",
            //                   hintStyle: TextStyle(
            //                     fontSize: 12,
            //                     fontWeight: FontWeight.w400,
            //                   ),
            //                   border: InputBorder.none,
            //                 ),
            //               ),
            //             ),
            //           ),
            //           const Divider(
            //             height: 0,
            //           )
            //         ],
            //       ),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}


// Container(
//             width: 50, // Fixed width for the second section
//             color: Colors.green,
//             // Content for the second section (2:1:2 ratio)
//           ),
//           Container(
//             width: 310,
//             color: Colors.blue,
//           ),