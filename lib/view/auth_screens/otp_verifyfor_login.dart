import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';
import 'package:suivre_paynew/custom_widgets/custom_button.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/custom_widgets/custom_text.dart';
import 'package:suivre_paynew/session/SessionManager.dart';
import 'package:suivre_paynew/view/main_screen.dart';
import 'package:suivre_paynew/view/popup_screens/success_popup_screen.dart';

import '../../apis/auth_apis.dart';

class OtpVerifyforLogin extends StatefulWidget {
  const OtpVerifyforLogin({super.key});

  @override
  State<OtpVerifyforLogin> createState() => _OtpVerifyforLoginState();
}

class _OtpVerifyforLoginState extends State<OtpVerifyforLogin> {
  String otpCode = "";
  bool verified = false;
  Auth otpverifyLogin = Get.find<Auth>();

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
            child: Column(
              children: [
                SizedBox(height: h * 0.03),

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
                Image.asset("assets/images/logo.jpeg", height: h * 0.06),

                /// 🔹 BACK BUTTON
                /// 🔹 TITLE
                SizedBox(height: h * 0.04),
                CustomText(
                  text: "OTP Verification 🔐",
                  textFontSize: w * 0.065,
                  textFontWeight: FontWeight.bold,
                ),

                SizedBox(height: h * 0.01),

                CustomText(
                  text: "Enter the OTP sent to your mobile/email",
                  textFontSize: w * 0.04,
                  textColor: AppColors.darkGray,
                ),

                SizedBox(height: h * 0.05),

                /// 🔹 OTP CARD
                Container(
                  padding: EdgeInsets.only(
                    left: w * 0.06,
                    right: w * 0.06,
                    top: h * 0.07,
                    bottom: h * 0.05,
                  ),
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
                      /// ✅ PIN CODE FIELD (CLEAN)
                      PinCodeTextField(
                        appContext: context,
                        length: 6,
                        keyboardType: TextInputType.number,
                        animationType: AnimationType.fade,
                        onChanged: (value) {
                          setState(() {
                            otpCode = value;
                          });
                        },
                        onCompleted: (value) {
                          setState(() {
                            verified = true;
                          });
                        },
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(12),
                          fieldHeight: h * 0.065,
                          fieldWidth: w * 0.12,
                          activeColor: verified
                              ? Colors.green
                              : AppColors.primaryblue,
                          selectedColor: verified
                              ? Colors.green
                              : AppColors.primaryblue,
                          inactiveColor: Colors.grey.shade300,
                        ),
                      ),

                      SizedBox(height: h * 0.02),

                      /// 🔸 RESEND
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: "Didn't receive code? ",
                            textColor: Colors.grey,
                            textFontSize: w * 0.035,
                          ),
                          GestureDetector(
                            onTap: () {
                              // TODO: resend OTP API
                            },
                            child: CustomText(
                              text: "Resend",
                              textColor: AppColors.primaryblue,
                              textFontWeight: FontWeight.bold,
                              textFontSize: w * 0.035,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: h * 0.05),

                /// 🔹 VERIFY BUTTON
                Obx(
                  () => AppButtons.solid(
                    isLoading: otpverifyLogin.loading.value,
                    width: double.infinity,
                    context: context,
                    text: "Verify OTP",
                    onClicked: () async {
                      if (otpCode.length == 6) {
                        //String? username = await SessionManager.getUsername();

                        // if (username == null) {
                        //   ScaffoldMessenger.of(context).showSnackBar(
                        //     const SnackBar(
                        //       content: Text(
                        //         "Session expired. Please login again.",
                        //       ),
                        //     ),
                        //   );
                        //   return;
                        // }

                        bool success = await otpverifyLogin.LoginOtpverifyApi(
                          userName: otpverifyLogin.username.value,
                          otp: otpCode,
                        );

                        if (success) {
                          await SessionManager.setLoggedIn(true);
                          CustomNavigator.push(
                            context,
                             MainScreen(),
                            transition: TransitionType.slideLeft,
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(otpverifyLogin.message.value),
                            ),
                          );
                        }
                      } else {
                        setState(() {
                          verified = false;
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Enter valid 6-digit OTP"),
                          ),
                        );
                      }
                    },
                  ),
                ),

                SizedBox(height: h * 0.03),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
