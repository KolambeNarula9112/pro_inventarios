import 'package:fabioo/forgot.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'color.dart';
import 'inspector_page.dart';
import 'model/login.dart';
import 'quarter.dart';
import 'save_data.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = true;

  void _signin() async {
    String email = _emailController.text;
    String password = _passwordController.text;

    // Password length validation
    if (email.isNotEmpty && password.isNotEmpty && password.length == 6) {
      // Save user data to Hive
      User user = User()
        ..email = email
        ..password = password;
      await UserRepository.saveUser(user);

      // Navigate to the next page or perform other actions
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => Inspector(),
        ),
      );
    } else {
      // Show an error message or perform other actions for invalid password length
      print("Invalid password length");
    }
  }

  @override
  void initState() {
    super.initState();
    _checkStoredUser();
  }

  void _checkStoredUser() async {
    User? storedUser = await UserRepository.getUser();
    if (storedUser != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Inspector()),
      );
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
          double ContainerHeight = screenHeight * 0.40;

          double passwordfieldContainerwidth = screenWidth * 0.2;
          double passwordfieldContainerheight = screenHeight * 0.22;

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

                      // height:
                      //     0.15 * screenWidth, // Use a fraction of the screen width
                      color: AppColors.primary,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.shortestSide < 600
                          ? 250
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
                height: 5,
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.21 * screenWidth
                      : 0.2 * screenWidth,
                ),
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
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        left: MediaQuery.of(context)
                                                    .size
                                                    .shortestSide <
                                                600
                                            ? 0.02 * screenWidth
                                            : 20,
                                      ),
                                      child: Container(
                                        width: emailfieldContainerWidth,
                                        //height: yellowContainerHeight,
                                        // color: Colors.yellow,

                                        child: TextFormField(
                                          //keyboardType: TextInputType.emailAddress,

                                          controller: _emailController,
                                          textAlignVertical:
                                              TextAlignVertical.bottom,
                                          decoration: InputDecoration(
                                            hintText:
                                                'Enter Your Email Address',
                                            prefixIcon: Image.asset(
                                              'assets/mail.png',
                                            ),
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                              horizontal: MediaQuery.of(context)
                                                          .size
                                                          .shortestSide <
                                                      600
                                                  ? 0.01 * screenWidth
                                                  : 0.03 * screenWidth,
                                              //50.0, // Adjust the horizontal padding
                                              vertical: MediaQuery.of(context)
                                                          .size
                                                          .shortestSide <
                                                      600
                                                  ? 0.02 * screenWidth
                                                  : 0.03 * screenWidth,
                                              //30.0, // Adjust the vertical padding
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
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Flexible(
                                    child: Theme(
                                      data: ThemeData(
                                        checkboxTheme: const CheckboxThemeData(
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
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600
                                              ? 0.02 * screenWidth
                                              : 20),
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
                                                    ? Icons
                                                        .visibility_outlined
                                                    : Icons.visibility_off_outlined,
                                              ),
                                            ),
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                              horizontal: MediaQuery.of(context)
                                                          .size
                                                          .shortestSide <
                                                      600
                                                  ? 0.01 * screenWidth
                                                  : 0.03 * screenWidth,
                                              //50.0, // Adjust the horizontal padding
                                              vertical: MediaQuery.of(context)
                                                          .size
                                                          .shortestSide <
                                                      600
                                                  ? 0.02 * screenWidth
                                                  : 0.03 * screenWidth,
                                              //30.0, // Adjust the vertical padding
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
                                                  const ForgetPage(),
                                            ),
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
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.35 * screenWidth
                        : 0.35 * screenWidth, //500,
                    height: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.06 * screenWidth
                        : 0.06 * screenWidth, //100,
                    // color: Colors.red,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.primary,
                    ),
                    child: GestureDetector(
                      onTap: _signin,
                      child: Center(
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
                padding: EdgeInsets.only(
                    right: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.02 * screenWidth
                        : 20,
                    top: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.005 * screenWidth
                        : 90),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Image.asset(
                      "assets/dot-rectangle.png",
                      width: 0.1 *
                          screenWidth, // Use a fraction of the screen width
                      height: 0.052 *
                          screenWidth, // Use a fraction of the screen width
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
