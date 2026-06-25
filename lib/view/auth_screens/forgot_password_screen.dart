import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';
import 'package:suivre_paynew/custom_widgets/custom_button.dart';
import 'package:suivre_paynew/custom_widgets/custom_field.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/custom_widgets/custom_text.dart';
import 'package:suivre_paynew/view/auth_screens/forgot_otp_screen.dart';

import '../../apis/auth_apis.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<ForgotPasswordScreen> {

  final TextEditingController usernameController =
  TextEditingController();

  final Auth forgotController = Get.put(Auth());

  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {

    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),

      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: w * 0.06),

            child: Form(
              key: _formKey,

              child: Column(
                children: [

                  SizedBox(height: h * 0.03),

                  /// 🔹 BACK
                  Align(
                    alignment: Alignment.topLeft,
                    child: InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                          BorderRadius.circular(12),
                        ),
                        child:
                        const Icon(Icons.arrow_back),
                      ),
                    ),
                  ),

                  SizedBox(height: h * 0.03),

                  /// 🔹 LOGO
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(12),
                    ),
                    child: Image.asset(
                      "assets/images/logo.jpeg",
                      height: h * 0.06,
                    ),
                  ),

                  SizedBox(height: h * 0.03),

                  CustomText(
                    text: "Forgot Password",
                    textFontSize: w * 0.065,
                    textFontWeight: FontWeight.bold,
                  ),

                  SizedBox(height: h * 0.01),

                  CustomText(
                    text: "Enter your phone number",
                    textColor: AppColors.darkGray,
                  ),

                  SizedBox(height: h * 0.04),

                  /// 🔹 INPUT CARD
                  Container(
                    padding: EdgeInsets.all(w * 0.05),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(10),
                    ),

                    child:
                    AppFormFields.custTextFormOther(
                      maxLength: 10,
                      context: context,
                      hintText: "Enter Your User Name",
                      controller: usernameController,
                      prefixIcon: Icon(
                        Icons.person,
                        color: AppColors.primaryblue,
                      ),

                      /// ✅ VALIDATION (IMPORTANT)
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return "Enter User Name";
                        }

                        // if (value.length != 10) {
                        //   return "Enter valid 10-digit number";
                        // }

                        return null;
                      },
                    ),
                  ),

                  SizedBox(height: h * 0.05),

                  /// 🔹 BUTTON
                  Obx(() => AppButtons.solid(
                    isLoading:
                    forgotController.loading.value,
                    context: context,
                    text: "Send OTP",
                    width: double.infinity,

                    onClicked: () async {

                      // /// ✅ FORM VALIDATION
                      // if (!_formKey.currentState!
                      //     .validate()) {
                      //   return;
                      // }

                      bool success =
                      await forgotController
                          .ForgtPwd(

                        username: usernameController.text,
                      );

                      /// ✅ MESSAGE
                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        SnackBar(
                          content: Text(
                              forgotController
                                  .message.value),
                          backgroundColor: success
                              ? Colors.green
                              : Colors.red,
                        ),
                      );

                      /// ✅ NAVIGATION
                      if (success) {
                        CustomNavigator.push(
                          context,
                          ForgotOtpScreen(username: usernameController.text,),
                          transition:
                          TransitionType
                              .slideRight,
                        );
                      }
                    },
                  )),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}