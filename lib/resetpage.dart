import 'package:fabioo/inspector_page.dart';
import 'package:flutter/material.dart';

import 'color.dart';
import 'login_page.dart';
import 'quarter.dart';

class ResetPage extends StatefulWidget {
  const ResetPage({super.key});

  @override
  State<ResetPage> createState() => _ResetPageState();
}

class _ResetPageState extends State<ResetPage> {
  final TextEditingController _newpasswordController = TextEditingController();
  final TextEditingController _confirmpasswordController = TextEditingController();
  bool _isPasswordVisible = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
        double screenWidth = MediaQuery.of(context).size.width;
        double screenHeight = MediaQuery.of(context).size.height;
        double passwordfieldContainerwidth = screenWidth * 0.5;
        double passwordfieldContainerheight = screenHeight * 0.1;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipOval(
                  clipper: QuarterCircleClipper(),
                  child: Container(
                    width: (MediaQuery.of(context).size.shortestSide < 600)
                        ? 0.15 * screenWidth
                        : 0.2 * screenWidth,
                    height: (MediaQuery.of(context).size.shortestSide < 600)
                        ? 0.15 * screenWidth
                        : 0.2 * screenWidth,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(
                  width: (MediaQuery.of(context).size.shortestSide < 600)
                      ? 0.01 * screenWidth
                      : 0.2 * screenWidth,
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
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.shortestSide < 600
                        ? 100
                        : 0.25 * screenWidth,
                    top: screenHeight < 600 ? 0.05 : 0.01 * screenHeight,
                  ),
                  child: Text(
                    "Reset Your Password",
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.026 * screenWidth
                          : 0.03 * screenWidth,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    // right: 250,
                    right: MediaQuery.of(context).size.shortestSide < 600
                        ? 250
                        : 0.25 * screenWidth,
                  ),
                  child: Text(
                    "New Password",
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.015 * screenWidth
                          : 0.03 * screenWidth,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.shortestSide < 600
                        ? 80
                        : 0.25 * screenWidth,
                    top: MediaQuery.of(context).size.shortestSide < 600
                        ? 5
                        : 0.25 * screenWidth,
                  ),
                  child: Container(
                    width: passwordfieldContainerwidth,
                    height: passwordfieldContainerheight,
                    child: TextFormField(
                      controller: _newpasswordController,
                      obscureText: !_isPasswordVisible,
                      textAlignVertical: TextAlignVertical.bottom,
                      decoration: InputDecoration(
                        suffixIcon: GestureDetector(
                          onTap: () {
                            setState(() {
                              _isPasswordVisible = !_isPasswordVisible;
                            });
                          },
                          child: Icon(
                            _isPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal:
                              MediaQuery.of(context).size.shortestSide < 600
                                  ? 0.01 * screenWidth
                                  : 0.03 * screenWidth,
                          //50.0, // Adjust the horizontal padding
                          vertical:
                              MediaQuery.of(context).size.shortestSide < 600
                                  ? 0.02 * screenWidth
                                  : 0.03 * screenWidth,
                          //30.0, // Adjust the vertical padding
                        ),
                        hintText: '  * * * * * * * *',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: AppColors.text,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    // right: 250,
                    right: MediaQuery.of(context).size.shortestSide < 600
                        ? 190
                        : 0.25 * screenWidth,
                    top: MediaQuery.of(context).size.shortestSide < 600
                        ? 5
                        : 0.25 * screenWidth,
                  ),
                  child: Text(
                    "Confirm New Password",
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.015 * screenWidth
                          : 0.03 * screenWidth,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.shortestSide < 600
                        ? 80
                        : 0.25 * screenWidth,
                    top: MediaQuery.of(context).size.shortestSide < 600
                        ? 5
                        : 0.25 * screenWidth,
                  ),
                  child: Container(
                    width: passwordfieldContainerwidth,
                    height: passwordfieldContainerheight,
                    child: TextFormField(
                      controller: _confirmpasswordController,
                      obscureText: !_isPasswordVisible,
                      textAlignVertical: TextAlignVertical.bottom,
                      decoration: InputDecoration(
                        suffixIcon: GestureDetector(
                          onTap: () {
                            setState(() {
                              _isPasswordVisible = !_isPasswordVisible;
                            });
                          },
                          child: Icon(
                            _isPasswordVisible
                                 ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal:
                              MediaQuery.of(context).size.shortestSide < 600
                                  ? 0.01 * screenWidth
                                  : 0.03 * screenWidth,
                          //50.0, // Adjust the horizontal padding
                          vertical:
                              MediaQuery.of(context).size.shortestSide < 600
                                  ? 0.02 * screenWidth
                                  : 0.03 * screenWidth,
                          //30.0, // Adjust the vertical padding
                        ),
                        hintText: '  * * * * * * * *',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: AppColors.text,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.shortestSide < 600
                        ? 80
                        : 0.25 * screenWidth,
                    top: MediaQuery.of(context).size.shortestSide < 600
                        ? 30
                        : 0.25 * screenWidth,
                  ),
                  child: Container(
                    width: passwordfieldContainerwidth,
                    height: passwordfieldContainerheight,
                    // color: Colors.red,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.primary,
                    ),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      }, //_signin,
                      child: Center(
                        child: Text(
                          "Reset Password",
                          style: TextStyle(
                            fontSize:
                                MediaQuery.of(context).size.shortestSide < 600
                                    ? 0.023 * screenWidth
                                    : 0.035 * screenWidth,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      top: 0.02 * screenWidth, left: 0.3 * screenWidth),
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
                ),
                const SizedBox(
                  width: 330,
                ),
                Image.asset(
                  "assets/dot-rectangle.png",
                  width:
                      0.1 * screenWidth, // Use a fraction of the screen width
                  height:
                      0.05 * screenWidth, // Use a fraction of the screen width
                )
              ],
            ),
          ],
        );
      }),
    );
  }
}
