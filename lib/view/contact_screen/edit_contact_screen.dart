import 'package:flutter/material.dart';
import 'package:suivre_paynew/custom_widgets/custom_text.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';

class EditContactScreen extends StatelessWidget {
  const EditContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xfff5f7fb),

        body: SafeArea(
          child: Column(
            children: [
              /// 🔹 HEADER
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
                child: Row(
                  children: [
                    const Icon(Icons.arrow_back),
                    const SizedBox(width: 10),
                    CustomText(
                      text: "Edit Contact",
                      textFontSize: 20,
                      textFontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),

              /// 🔹 TOP CARD
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border:
                    Border.all(color: Colors.grey.shade300),
                  ),

                  child: Column(
                    children: [
                      Row(
                        children: [
                          /// AVATAR
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              color: AppColors.primaryblue
                                  .withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: CustomText(
                                text: "V",
                                textColor:
                                AppColors.primaryblue,
                                textFontSize: 20,
                                textFontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          /// NAME + TAG
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: "Vvhbbh",
                                  textFontSize: 16,
                                  textFontWeight:
                                  FontWeight.w600,
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  padding:
                                  const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors
                                        .primaryblue
                                        .withOpacity(0.1),
                                    borderRadius:
                                    BorderRadius.circular(
                                        10),
                                  ),
                                  child: CustomText(
                                    text: "Customer",
                                    textColor: AppColors
                                        .primaryblue,
                                    textFontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          /// ACTION ICONS
                          Row(
                            children: [
                              Icon(Icons.edit,
                                  color: Colors.grey),
                              const SizedBox(width: 10),
                              Icon(Icons.delete,
                                  color: Colors.red),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      /// DETAILS
                      _rowItem(Icons.work_outline, "Gggg"),
                      const SizedBox(height: 14),
                      _rowItem(Icons.call, "6868686586"),
                      const SizedBox(height: 14),
                      _rowItem(Icons.email_outlined,
                          "test@gmail.com"),

                      const SizedBox(height: 20),

                      /// SEND MONEY BTN
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius:
                          BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          children: [
                            CustomText(
                              text: "Send Money",
                              textFontWeight:
                              FontWeight.w500,
                            ),
                            const SizedBox(width: 6),
                            const Icon(Icons.arrow_forward),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// 🔹 TAB BAR
              TabBar(
                labelColor: AppColors.primaryblue,
                unselectedLabelColor: Colors.grey,
                indicatorColor: AppColors.primaryblue,
                tabs: const [
                  Tab(text: "Payment Accounts"),
                  Tab(text: "Registration Info"),
                  Tab(text: "Statement"),
                ],
              ),

              /// 🔹 TAB VIEW
              Expanded(
                child: TabBarView(
                  children: [
                    _emptyState(),
                    _emptyState(),
                    _emptyState(),
                  ],
                ),
              ),

              /// 🔹 BOTTOM BUTTON
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  height: 55,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.primaryblue,
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: CustomText(
                      text: "+ Add Payment Account",
                      textColor: Colors.white,
                      textFontSize: 16,
                      textFontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 ROW ITEM
  Widget _rowItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey),
        const SizedBox(width: 12),
        CustomText(text: text),
      ],
    );
  }

  /// 🔹 EMPTY STATE
  Widget _emptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.account_balance,
            size: 70,
            color: AppColors.primaryblue.withOpacity(0.3)),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: CustomText(
            text:
            "There's no active payment account found! Add a payment account and start transacting right away.",
            textalign: TextAlign.center,
            textColor: Colors.grey,
          ),
        ),
      ],
    );
  }
}