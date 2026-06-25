import 'package:flutter/material.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';
import 'package:suivre_paynew/custom_widgets/custom_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    final horizontalPadding = width * 0.04;
    final avatarRadius = width * 0.12;

    return Scaffold(
      backgroundColor: AppColors.lightGray,
      body: SafeArea(
        child: Column(
          children: [

            /// 🔹 TOP
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),

            SizedBox(height: height * 0.01),

            /// 🔹 PROFILE IMAGE
            CircleAvatar(
              radius: avatarRadius,
              backgroundColor: AppColors.lightmidgrey,
              child: Icon(Icons.person,
                  size: avatarRadius * 1.2, color: Colors.white),
            ),

            SizedBox(height: height * 0.015),

            /// 🔹 NAME
            CustomText(
              text: "Pragyanand Tiwari",
              textFontSize: width * 0.05,
              textFontWeight: FontWeight.w600,
            ),

            SizedBox(height: height * 0.008),

            /// 🔹 JOIN DATE
            CustomText(
              text: "JOINED ON NOV 2026",
              textColor: Colors.grey,
              textFontSize: width * 0.03,
            ),

            SizedBox(height: height * 0.02),

            /// 🔹 CARDS
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Row(
                children: [
                  Expanded(
                    child: _cardItem(
                      height: height,
                      width: width,
                      title: "Help & support",
                      color1: Colors.orange.shade200,
                      color2: Colors.orange.shade100,
                      borderColor: Colors.orange,
                      icon: Icons.support_agent,
                    ),
                  ),
                  SizedBox(width: width * 0.03),
                  Expanded(
                    child: _cardItem(
                      height: height,
                      width: width,
                      title: "Invite friends",
                      color1: Colors.blue.shade200,
                      color2: Colors.blue.shade100,
                      borderColor: AppColors.primaryblue,
                      icon: Icons.group,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: height * 0.02),

            /// 🔹 SETTINGS
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: height * 0.02,
                ),
                decoration: const BoxDecoration(
                  color: Color(0xffeeeeee),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// TITLE
                    CustomText(
                      text: "SETTINGS & PREFERENCES",
                      textColor: Colors.grey,
                      textFontWeight: FontWeight.w500,
                      textFontSize: width * 0.035,
                    ),

                    SizedBox(height: height * 0.02),

                    _listItem(
                      width: width,
                      icon: Icons.settings,
                      title: "App settings",
                      subtitle: "Notifications, security & logout",
                    ),

                    _listItem(
                      width: width,
                      icon: Icons.receipt_long,
                      title: "Pricing",
                      subtitle: "Charges on all slice services",
                    ),

                    _listItem(
                      width: width,
                      icon: Icons.info_outline,
                      title: "About",
                      subtitle: "Privacy policy, T&C",
                    ),

                    const Spacer(),

                    Center(
                      child: CustomText(
                        text: "Version • 1.0.98",
                        textColor: Colors.grey,
                        textFontSize: width * 0.03,
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 🔹 CARD
  Widget _cardItem({
    required String title,
    required Color color1,
    required Color color2,
    required Color borderColor,
    required IconData icon,
    required double height,
    required double width,
  }) {
    return Container(
      height: height * 0.18,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color1, color2]),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: width * 0.09),
          const Spacer(),
          CustomText(
            text: title,
            textFontSize: width * 0.038,
            textFontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }

  /// 🔹 LIST ITEM
  Widget _listItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required double width,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      leading: Icon(icon, color: Colors.grey[700]),
      title: CustomText(
        text: title,
        textFontWeight: FontWeight.w500,
        textFontSize: width * 0.04,
      ),
      subtitle: CustomText(
        text: subtitle,
        textFontSize: width * 0.032,
        textColor: Colors.grey,
      ),
      onTap: () {},
    );
  }
}