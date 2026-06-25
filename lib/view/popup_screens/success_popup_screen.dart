import 'package:flutter/material.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';
import 'package:suivre_paynew/custom_widgets/custom_button.dart';
import 'package:suivre_paynew/custom_widgets/custom_field.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/custom_widgets/custom_text.dart';
import 'package:suivre_paynew/session/SessionManager.dart';
import 'package:suivre_paynew/view/Fragments/home_screen.dart';
import 'package:suivre_paynew/view/kyc_screens/aadhar_screen.dart';
import 'package:suivre_paynew/view/main_screen.dart';

class SuccessScreen extends StatelessWidget {
  final String username;

   SuccessScreen({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor:AppColors.lightGray,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
              vertical: height * 0.03,
            ),
            child: Container(
              width: width > 600 ? 500 : width, // Tablet support
              padding: EdgeInsets.all(width * 0.06),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(width * 0.02),
                boxShadow:  [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 20,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// ✅ Responsive Icon
                  Container(
                    height: width * 0.2,
                    width: width * 0.2,
                    decoration:  BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.check,
                      color: Colors.white,
                      size: width * 0.1,
                    ),
                  ),

                  SizedBox(height: height * 0.02),

                  /// Title
                  CustomText(
                    text: "Congratulations!",

                    textFontSize: width * 0.06,
                    textFontWeight: FontWeight.bold,
                    textColor: AppColors.green,
                  ),

                  SizedBox(height: height * 0.01),

                  CustomText(
                    text: "You are registered successfully.",
                    textalign: TextAlign.center,
                    textFontSize: width * 0.04,
                  ),

                  SizedBox(height: height * 0.03),

                  /// Card
                  Container(
                    padding: EdgeInsets.all(width * 0.04),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F7F5),
                      borderRadius: BorderRadius.circular(width * 0.04),
                    ),
                    child: Column(
                      children: [
                        /// Username
                        Row(
                          children: [
                            Icon(Icons.person, color: AppColors.primaryblue),
                            SizedBox(width: width * 0.03),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: "User Name",
                                    textFontSize: width * 0.03,
                                  ),
                                  CustomText(
                                    text: SessionManager.getUsername().toString(),

                                    textFontSize: width * 0.04,
                                    textFontWeight: FontWeight.bold,
                                    textColor:AppColors.primaryblue
                                  ),
                                ],
                              ),
                            ),
                            Icon(Icons.copy, size: width * 0.045),
                          ],
                        ),

                        SizedBox(height: height * 0.02),
                        Divider(),

                        SizedBox(height: height * 0.01),

                        /// Password
                        Row(
                          children: [
                            Icon(Icons.lock, color: AppColors.primaryblue),
                            SizedBox(width: width * 0.03),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: "Password",
                                    textFontSize: width * 0.03,
                                  ),
                                  CustomText(
                                    text: SessionManager.getPwd().toString(),

                                    textFontSize: width * 0.04,
                                    textFontWeight: FontWeight.bold,
                                    textColor: AppColors.primaryblue
                                  ),
                                ],
                              ),
                            ),
                            Icon(Icons.copy, size: width * 0.045),
                          ],
                        ),
                        Divider(),

                        SizedBox(height: height * 0.01),

                        /// Password
                        Row(
                          children: [
                            Icon(Icons.lock, color: AppColors.primaryblue),
                            SizedBox(width: width * 0.03),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: "M PIN",
                                    textFontSize: width * 0.03,
                                  ),
                                  CustomText(
                                      text: SessionManager.getMpin().toString(),

                                      textFontSize: width * 0.04,
                                      textFontWeight: FontWeight.bold,
                                      textColor: AppColors.primaryblue
                                  ),
                                ],
                              ),
                            ),
                            Icon(Icons.copy, size: width * 0.045),
                          ],
                        ),

                      ],
                    ),
                  ),

                  SizedBox(height: height * 0.02),

                  /// Info
                  Row(
                    children: [
                      Icon(
                        Icons.verified,
                        color: AppColors.green,
                        size: width * 0.045,
                      ),
                      SizedBox(width: width * 0.02),
                      Expanded(
                        child: CustomText(
                          text:
                              "Please save your username and password in a safe place.",
                          textFontSize: width * 0.03,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: height * 0.03),

                  AppButtons.solid(width:double.infinity,
                    context: context,
                    backgroundColor: AppColors.primaryblue,
                    text: "Continue ->",
                    onClicked: () {
                      CustomNavigator.removeUntil(
                        context,
                        AadhaarVerificationScreen(),
                        transition: TransitionType.slideRight,
                      );
                    },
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
