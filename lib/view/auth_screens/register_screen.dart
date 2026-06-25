import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';
import 'package:suivre_paynew/custom_widgets/custom_button.dart';
import 'package:suivre_paynew/custom_widgets/custom_field.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/custom_widgets/custom_text.dart';
import 'package:suivre_paynew/view/auth_screens/login_screen.dart';
import 'package:suivre_paynew/view/auth_screens/otp_verification_screen.dart';

import '../../apis/auth_apis.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController mpinController = TextEditingController();
  Auth AuthapiController = Get.put(Auth());
  final _formKey = GlobalKey<FormState>();
  String? selectedRole;

  @override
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

                  SizedBox(height: h * 0.04),

                  /// 🔹 LOGO
                  Image.asset("assets/images/logo.jpeg", height: h * 0.06),

                  SizedBox(height: h * 0.02),

                  /// 🔹 TITLE
                  CustomText(
                    text: "Create Account ✨",
                    textFontSize: w * 0.065,
                    textFontWeight: FontWeight.bold,
                  ),

                  SizedBox(height: h * 0.01),

                  CustomText(
                    text: "Sign up to get started",
                    textFontSize: w * 0.04,
                    textColor: Colors.grey.shade600,
                  ),

                  SizedBox(height: h * 0.04),

                  /// 🔹 FORM CARD
                  Container(
                    padding: EdgeInsets.all(w * 0.05),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        /// FULL NAME
                        AppFormFields.custTextFormOther(
                          prefixIcon: Icon(
                            Icons.person,
                            color: AppColors.primaryblue,
                            size: w * 0.06,
                          ),
                          context: context,
                          hintText: "Full Name",
                          borderRadius: 5,
                          controller: nameController,
                          autovalidateMode: AutovalidateMode.onUserInteraction,

                          isValid: RegExp(
                            r'^[a-zA-Z ]{3,}$',
                          ).hasMatch(nameController.text),

                          onChanged: (value) {
                            setState(() {});
                          },

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter full name";
                            }

                            if (!RegExp(r'^[a-zA-Z ]{3,}$').hasMatch(value)) {
                              return "Enter valid name";
                            }

                            return null;
                          },
                        ),

                        SizedBox(height: h * 0.02),

                        /// EMAIL
                        AppFormFields.custTextFormOther(
                          prefixIcon: Icon(
                            Icons.email_outlined,
                            color: AppColors.primaryblue,
                            size: w * 0.06,
                          ),
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          isValid: RegExp(
                            r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                          ).hasMatch(emailController.text),

                          onChanged: (value) {
                            setState(() {});
                          },
                          context: context,
                          hintText: "Email Address",
                          borderRadius: 5,
                          controller: emailController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter Email Address";
                            }
                            if (!RegExp(
                              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                            ).hasMatch(value)) {
                              return "Enter valid email";
                            }

                            return null;
                          },
                        ),

                        SizedBox(height: h * 0.02),

                        /// PHONE
                        AppFormFields.custTextFormOther(
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          prefixIcon: Icon(
                            Icons.phone,
                            color: AppColors.primaryblue,
                            size: w * 0.06,
                          ),
                          context: context,
                          hintText: "Mobile Number",
                          borderRadius: 5,
                          maxLength: 10,
                          keyboardType: TextInputType.number,
                          controller: phoneController,
                          isValid: RegExp(
                            r'^[6-9]\d{9}$',
                          ).hasMatch(phoneController.text),

                          onChanged: (value) {
                            setState(() {});
                          },

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter Mobile Number";
                            }

                            if (!RegExp(r'^[6-9]\d{9}$').hasMatch(value)) {
                              return "Enter valid mobile number";
                            }

                            return null;
                          },
                        ),

                        SizedBox(height: h * 0.02),

                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade500),
                            borderRadius: BorderRadius.circular(5),
                            color: Colors.white,
                          ),
                          child: DropdownButtonFormField<String>(
                            value: selectedRole,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              prefixIcon: Icon(
                                Icons.business_center,
                                color: AppColors.primaryblue,
                                size: w * 0.06,
                              ),
                            ),
                            hint: CustomText(
                              text: "Select Role",
                              textColor:Colors.grey.shade400,textFontSize: w*0.04,
                            ),
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            items: const [
                              DropdownMenuItem(
                                value: "RETAILER",
                                child: Text("RETAILER"),
                              ),
                              DropdownMenuItem(
                                value: "DISTRIBUTOR",
                                child: Text("DISTRIBUTOR"),
                              ),
                              DropdownMenuItem(
                                value: "API PARTNER",
                                child: Text("API PARTNER"),
                              ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                selectedRole = value;
                              });
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please select a role";
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: h * 0.04),

                  Obx(
                    () => AppButtons.solid(
                      isLoading: AuthapiController.loading.value,
                      width: double.infinity,
                      context: context,
                      text: "Register",

                      onClicked: () async {
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }

                        bool success = await AuthapiController.registerApi(
                          fullname: nameController.text.trim(),
                          email: emailController.text.trim(),
                          mobile: phoneController.text.trim(),
                          Role: selectedRole.toString()
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(AuthapiController.message.value),
                            backgroundColor: success
                                ? Colors.green
                                : Colors.red,
                          ),
                        );

                        if (success) {
                          CustomNavigator.push(
                            context,
                            OtpVerificationScreen(
                              username: authcontroller.username.value,
                            ),
                            transition: TransitionType.slideRight,
                          );
                        }
                      },
                    ),
                  ),
                  SizedBox(height: h * 0.025),
                  // 🔹 LOGIN LINK
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        text: "Already have an account? ",
                        textColor: Colors.grey.shade600,
                      ),
                      GestureDetector(
                        onTap: () {
                          CustomNavigator.push(
                            context,
                            LoginScreen(),
                            transition: TransitionType.slideRight,
                          );
                        },
                        child: CustomText(
                          text: "Login",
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
