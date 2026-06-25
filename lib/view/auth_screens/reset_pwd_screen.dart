import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';
import 'package:suivre_paynew/custom_widgets/custom_button.dart';
import 'package:suivre_paynew/custom_widgets/custom_field.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/custom_widgets/custom_text.dart';
import 'package:suivre_paynew/view/main_screen.dart';
import 'package:suivre_paynew/view/popup_screens/success_popup_screen.dart';

import '../../apis/auth_apis.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String username;
  final String resetToken;

  const ResetPasswordScreen({
    super.key,
    required this.username,
    required this.resetToken,
  });

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  TextEditingController newPassword = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  Auth authcontroller = Get.find<Auth>();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.06),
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
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.arrow_back),
                      ),
                    ),
                  ),

                  SizedBox(height: h * 0.03),

                  /// 🔹 LOGO
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset(
                      "assets/images/logo.jpeg",
                      height: h * 0.06,
                    ),
                  ),

                  SizedBox(height: h * 0.03),

                  CustomText(
                    text: "Reset Password",
                    textFontSize: w * 0.06,
                    textFontWeight: FontWeight.bold,
                  ),

                  SizedBox(height: h * 0.04),

                  /// 🔹 CARD
                  Container(
                    padding: EdgeInsets.all(w * 0.05),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        AppFormFields.custTextFormOther(
                          context: context,
                          hintText: "New Password",
                          controller: newPassword,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter new password";
                            }
                            if (value.length < 6) {
                              return "Password must be at least 6 characters";
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: h * 0.02),
                        AppFormFields.custTextFormOther(
                          context: context,
                          hintText: "Confirm Password",
                          controller: confirmPassword,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter confirm password";
                            }
                            if (value != newPassword.text) {
                              return "Passwords do not match";
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: h * 0.05),

                  Obx(
                    () => AppButtons.solid(
                      context: context,
                      width: double.infinity,
                      text: authcontroller.loading.value
                          ? "Please Wait..."
                          : "Change Password",
                      onClicked: () async {
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }

                        bool success = await authcontroller.ForgotNewPwd(
                          username: widget.username,
                          reset_token: widget.resetToken,
                          newPassword: newPassword.text.trim(),
                          confirmPwd: confirmPassword.text.trim(),
                        );

                        if (success) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(authcontroller.message.value),
                              backgroundColor: Colors.green,
                            ),
                          );

                          CustomNavigator.pushReplacement(
                            context,
                            SuccessScreen(username: authcontroller.username.value,),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(authcontroller.message.value),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
