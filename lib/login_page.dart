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
          double screenWidth = MediaQuery.of(context).size.width;
          // double screenHeight = constraints.maxHeight;
          double screenHeight = MediaQuery.of(context).size.height;
          double emailContainerHeight =
              screenHeight * 0.10; // 25% of the screen height
          double emailfieldContainerHeight =
              screenHeight * 0.25; // 75% of the screen height
          double emailfieldContainerWidth = screenWidth * 0.48;
          double ContainerWidth = screenWidth * 0.30;
          double ContainerHeight = screenHeight * 0.35;

          double passwordfieldContainerwidth = screenWidth * 0.2;
          double passwordfieldContainerheight = screenHeight * 0.22;
          // double emailWidth = screenWidth *
          //     (MediaQuery.of(context).orientation == Orientation.portrait
          //         ? 0.3
          //         : 0.5);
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
              const SizedBox(
                height: 30,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 280),
                child: Row(
                  children: [
                    Column(
                      children: [
                        Container(
                          height: ContainerHeight,
                          width: ContainerWidth,
                          //color: Colors.green,
                          child: Column(
                            children: [
                              Container(
                                height: emailContainerHeight,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        // color: Colors.blue,
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(left: 20),
                                          child: Text(
                                            "Your Email",
                                            style: TextStyle(
                                              //  fontSize: 50,
                                              fontSize: MediaQuery.of(context)
                                                          .size
                                                          .shortestSide <
                                                      600
                                                  ? 0.02 * screenWidth
                                                  : 0.03 * screenWidth,
                                              color: AppColors.text,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      width: emailfieldContainerWidth,
                                      //height: yellowContainerHeight,
                                      // color: Colors.yellow,

                                      child: TextFormField(
                                        controller: _emailController,
                                        textAlignVertical:
                                            TextAlignVertical.bottom,
                                        decoration: InputDecoration(
                                          hintText: 'Enter Your Email Address',
                                          prefixIcon: Image.asset(
                                            'assets/mail.png',
                                          ),
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                            horizontal:
                                                50.0, // Adjust the horizontal padding
                                            vertical:
                                                30.0, // Adjust the vertical padding
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(10),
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
                                children: [
                                  Column(
                                    children: [
                                      Theme(
                                        data: ThemeData(
                                          checkboxTheme:
                                              const CheckboxThemeData(
                                            shape: RoundedRectangleBorder(
                                              side: BorderSide(
                                                color: AppColors.text,
                                              ),
                                            ),
                                          ),
                                        ),
                                        child: Checkbox(
                                          value: false,
                                          onChanged: (value) {},
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    "Remember me",
                                    style: TextStyle(
                                      // fontSize: 14,
                                      fontSize: MediaQuery.of(context)
                                                  .size
                                                  .shortestSide <
                                              600
                                          ? 0.02 * screenWidth
                                          : 0.015 * screenWidth,
                                      color: AppColors.text,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      width: 30,
                    ),
                    Column(
                      children: [
                        Container(
                          height: ContainerHeight,
                          width: ContainerWidth,
                          // color: Colors.green,
                          child: Column(
                            children: [
                              Container(
                                height: emailContainerHeight,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        // color: Colors.blue,
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(left: 20),
                                          child: Text(
                                            "Password",
                                            style: TextStyle(
                                              //  fontSize: 50,
                                              fontSize: MediaQuery.of(context)
                                                          .size
                                                          .shortestSide <
                                                      600
                                                  ? 0.02 * screenWidth
                                                  : 0.03 * screenWidth,
                                              color: AppColors.text,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      width: passwordfieldContainerwidth,
                                      child: TextFormField(
                                        controller: _passwordController,
                                        obscureText: !_isPasswordVisible,
                                        textAlignVertical:
                                            TextAlignVertical.bottom,
                                        decoration: InputDecoration(
                                          suffixIcon: GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                _isPasswordVisible =
                                                    !_isPasswordVisible;
                                              });
                                            },
                                            child: Icon(
                                              _isPasswordVisible
                                                  ? Icons.visibility_outlined
                                                  : Icons
                                                      .visibility_off_outlined,
                                            ),
                                          ),
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                            horizontal:
                                                50.0, // Adjust the horizontal padding
                                            vertical:
                                                30.0, // Adjust the vertical padding
                                          ),
                                          hintText: '  * * * * * * * *',
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(10),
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
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Column(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const ForgetPage()),
                                          );
                                        },
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(top: 10),
                                          child: Text(
                                            "Forgot Password?",
                                            style: TextStyle(
                                              //fontSize: 14,
                                              fontSize: MediaQuery.of(context)
                                                          .size
                                                          .shortestSide <
                                                      600
                                                  ? 0.02 * screenWidth
                                                  : 0.015 * screenWidth,
                                              color: AppColors.text,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 500,
                    height: 100,
                    // color: Colors.red,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.primary,
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: screenHeight < 600 ? 0.05 : 0.02 * screenHeight,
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
                                MediaQuery.of(context).size.shortestSide < 600
                                    ? 0.025 * screenWidth
                                    : 0.035 * screenWidth,
                            fontWeight: FontWeight.w800,
                            color: AppColors.text,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
               Padding(
            padding:  EdgeInsets.only(top: 0.069 * screenWidth, right: 0.03 * screenWidth),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.asset(
                  "assets/dot-rectangle.png",
                  width:0.1 * screenWidth, // Use a fraction of the screen width
                  height:0.052 * screenWidth, // Use a fraction of the screen width
                )
              ],
            ),
          ),
            ],

          );
        },
      ),
    );
  }
}
