import 'package:flutter/material.dart';
import 'package:suivre_paynew/view/auth_screens/register_screen.dart';

import '../../custom_widgets/color.dart';
import '../../custom_widgets/custom_text.dart';
import 'login_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      body: Stack(
        children: [
          /// 🔹 BACKGROUND GRADIENT
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xfff7f9fc), Color(0xffeef2ff)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          /// 🔵 TOP RIGHT BLOB
          Positioned(
            top: -80,
            right: -60,
            child: Container(
              height: 220,
              width: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Colors.blue.withOpacity(0.15),
                    Colors.blue.withOpacity(0.05),
                  ],
                ),
              ),
            ),
          ),

          /// 🟠 LEFT BLOB
          Positioned(
            top: 100,
            left: -120,
            child: Container(
              height: 260,
              width: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Colors.orange.withOpacity(0.15),
                    Colors.orange.withOpacity(0.05),
                  ],
                ),
              ),
            ),
          ),

          /// 🔵 BOTTOM RIGHT BLOB
          Positioned(
            bottom: -100,
            right: -80,
            child: Container(
              height: 240,
              width: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue.withOpacity(0.05),
              ),
            ),
          ),

          /// 🔹 LIGHT PATTERN EFFECT
          Positioned(
            top: 50,
            left: 0,
            child: Opacity(
              opacity: 0.04,
              child: Icon(Icons.blur_circular, size: 180, color: Colors.blue),
            ),
          ),

          /// 🔹 MAIN UI
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.06,
                vertical: height * 0.03,
              ),
              child: Column(
                children: [
                  /// 🔹 TOP SECTION
                  Expanded(
                    flex: 5,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        /// LOGO CARD
                        // Container(
                        //   padding: const EdgeInsets.all(20),
                        //   decoration: BoxDecoration(
                        //     color: Colors.white,
                        //     borderRadius: BorderRadius.circular(30),
                        //     boxShadow: [
                        //       BoxShadow(
                        //         color: Colors.black.withOpacity(0.05),
                        //         blurRadius: 20,
                        //         spreadRadius: 2,
                        //       ),
                        //     ],
                        //   ),
                        //   child: Image.asset(
                        //     "assets/images/logo.jpeg",
                        //     height: height * 0.18,
                        //   ),
                        // ),

                         SizedBox(height: height * 0.09),

                        /// TITLE
                        CustomText(
                          text: "Welcome Back!",
                          textFontSize: width * 0.07,
                          textColor: AppColors.primaryblue,
                          textFontWeight: FontWeight.bold,
                        ),

                        SizedBox(height: height * 0.04),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 20,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Image.asset(
                            "assets/images/logo.jpeg",
                            height: height * 0.15,
                          ),
                        ),
                        SizedBox(height: height * 0.051),

                        /// SUBTITLE
                        CustomText(
                          text: "Secure payments. Easy life.",
                          textFontSize: width * 0.042,
                          textFontWeight: FontWeight.w500,
                          textColor: Colors.grey.shade800,
                        ),
                      ],
                    ),
                  ),

                  /// 🔹 BUTTON SECTION
                  Expanded(
                    flex: 3,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        /// LOGIN BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: height * 0.061,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryblue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                              elevation: 6,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginScreen(),
                                ),
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  Icons.lock,
                                  color: Colors.white,
                                  size: width * 0.05,
                                ),

                                CustomText(
                                  text: "Login",
                                  textFontSize: width * 0.045,
                                  textColor: Colors.white,
                                  textFontWeight: FontWeight.w600,
                                ),

                                Icon(
                                  Icons.arrow_forward,
                                  color: Colors.white,
                                  size: width * 0.05,
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(height: height * 0.02),

                        /// CREATE ACCOUNT BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: height * 0.061,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                color: AppColors.primaryblue,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => RegisterScreen(),
                                ),
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  Icons.person_add_alt,
                                  color: AppColors.primaryblue,
                                  size: width * 0.05,
                                ),

                                CustomText(
                                  text: "Create Account",
                                  textFontSize: width * 0.045,
                                  textColor: AppColors.primaryblue,
                                  textFontWeight: FontWeight.w600,
                                ),

                                Icon(
                                  Icons.arrow_forward,
                                  color: AppColors.primaryblue,
                                  size: width * 0.05,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: height * 0.025),

                        SizedBox(height: height * 0.02),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
