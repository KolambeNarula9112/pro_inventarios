import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

class GeneralInformation extends StatelessWidget {
  const GeneralInformation({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double containerWidth =
        screenWidth < 600 ? 500 : 360; // Adjust the width as needed
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
              left: screenWidth < 600 ? 40 : 90,
              right: screenWidth < 600 ? 40 : 30),
          child: Row(
            children: [
              Column(
                children: [
                  ///property id
                  Container(
                    width: containerWidth,
                    height: 60,
                    //color: Colors.green,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 5,
                            left: 10,
                          ),
                          child: Row(
                            children: [
                              const Text(
                                "Property ID ",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 14),
                              ),
                              const SizedBox(
                                width: 170,
                              ),
                              Expanded(
                                child: TextFormField(
                                  decoration: const InputDecoration(
                                    hintText: "Location",
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          color: Colors.black,
                          thickness: 1.0,
                          height: 1,
                        ),
                      ],
                    ),
                  ),
                  //type
                  Container(
                    width: containerWidth,
                    height: 60,
                    //color: Colors.green,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5, left: 10),
                          child: Row(
                            children: [
                              const Text(
                                "Type",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 14),
                              ),
                              const SizedBox(
                                width: 235,
                              ),
                              Expanded(
                                child: TextFormField(
                                  decoration: const InputDecoration(
                                    hintText: "Type",
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          color: Colors.black,
                          thickness: 1.0,
                          height: 1,
                        ),
                      ],
                    ),
                  ),
                  //type
                  Container(
                    width: containerWidth,
                    height: 60,
                    //color: Colors.green,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5, left: 10),
                          child: Row(
                            children: [
                              const Text(
                                "Area",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 14),
                              ),
                              const SizedBox(
                                width: 235,
                              ),
                              Expanded(
                                child: TextFormField(
                                  decoration: const InputDecoration(
                                    hintText: "Area",
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          color: Colors.black,
                          thickness: 1.0,
                          height: 1,
                        ),
                      ],
                    ),
                  ),
                  //date
                  Container(
                    width: containerWidth,
                    height: 60,
                    //color: Colors.green,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5, left: 10),
                          child: Row(
                            children: [
                              const Text(
                                "Date",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 14),
                              ),
                              const SizedBox(
                                width: 235,
                              ),
                              Expanded(
                                child: TextFormField(
                                  decoration: const InputDecoration(
                                    hintText: "Date",
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          color: Colors.black,
                          thickness: 1.0,
                          height: 1,
                        ),
                      ],
                    ),
                  ),
                  //cep
                  Container(
                    width: containerWidth,
                    height: 60,
                    //color: Colors.green,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5, left: 10),
                          child: Row(
                            children: [
                              const Text(
                                "Cep",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 14),
                              ),
                              const SizedBox(
                                width: 220,
                              ),
                              Expanded(
                                child: TextFormField(
                                  decoration: const InputDecoration(
                                    hintText: "Location",
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          color: Colors.black,
                          thickness: 1.0,
                          height: 1,
                        ),
                      ],
                    ),
                  ),
                  //street no
                  Container(
                    width: containerWidth,
                    height: 60,
                    //color: Colors.green,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5, left: 10),
                          child: Row(
                            children: [
                              const Text(
                                "Street Number",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 14),
                              ),
                              const SizedBox(
                                width: 170,
                              ),
                              Expanded(
                                child: TextFormField(
                                  decoration: const InputDecoration(
                                    hintText: "Type ",
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          color: Colors.black,
                          thickness: 1.0,
                          height: 1,
                        ),
                      ],
                    ),
                  ),
                  //neighbhood
                  Container(
                    width: containerWidth,
                    height: 80,
                    //color: Colors.green,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5, left: 10),
                          child: Row(
                            children: [
                              const Text(
                                "Neighborhood",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(
                                width: 173,
                              ),
                              Expanded(
                                child: TextFormField(
                                  decoration: const InputDecoration(
                                    hintText: "Area",
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          color: Colors.black,
                          thickness: 1.0,
                          height: 1,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              ///////////////////container 3
              Row(
                children: [
                  Container(
                    width: 17,
                    height: 445,
                    // color: Colors.blue,
                    child: Column(
                      //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        const Divider(
                          color: Colors.transparent,
                          height: 6,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                        const Divider(
                          color: Colors.transparent,
                          height: 3,
                        ),
                        Container(
                          width: 1,
                          height: 35,
                          color: AppColors.divider,
                        ),
                        const Divider(color: Colors.transparent, height: 2),
                        Container(
                          width: 13,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.text.withOpacity(0.1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              //Container 3
              Row(
                children: [
                  Column(
                    children: [
                      ///property id
                      Container(
                        width: containerWidth,
                        height: 60,
                        //color: Colors.green,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 5, left: 10),
                              child: Row(
                                children: [
                                  const Text(
                                    "Surveyor                          ",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                  const SizedBox(
                                    width: 90,
                                  ),
                                  Expanded(
                                    child: TextFormField(
                                      decoration: const InputDecoration(
                                        hintText: "Sao Paulo",
                                        hintStyle: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              color: Colors.black,
                              thickness: 1.0,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                      //Purpose
                      Container(
                        width: containerWidth,
                        height: 60,
                        //color: Colors.green,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 5, left: 10),
                              child: Row(
                                children: [
                                  const Text(
                                    "Purpose",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                  const SizedBox(
                                    width: 190,
                                  ),
                                  Expanded(
                                    child: TextFormField(
                                      decoration: const InputDecoration(
                                        hintText: "Residental",
                                        hintStyle: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              color: Colors.black,
                              thickness: 1.0,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                      //Furnsihed
                      Container(
                        width: containerWidth,
                        height: 60,
                        //color: Colors.green,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 5, left: 10),
                              child: Row(
                                children: [
                                  const Text(
                                    "Furnsihed",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                  const SizedBox(
                                    width: 180,
                                  ),
                                  Expanded(
                                    child: TextFormField(
                                      decoration: const InputDecoration(
                                        hintText: "Sao Paulo",
                                        hintStyle: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              color: Colors.black,
                              thickness: 1.0,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                      //date
                      Container(
                        width: containerWidth,
                        height: 60,
                        //color: Colors.green,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 5, left: 10),
                              child: Row(
                                children: [
                                  const Text(
                                    "Real Time",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                  const SizedBox(
                                    width: 170,
                                  ),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: TextFormField(
                                            decoration: const InputDecoration(
                                              hintText: "08:30MP",
                                              hintStyle: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w400,
                                              ),
                                              border: InputBorder.none,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 5),
                                          child: Image.asset(
                                            "assets/forwardbutton.png",
                                            width: 16,
                                            height: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              color: Colors.black,
                              thickness: 1.0,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                      //City
                      Container(
                        width: containerWidth,
                        height: 60,
                        //color: Colors.green,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 5, left: 10),
                              child: Row(
                                children: [
                                  const Text(
                                    "City",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                  const SizedBox(
                                    width: 220,
                                  ),
                                  Expanded(
                                    child: TextFormField(
                                      decoration: const InputDecoration(
                                        hintText: "Sao Paulo",
                                        hintStyle: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              color: Colors.black,
                              thickness: 1.0,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                      //street no
                      Container(
                        width: containerWidth,
                        height: 60,
                        //color: Colors.green,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 5, left: 10),
                              child: Row(
                                children: [
                                  const Text(
                                    "State",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                  const SizedBox(
                                    width: 210,
                                  ),
                                  Expanded(
                                    child: TextFormField(
                                      decoration: const InputDecoration(
                                        hintText: "Residental ",
                                        hintStyle: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              color: Colors.black,
                              thickness: 1.0,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                      //Country
                      Container(
                        width: containerWidth,
                        height: 80,
                        //color: Colors.green,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 5, left: 10),
                              child: Row(
                                children: [
                                  const Text(
                                    "Country",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 195,
                                  ),
                                  Expanded(
                                    child: TextFormField(
                                      decoration: const InputDecoration(
                                        hintText: "Sao Paulo",
                                        hintStyle: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              color: Colors.black,
                              thickness: 1.0,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
