import 'package:flutter/material.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/custom_widgets/custom_text.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';
import 'package:suivre_paynew/view/contact_screen/add_contact_screen.dart';
import 'package:suivre_paynew/view/contact_screen/edit_contact_screen.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),



      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              /// 🔹 TITLE
              CustomText(
                text: "Contacts",
                textFontSize: 24,
                textFontWeight: FontWeight.w600,
              ),

              const SizedBox(height: 20),

              /// 🔹 SEARCH + FILTER
              Row(
                children: [
                  /// SEARCH
                  Expanded(
                    child: Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.search, color: AppColors.primaryblue),
                          const SizedBox(width: 8),
                          CustomText(text: "Search", textColor: Colors.grey),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  /// FILTER BUTTON
                  Container(
                    height: 50,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: AppColors.primaryblue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.primaryblue),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.tune,
                          size: 20,
                          color: AppColors.primaryblue,
                        ),
                        const SizedBox(width: 6),
                        CustomText(
                          text: "Filter",
                          textColor: AppColors.primaryblue,
                          textFontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// 🔹 CONTACT CARD
              InkWell(
                onTap: () {
                  CustomNavigator.push(context, EditContactScreen());
                },
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      /// AVATAR
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: AppColors.primaryblue.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: CustomText(
                            text: "V",
                            textColor: AppColors.primaryblue,
                            textFontWeight: FontWeight.w600,
                            textFontSize: 18,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      /// NAME + NUMBER
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: "Vvhbbh",
                              textFontSize: 16,
                              textFontWeight: FontWeight.w500,
                            ),
                            const SizedBox(height: 4),
                            CustomText(
                              text: "6868686586",
                              textColor: Colors.grey,
                            ),
                          ],
                        ),
                      ),

                      /// TAG
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryblue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: CustomText(
                          text: "Customer",
                          textColor: AppColors.primaryblue,
                          textFontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              /// 🔹 ADD CONTACT BUTTON
              InkWell(
                onTap: () {
                  CustomNavigator.push(
                    context,
                    AddContactScreen(),
                    transition: TransitionType.slideRight,
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 55,
                  decoration: BoxDecoration(
                    color: AppColors.primaryblue.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: CustomText(
                      text: "Add new contact",
                      textColor: AppColors.primaryblue,
                      textFontSize: 16,
                      textFontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
