import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mannai_user_app/constants/app_consts.dart';
import 'package:mannai_user_app/routing/app_router.dart';
import 'package:mannai_user_app/widgets/app_back.dart';
import 'package:mannai_user_app/widgets/buttons/primary_button.dart';
import 'package:mannai_user_app/widgets/inputs/app_text_field.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final loginController = TextEditingController();
  final emailController = TextEditingController();
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromRGBO(76, 149, 129, 1), // Top
              Colors.white.withOpacity(1.0), // Full white at bottom
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      AppCircleIconButton(
                        icon: Icons.arrow_back,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                // Logo
                SizedBox(
                  child: Center(
                    child: Image.asset(
                      "assets/icons/logo.png",
                      height: 146,
                      width: 152,
                    ),
                  ),
                ),
                SizedBox(height: 39),
                Container(
                  width: double.infinity,
                  height: 480,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      const Text(
                        "Welcome!",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 25),
                      AppTextField(
                        controller: emailController,
                        label: "Email Address",
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 15),
                      AppTextField(
                        controller: loginController,
                        label: "Password",
                      ),
                      const SizedBox(height: 3),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Checkbox(
                                value: isChecked,
                                onChanged: (bool? newValue) {
                                  setState(() {
                                    isChecked = newValue!;
                                  });
                                },
                              ),
                              const Text("Remember me"),
                            ],
                          ),
                          TextButton(
                            onPressed: () {
                              context.push(RouteNames.uploadcard);
                            },
                            child: const Text(
                              "Forgot Password?",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.btn_primery,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Buttons side by side
                      Row(
                        children: [
                          Expanded(
                            child: AppButton(
                              text: "Sign Up",
                              color: AppColors.button_secondary,
                              width: double.infinity,
                              onPressed: () {
                                context.push(RouteNames.Account);
                              },
                              height: 50,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: AppButton(
                              text: "Sign In",
                              color: const Color(0xFF0D5F48),
                              width: double.infinity,
                              onPressed: () {
                                context.push(RouteNames.accountverfy);
                              },
                              height: 50,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 1,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            "Or login with",
                            style: TextStyle(
                              fontSize: AppFontSizes.small,
                              color: Colors.grey,
                            ),
                          ),
                          SizedBox(width: 10),
                          Container(
                            height: 1,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _line(
                            Image.asset("assets/icons/google.png", height: 24),
                          ),
                          _line(
                            Image.asset(
                              "assets/icons/Facebook.png",
                              height: 24,
                            ),
                          ),
                          _line(
                            Image.asset("assets/icons/apple.png", height: 24),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _line(Widget child) {
    return Container(
      height: 48,
      width: 89,
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromARGB(255, 222, 220, 220)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(child: child),
    );
  }
}
