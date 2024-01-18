import 'package:flutter/material.dart';

import 'color.dart';

import 'login_page.dart';
import 'quarter.dart';
import 'resetpage.dart';

class OtpPagState extends StatefulWidget {
  const OtpPagState({super.key});

  @override
  State<OtpPagState> createState() => _OtpPagStateState();
}

class _OtpPagStateState extends State<OtpPagState> {
  final TextEditingController _otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
        double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipOval(
                clipper: QuarterCircleClipper(),
                child: Container(
                  width:
                      0.12 * screenWidth, // Use a fraction of the screen width
                  height:
                      0.15 * screenWidth, // Use a fraction of the screen width
                  color: AppColors.primary,
                ),
              ),
              GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Image.asset(
                    "assets/backarrow.png",
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.1 * screenWidth
                        : 0.2 * screenWidth,
                    height: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.05 * screenHeight
                        : 0.3 * screenHeight,
                  ),
                ),
              Padding(
                padding: EdgeInsets.only(left: 0.1 * screenWidth, top: 0),
                child: Center(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text:
                              "       Enter the Verification code we\n just to sent you on your ",
                          style: TextStyle(
                            fontSize: 0.025 * screenWidth,
                            color: AppColors.text,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextSpan(
                          text: "email address",
                          style: TextStyle(
                            fontSize: 0.025 * screenWidth,
                            color: AppColors.text,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
                top: 0.02 * screenWidth, left: 0.32 * screenWidth),
            child: Text(
              "OTP",
              style: TextStyle(
                fontSize: 0.02 * screenWidth,
                color: AppColors.text,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsets.only(top: 0, left: 0.32 * screenWidth),
            child: Row(
              children: [
                Container(
                  height:
                      0.05 * screenWidth, // Use a fraction of the screen width
                  width:
                      0.42 * screenWidth, // Use a fraction of the screen width
                  child: TextFormField(
                    //controller: _emailController,
                    //textAlignVertical: TextAlignVertical.center,
                    decoration: InputDecoration(
                      hintText: 'Enter Your Otp',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: AppColors.text,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 120, vertical: 10),
                      alignLabelWithHint: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          Padding(
            padding: EdgeInsets.only(top: 0, left: 0.32 * screenWidth),
            child: Container(
              height: 0.05 * screenWidth, // Use a fraction of the screen width
              width: 0.42 * screenWidth, // Use a fraction of the screen width
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.primary,
              ),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ResetPage(),
                    ),
                  );
                },
                child: Center(
                  child: Text(
                    "Verify",
                    style: TextStyle(
                      fontSize: 0.02 *
                          screenWidth, // Use a fraction of the screen width
                      fontWeight: FontWeight.w800,
                      color: AppColors.text,
                    ),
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
                    padding: EdgeInsets.only(
                        top: 0.02 * screenWidth, left: 0.32 * screenWidth),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: const Icon(
                        Icons.arrow_back,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                        top: 0.02 * screenWidth, left: 0.01 * screenWidth),
                    child: Text(
                      "Back to Login",
                      style: TextStyle(
                        fontSize: 0.02 *
                            screenWidth, // Use a fraction of the screen width
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
                top: 0.01 * screenWidth, right: 0.05 * screenWidth),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.asset(
                  "assets/dot-rectangle.png",
                  width:
                      0.1 * screenWidth, // Use a fraction of the screen width
                  height:
                      0.052 * screenWidth, // Use a fraction of the screen width
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
