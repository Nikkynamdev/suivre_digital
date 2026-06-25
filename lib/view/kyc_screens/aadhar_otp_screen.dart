import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:suivre_paynew/controller/otp_timer_controller.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/view/kyc_screens/pan_screen.dart';

import '../../apis/kyc_apis/aadhar_otp_controller.dart';
import '../../custom_widgets/color.dart';
import '../../custom_widgets/custom_button.dart';
import '../../custom_widgets/custom_field.dart';
import '../../custom_widgets/custom_text.dart';

class AadhaarOtpScreen extends StatefulWidget {
  final String refId;
   AadhaarOtpScreen({super.key, required this.refId,});

  @override
  State<AadhaarOtpScreen> createState() => _AadhaarOtpScreenState();
}

class _AadhaarOtpScreenState extends State<AadhaarOtpScreen> {
  final otpController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final OtpTimerController controller = Get.put(OtpTimerController());
  final VerifyAadhaarOtpController verifyController =
  Get.put(VerifyAadhaarOtpController());
  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: w * .06),
            child: Column(
              children: [
                SizedBox(height: h * .04),

                Image.asset("assets/images/adhar.png", height: w * .21),
                SizedBox(height: h * .03),

                CustomText(
                  text: "Verify Your Aadhaar",
                  textFontSize: w * .065,
                  textFontWeight: FontWeight.w700,
                  textColor: Colors.black87,
                ),

                SizedBox(height: h * .01),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: w * .04),
                  child: CustomText(
                    text:
                        "Enter the OTP sent to your Aadhaar linked mobile number",
                    textalign: TextAlign.center,
                    textFontSize: w * .038,
                    textColor: Colors.grey,
                  ),
                ),

                SizedBox(height: h * .03),

                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: w * .04,
                    vertical: h * .015,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.credit_card, color: Colors.blue),
                      SizedBox(width: w * .03),
                      CustomText(
                        text: "XXXX XXXX 1234",
                        textFontSize: w * .043,
                        textFontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: h * .05),

                Container(
                  padding: EdgeInsets.all(w * .05),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 20,
                        spreadRadius: 1,
                        color: Colors.black.withOpacity(.05),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: "OTP",
                        textFontWeight: FontWeight.w600,
                        textFontSize: w * .04,
                      ),

                      SizedBox(height: h * .015),

                      AppFormFields.custTextFormOther(
                        context: context,
                        controller: otpController,
                        hintText: "Enter 6 Digit OTP",
                        maxLength: 6,
                        height: h * .07,
                        keyboardType: TextInputType.number,
                        filled: true,
                        fillColor: const Color(0xffF8FAFC),
                        borderColor: Colors.grey.shade300,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Enter OTP";
                          }
                          if (value.length != 6) {
                            return "Enter valid OTP";
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: h * .015),

                      Obx(
                        () => Center(
                          child: controller.canResend.value
                              ? TextButton(
                                  onPressed: controller.resendOtp,
                                  child: CustomText(
                                    text: "Resend OTP",
                                    textColor: Colors.blue,
                                    textFontWeight: FontWeight.w700,
                                    textFontSize: w * .040,
                                  ),
                                )
                              : CustomText(
                                  text:
                                      "Resend OTP in 00:${controller.secondsRemaining.value.toString().padLeft(2, '0')}",
                                  textColor: Colors.orange,
                                  textFontWeight: FontWeight.w600,
                                  textFontSize: w * .038,
                                ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: h * .05),
                Obx(
                      () => AppButtons.solid(
                    width: double.infinity,
                    context: context,
                    text: verifyController.loading.value
                        ? "Verifying..."
                        : "Next",
                    onClicked: verifyController.loading.value
                        ? null
                        : () async {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      }

                      bool success = await verifyController.verifyOtp(
                        refId: widget.refId,
                        otp: otpController.text.trim(),
                      );

                      if (success) {
                        CustomNavigator.push(
                          context,
                          PanScreen(),
                          transition: TransitionType.slideLeft,
                        );
                      } else {
                        Get.snackbar(backgroundColor: AppColors.lightred,
                          "Error",
                          verifyController.message.value,
                        );
                      }
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
