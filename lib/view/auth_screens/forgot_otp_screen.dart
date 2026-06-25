import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';
import 'package:suivre_paynew/custom_widgets/custom_button.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/custom_widgets/custom_text.dart';
import 'package:suivre_paynew/view/auth_screens/reset_pwd_screen.dart';
import 'package:suivre_paynew/view/popup_screens/success_popup_screen.dart';

import '../../apis/auth_apis.dart';

class ForgotOtpScreen extends StatefulWidget {
  final String username;

  const ForgotOtpScreen({super.key, required this.username});

  @override
  State<ForgotOtpScreen> createState() => _ForgotOtpScreenState();
}

Auth authcontroller = Get.find<Auth>();

class _ForgotOtpScreenState extends State<ForgotOtpScreen> {
  String mobileOtp = "";
  String emailOtp = "";

  bool isMobileVerified = false;
  bool isEmailVerified = false;

  void showMessage(String message, {bool isError = true}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  String? validateOtp(String otp) {
    if (otp.isEmpty) {
      return "OTP cannot be empty";
    } else if (otp.length < 6) {
      return "Enter complete 6-digit OTP";
    } else if (!RegExp(r'^[0-9]+$').hasMatch(otp)) {
      return "OTP must be numeric";
    }
    return null;
  }

  Future<void> verifyMobileOtp() async {
    if (isMobileVerified) {
      showMessage("Mobile already verified", isError: false);
      return;
    }

    String? error = validateOtp(mobileOtp);

    if (error != null) {
      showMessage(error);
      return;
    }

    bool success = await authcontroller.MobileOtpverify(
      username: widget.username,
      mobileOtp: mobileOtp,
    );

    if (success) {
      setState(() {
        isMobileVerified = true;
      });

      showMessage(
        authcontroller.message.value,
        isError: false,
      );
    } else {
      showMessage(authcontroller.message.value);
    }
  }

  Future<void> verifyEmailOtp() async {
    if (isEmailVerified) {
      showMessage("Email already verified", isError: false);
      return;
    }

    String? error = validateOtp(emailOtp);

    if (error != null) {
      showMessage(error);
      return;
    }

    bool success = await authcontroller.EmailOtpverify(
      username: widget.username,
      emailOtp: emailOtp,
    );

    if (success) {
      setState(() {
        isEmailVerified = true;
      });

      showMessage(
        authcontroller.message.value,
        isError: false,
      );
    } else {
      showMessage(authcontroller.message.value);
    }
  }

  var _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(w * 0.05),

        child: Obx(
              () => AppButtons.solid(
            width: double.infinity,
            context: context,

            text: authcontroller.loading.value
                ? "Please Wait..."
                : "Confirm & Proceed",

                onClicked: () async {
                  if (!isMobileVerified) {
                    showMessage("Please verify Mobile OTP");
                    return;
                  }

                  if (!isEmailVerified) {
                    showMessage("Please verify Email OTP");
                    return;
                  }

                  bool success = await authcontroller.ForgtOtpverify(
                    username: widget.username,
                    otp: mobileOtp,
                    email_otp: emailOtp,
                  );

                  if (success) {
                    CustomNavigator.push(
                      context,
                      ResetPasswordScreen(username: widget.username, resetToken: authcontroller.resetToken.value,),
                      transition: TransitionType.slideRight,
                    );
                  } else {
                    showMessage(authcontroller.message.value);
                  }
                },
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.06),
            child: Form(
              key: _formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: h * 0.03),


                  InkWell(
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

                  SizedBox(height: h * 0.03),

                  Center(
                    child: Column(
                      children: [
                        Image.asset(
                          "assets/images/logo.jpeg",
                          height: h * 0.06,
                        ),

                        SizedBox(height: h * 0.015),

                        CustomText(
                          text: "OTP Verification 🔐",
                          textFontSize: w * 0.06,
                          textFontWeight: FontWeight.bold,
                        ),

                        SizedBox(height: h * 0.005),

                        CustomText(
                          text: "Secure your account",
                          textFontSize: w * 0.04,
                          textColor: Colors.grey,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: h * 0.04),

                  Container(
                    padding: EdgeInsets.all(w * 0.05),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              text: "Mobile Verification",
                              textFontSize: w * 0.045,
                              textFontWeight: FontWeight.bold,
                            ),

                            if (isMobileVerified)
                              const Icon(Icons.verified, color: Colors.green),
                          ],
                        ),

                        SizedBox(height: h * 0.005),

                        CustomText(
                          text: "OTP sent to +91******",
                          textFontSize: w * 0.035,
                          textColor: Colors.grey,
                        ),

                        SizedBox(height: h * 0.02),

                        PinCodeTextField(
                          appContext: context,
                          length: 6,
                          keyboardType: TextInputType.number,

                          autovalidateMode: AutovalidateMode.onUserInteraction,

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter Mobile OTP";
                            }
                            if (value.length != 6) {
                              return "Enter 6 digit OTP";
                            }
                            if (!RegExp(r'^[0-9]{6}$').hasMatch(value)) {
                              return "Only numbers allowed";
                            }
                            return null;
                          },

                          onChanged: (val) {
                            mobileOtp = val;
                          },

                          pinTheme: PinTheme(
                            shape: PinCodeFieldShape.box,

                            borderRadius: BorderRadius.circular(10),

                            fieldHeight: h * 0.06,

                            fieldWidth: w * 0.11,

                            activeColor: isMobileVerified
                                ? Colors.green
                                : AppColors.primaryblue,

                            selectedColor: isMobileVerified
                                ? Colors.green
                                : AppColors.primaryblue,

                            inactiveColor: Colors.grey.shade300,
                          ),
                        ),

                        SizedBox(height: h * 0.015),

                        // 🔹 MOBILE VERIFY BUTTON
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: isMobileVerified
                                ? null
                                : verifyMobileOtp,

                            style: ElevatedButton.styleFrom(
                              backgroundColor: isMobileVerified
                                  ? Colors.green
                                  : AppColors.primaryblue,
                            ),

                            child: authcontroller.mobileloading.value
                                ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                                : CustomText(
                              text: isMobileVerified
                                  ? "Mobile Verified ✓"
                                  : "Verify Mobile OTP",

                              textColor: Colors.white,
                            ),
                          ),
                        ),

