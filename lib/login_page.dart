import 'package:fabioo/forgot.dart';
import 'package:flutter/material.dart';

import 'color.dart';
import 'quarter.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  void _signin() {
    String email = _emailController.text;
    String password = _passwordController.text;

    // Password length validation
    if (email.isNotEmpty && password.length == 6) {
      // Navigate to the next page or perform other actions
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ForgetPage()),
      );
      // You can use Navigator to navigate to the next page
    } else {
      // Show an error message or perform other actions for invalid password length
      print("Invalid password length");
    }
  }

  @override
  Widget build(BuildContext context) {
    //double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
        double screenWidth = constraints.maxWidth;
        double screenHeight = constraints.maxHeight;
        double emailWidth = screenWidth *
            (MediaQuery.of(context).orientation == Orientation.portrait
                ? 0.3
                : 0.5);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipOval(
                  clipper: QuarterCircleClipper(),
                  child: Container(
                    width: (MediaQuery.of(context).size.shortestSide < 600)
                        ? 0.12 * screenWidth
                        : 0.2 * screenWidth,
                    height: (MediaQuery.of(context).size.shortestSide < 600)
                        ? 0.12 * screenWidth
                        : 0.2 * screenWidth,

                    // height:
                    //     0.15 * screenWidth, // Use a fraction of the screen width
                    color: AppColors.primary,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.12
                        : 0.25 * screenWidth,
                    top: screenHeight < 600 ? 0.05 : 0.01 * screenHeight,
                  ),
                  child: Image.asset(
                    "assets/logo.png",
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.2 * screenWidth
                        : 0.2 * screenWidth,
                    height: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.2 * screenHeight
                        : 0.3 * screenHeight,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        top: screenHeight < 600 ? 0.05 : 0.1 * screenHeight,
                        left: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.12
                            : 0.23 * screenWidth,
                      ),
                      child: Text(
                        "Your Email",
                        style: TextStyle(
                          fontSize:
                              MediaQuery.of(context).size.shortestSide < 600
                                  ? 0.025 * screenWidth
                                  : 0.03 * screenWidth,
                          color: AppColors.text,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        top: screenHeight < 600 ? 0.05 : 0.1 * screenHeight,
                        left: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.12
                            : 0.21 * screenWidth,
                      ),
                      child: Text(
                        "Password",
                        style: TextStyle(
                          fontSize:
                              MediaQuery.of(context).size.shortestSide < 600
                                  ? 0.025 * screenWidth
                                  : 0.03 * screenWidth,
                          color: AppColors.text,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsets.only(
                top: screenHeight < 600 ? 0.05 : 0.0 * screenHeight,
                left: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.12
                    : 0.23 * screenWidth,
              ),
              child: Row(
                children: [
                  Column(
                    children: [
                      Container(
                        height: 0.05 *
                            screenWidth, // Use a fraction of the screen width
                        width: 0.3 *
                            screenWidth, // Use a fraction of the screen width
                        child: TextFormField(
                          controller: _emailController,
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
                  Padding(
                    padding: EdgeInsets.only(top: 0, left: 0.033 * screenWidth),
                    child: Column(
                      children: [
                        Container(
                          height: 0.05 * screenWidth,
                          width: 0.3 * screenWidth,
                          child: TextFormField(
                            controller: _passwordController,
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
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Column(
                  children: [
                    Theme(
                      data: ThemeData(
                        checkboxTheme: const CheckboxThemeData(
                          shape: RoundedRectangleBorder(
                            // borderRadius: BorderRadius.circular(5.0)
                            side: BorderSide(
                              color: AppColors.text,
                            ),
                          ),
                        ),
                      ),
                      child: Padding(
                        padding:
                            EdgeInsets.only(top: 0, left: 0.175 * screenWidth),
                        child: Checkbox(

                          value: false,
                          onChanged: (value) {
                           
                          },
                          
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Column(
                      children: [
                        Text(
                          "Remember me",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding:
                          EdgeInsets.only(top: screenHeight < 600 ? 0.05 : 0.15 * screenHeight, left: 0.332 * screenWidth,),
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ForgetPage()),
                              );
                            },
                            child: const Text(
                              "Forgot Password?",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        top: screenHeight < 600 ? 0.05 : 0.15 * screenHeight,
                        left: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.12
                            : 0.35 * screenWidth,
                      ),
                      child: Container(
                        height: (MediaQuery.of(context).size.shortestSide < 600)
                            ? 0.12 * screenWidth
                            : 0.06 * screenWidth,
                        width: (MediaQuery.of(context).size.shortestSide < 600)
                            ? 0.12 * screenWidth
                            : 0.39 *
                                screenWidth, // Use a fraction of the screen width
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: AppColors.primary,
                        ),
                        child: Padding(
                          padding: EdgeInsets.only(
                            top:
                                screenHeight < 600 ? 0.05 : 0.02 * screenHeight,
                            left: MediaQuery.of(context).size.shortestSide < 600
                                ? 0.12
                                : 0.15 * screenWidth,
                          ),
                          child: GestureDetector(
                            onTap: _signin,
                            child: Text(
                              "Sign In",
                              style: TextStyle(
                                fontSize:
                                    MediaQuery.of(context).size.shortestSide <
                                            600
                                        ? 0.025 * screenWidth
                                        : 0.025 * screenWidth,
                                fontWeight: FontWeight.w800,
                                color: AppColors.text,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(
                top: screenHeight < 600 ? 0.05 : 0.0 * screenHeight,
                right: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.12
                    : 0.0 * screenWidth,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.asset(
                    "assets/dot-rectangle.png",
                    width: (MediaQuery.of(context).size.shortestSide < 600)
                        ? 0.12 * screenWidth
                        : 0.09 * screenWidth,
                    height: (MediaQuery.of(context).size.shortestSide < 600)
                        ? 0.12 * screenWidth
                        : 0.0 * screenWidth,
                  )
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
