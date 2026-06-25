import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';
import 'package:suivre_paynew/custom_widgets/custom_button.dart';
import 'package:suivre_paynew/custom_widgets/custom_field.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/custom_widgets/custom_text.dart';
import 'package:suivre_paynew/view/auth_screens/forgot_password_screen.dart';
import 'package:suivre_paynew/view/auth_screens/register_screen.dart';
import 'package:suivre_paynew/view/main_screen.dart';

import '../../apis/auth_apis.dart';
import 'otp_verifyfor_login.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  Auth loginApiController = Get.put(Auth());
  @override
  final _formKey = GlobalKey<FormState>();

  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.06),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(height: h * 0.03),

                  /// 🔹 BACK BUTTON
                  Align(
                    alignment: Alignment.topLeft,
                    child: InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.arrow_back),
                      ),
                    ),
                  ),

                  /// 🔹 LOGO
                  SizedBox(height: h * 0.02),

                  /// 🔹 TITLE
                  CustomText(
                    text: "Welcome Back 👋",
                    textFontSize: w * 0.065,
                    textFontWeight: FontWeight.bold,
                  ),
                  SizedBox(height: h * 0.03),
                  Image.asset("assets/images/logo.jpeg", height: h * 0.06),
                  SizedBox(height: h * 0.03),

                  CustomText(
                    text: "Login to continue",
                    textFontSize: w * 0.042,
                    textFontWeight: FontWeight.bold,
                    textColor: AppColors.darkGray,
                  ),

                  SizedBox(height: h * 0.04),

                  /// 🔹 FORM CARD
                  Container(
                    padding: EdgeInsets.all(w * 0.05),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.07),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        AppFormFields.custTextFormOther(
                          autovalidateMode: AutovalidateMode.onUserInteraction,

                          isValid: RegExp(
                            r'^[a-zA-Z ]{3,}$',
                          ).hasMatch(userNameController.text),

                          onChanged: (value) {
                            setState(() {});
                          },

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter full name";
                            }

                            return null;
                          },
                          prefixIcon: Icon(
                            Icons.person,
                            color: AppColors.primaryblue,
                            size: w * 0.06,
                          ),
                          context: context,
                          hintText: "User Name",
                          borderRadius: 5,
                          controller: userNameController,
                        ),

                        SizedBox(height: h * 0.02),

                        AppFormFields.custTextFormOther(
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          onChanged: (value) {
                            setState(() {});
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter password";
                            }

                            return null;
                          },
                          prefixIcon: Icon(
                            Icons.lock,
                            color: AppColors.primaryblue,
                            size: w * 0.06,
                          ),
                          context: context,
                          hintText: "Password",
                          borderRadius: 5,
                          controller: passwordController,
                        ),
                        SizedBox(height: h * 0.015),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              CustomNavigator.push(
                                context,
                                ForgotPasswordScreen(),
                              );
                            },
                            child: CustomText(
                              text: "Forgot Password?",
                              textColor: AppColors.primaryblue,
                              textFontSize: w * 0.035,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: h * 0.04),

                  Obx(
                    () => AppButtons.solid(
                      isLoading: loginApiController.loading.value,
                      width: double.infinity,
                      context: context,
                      text: "Login",

                      onClicked: () async {
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }

                        bool success = await loginApiController.LoginApi(
                          Username: userNameController.text.trim(),
                          password: passwordController.text.trim(),
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(loginApiController.message.value),
                            backgroundColor: success
                                ? Colors.green
                                : Colors.red,
                          ),
                        );

                        if (success) {
                          CustomNavigator.push(
                            context,
                            OtpVerifyforLogin(),
                            transition: TransitionType.slideLeft,
                          );
                        }
                      },
                    ),
                  ),

                  SizedBox(height: h * 0.03),

                  /// 🔹 SIGNUP TEXT
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        text: "Don't have an account? ",
                        textColor: Colors.grey.shade600,
                      ),
                      GestureDetector(
                        onTap: () {
                          CustomNavigator.push(
                            context,
                            RegisterScreen(),
                            transition: TransitionType.slideLeft,
                          );
                        },
                        child: CustomText(
                          text: "Sign Up",
                          textColor: AppColors.primaryblue,
                          textFontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: h * 0.03),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