                        SizedBox(height: h * 0.02),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              text: "Email Verification",
                              textFontSize: w * 0.045,
                              textFontWeight: FontWeight.bold,
                            ),

                            if (isEmailVerified)
                              const Icon(Icons.verified, color: Colors.green),
                          ],
                        ),

                        SizedBox(height: h * 0.005),

                        CustomText(
                          text: "OTP sent to user@gmail.com",
                          textFontSize: w * 0.035,
                          textColor: Colors.grey,
                        ),

                        SizedBox(height: h * 0.02),
                        PinCodeTextField(
                          appContext: context,
                          length: 6,
                          keyboardType: TextInputType.number,

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter Email OTP";
                            }
                            if (value.length != 6) {
                              return "Enter 6 digit OTP";
                            }
                            if (!RegExp(r'^[0-9]{6}$').hasMatch(value)) {
                              return "Only numbers allowed";
                            }
                            return null;
                          },

                          onChanged: (val) {
                            emailOtp = val;
                          },

                          pinTheme: PinTheme(
                            shape: PinCodeFieldShape.box,

                            borderRadius: BorderRadius.circular(10),

                            fieldHeight: h * 0.06,

                            fieldWidth: w * 0.11,

                            activeColor: isEmailVerified
                                ? Colors.green
                                : AppColors.primaryblue,

                            selectedColor: isEmailVerified
                                ? Colors.green
                                : AppColors.primaryblue,

                            inactiveColor: Colors.grey.shade300,
                          ),
                        ),

                        SizedBox(height: h * 0.015),

                        // 🔹 EMAIL VERIFY BUTTON
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: isEmailVerified ? null : verifyEmailOtp,

                            style: ElevatedButton.styleFrom(
                              backgroundColor: isEmailVerified
                                  ? Colors.green
                                  : AppColors.primaryblue,
                            ),

                            child: authcontroller.emailloading.value
                                ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                                : CustomText(
                              text: isEmailVerified
                                  ? "Email Verified ✓"
                                  : "Verify Email OTP",

                              textColor: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: h * 0.001),


                  Center(
                    child: TextButton(
                      onPressed: () {
                        showMessage("OTP Resent Successfully", isError: false);
                      },

                      child: CustomText(
                        text: "Resend OTP",
                        textColor: AppColors.primaryblue,
                        textFontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(height: h * 0.1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
