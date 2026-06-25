import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/view/account_screen/link_account_screen.dart';

import '../../apis/dashboard_apis/dashboard_controller.dart';
import '../../custom_widgets/color.dart';
import '../../custom_widgets/custom_text.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});
  DashboardController controller = Get.put(DashboardController());
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.white,

      body: Obx((){  if (controller.loading.value) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }


      final data = controller.dashboard.value!.data;
      final wallet = data.wallet;

      return Column(
        children: [
          /// 🔵 HEADER (FIXED)
          Container(
            width: w,
            padding: EdgeInsets.symmetric(
              horizontal: w * 0.04,
              vertical: h * 0.02,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primaryblue, Color(0xffa9c8ff)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Top Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: data.name,
                        textColor: Colors.white,
                        textFontSize: w * 0.045,
                        textFontWeight: FontWeight.bold,
                      ),
                      const Icon(Icons.notifications_none, color: Colors.white),
                    ],
                  ),

                  SizedBox(height: h * 0.015),

                  /// Wallet Row
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(2.5),
                        decoration: BoxDecoration(
                         color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.yellow.shade800,
                                Colors.amber,
                                Colors.yellow.shade500,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.currency_rupee,
                                size: 18,
                                color:  AppColors.black,
                              ),
                              SizedBox(width: 4),
                              CustomText(
                                text: "${data.wallet.balance}",textColor: AppColors.black,textFontWeight: FontWeight.bold,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: w * 0.03),
                      InkWell(
                        onTap: () {
                          CustomNavigator.push(
                            context,
                            LinkYourAccountScreen(),
                          );
                        },
                        child: const CircleAvatar(
                          radius: 18,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.add, size: 18),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: h * 0.015),

                  CustomText(
                    text: "Suivre Pay | ${data.mobile}",
                    textColor: Colors.white,
                    textFontSize: w * 0.033,
                  ),

                  SizedBox(height: h * 0.01),

                  /// Dots + Eye
                  Row(
                    children: [
                      ...List.generate(
                        4,
                            (index) => const Padding(
                          padding: EdgeInsets.only(right: 4),
                          child: CircleAvatar(
                            radius: 4,
                            backgroundColor: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.remove_red_eye,
                        size: 16,
                        color: Colors.white,
                      ),
                    ],
                  ),

                  SizedBox(height: h * 0.02),

                  /// Buttons
                  Row(
                    children: [
                      Expanded(child: _btn("Add Money", Icons.add)),
                      SizedBox(width: w * 0.03),
                      Expanded(
                        child: _btn("View Details", Icons.arrow_outward),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          /// 🔽 SCROLL AREA
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(w * 0.04),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🟡 GOLD CARD
                  Container(
                    width: w,
                    padding: EdgeInsets.all(w * 0.04),
                    decoration: BoxDecoration(
                      color: const Color(0xff0b0d2a),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: "Upgrade to\nDigiKendra Gold",
                          textColor: Colors.yellow,
                          textFontWeight: FontWeight.bold,
                          textFontSize: h * 0.019,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const CustomText(
                            text: "Explore Gold",
                            textColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: h * 0.02),

                  /// 📊 MONEY CARD
                  Container(
                    padding: EdgeInsets.only(top: 10),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade200,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 1,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 8.0,
                            right: 8,
                            bottom: 10,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText(
                                text: "Recent",
                                textFontWeight: FontWeight.bold,
                              ),
                              Row(
                                children: [
                                  CustomText(
                                    text: "This Month",
                                    textFontWeight: FontWeight.bold,
                                  ),
                                  Icon(Icons.keyboard_arrow_down),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.all(w * 0.04),
                          decoration: BoxDecoration(color: AppColors.white),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          CustomText(text: "Money In"),
                                          SizedBox(width: h * 0.02),
                                          Container(
                                            padding: EdgeInsets.all(3),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.green.shade100,
                                            ),
                                            child: Icon(
                                              Icons.arrow_outward,
                                              size: h * 0.02,
                                            ),
                                          ),
                                        ],
                                      ),
                                      CustomText(
                                        text: "₹0.00",
                                        textFontWeight: FontWeight.bold,
                                      ),
                                      CustomText(
                                        text: "-100%",
                                        textFontWeight: FontWeight.normal,
                                        textColor: Colors.red,
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          CustomText(text: "Money out"),
                                          SizedBox(width: h * 0.02),
                                          Container(
                                            padding: EdgeInsets.all(3),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.green.shade100,
                                            ),
                                            child: Icon(
                                              Icons.south_west,
                                              size: h * 0.02,
                                            ),
                                          ),
                                        ],
                                      ),
                                      CustomText(
                                        text: "₹50.00",
                                        textFontWeight: FontWeight.bold,
                                      ),
                                      CustomText(
                                        text: "-100%",
                                        textFontWeight: FontWeight.normal,
                                        textColor: Colors.red,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: h * 0.02),
                  Container(
                    padding: EdgeInsets.only(top: 10),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade200,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 1,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 8.0,
                            right: 8,
                            bottom: 10,
                          ),
                          child: CustomText(
                            text: "Top Products",
                            textFontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.all(w * 0.02),
                          decoration: BoxDecoration(color: AppColors.white),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        text: "Payouts",
                                        textColor: AppColors.mediumGray,
                                        textFontWeight: FontWeight.bold,
                                      ),
                                      CustomText(
                                        text: "₹50",
                                        textFontWeight: FontWeight.bold,
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        text: "Bill Payments",
                                        textColor: AppColors.mediumGray,
                                        textFontWeight: FontWeight.bold,
                                      ),
                                      CustomText(
                                        text: "₹0",
                                        textFontWeight: FontWeight.bold,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Divider(),
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        text: "Aeps",
                                        textColor: AppColors.mediumGray,
                                        textFontWeight: FontWeight.bold,
                                      ),
                                      CustomText(
                                        text: "₹0",
                                        textFontWeight: FontWeight.bold,
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          text: "Remittance",
                                          textColor: AppColors.mediumGray,
                                          textFontWeight: FontWeight.bold,
                                        ),
                                        CustomText(
                                          text: "₹0",
                                          textFontWeight: FontWeight.bold,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: h * 0.02),
                  CustomText(
                    text: "Digi Kendra",
                    textFontWeight: FontWeight.bold,
                    textFontSize: h * 0.02,
                  ),

                  SizedBox(
                    height: h * 0.45,
                    child: GridView.count(
                      crossAxisCount: 4,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 10,
                      childAspectRatio: 0.75,
                      physics: NeverScrollableScrollPhysics(),
                      children: const [
                        DigiItem(
                          icon: Icons.currency_rupee,
                          label: "Remittance\n(Domestic)",
                        ),
                        DigiItem(
                          icon: Icons.compare_arrows,
                          label: "Remittance\n(PPI)",
                        ),
                        DigiItem(
                          icon: Icons.public,
                          label: "Remittance\n(Nepal)",
                        ),
                        DigiItem(
                          icon: Icons.fingerprint,
                          label: "Aadhaar\nATM",
                        ),

                        DigiItem(
                          icon: Icons.qr_code_scanner,
                          label: "UPI\nATM",
                        ),
                        DigiItem(
                          icon: Icons.point_of_sale,
                          label: "Micro\nATM",
                        ),
                        DigiItem(
                          icon: Icons.miscellaneous_services,
                          label: "CMS",
                        ),
                        DigiItem(icon: Icons.train, label: "Trains"),

                        DigiItem(icon: Icons.credit_card, label: "PAN\nCard"),
                      ],
                    ),
                  ),

                  /// 🧩 DIGI KENDRA GRID
                  CustomText(
                    text: "Payouts",
                    textFontWeight: FontWeight.bold,
                    textFontSize: h * 0.02,
                  ),
                  SizedBox(height: h * 0.02),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        /// 🔸 SINGLE PAYOUT
                        Column(
                          children: [
                            Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                  width: 1.2,
                                ),
                              ),
                              child: Icon(
                                Icons.payments_outlined,
                                color: Colors.blue,
                                size: w * 0.06,
                              ),
                            ),

                            SizedBox(height: 8),

                            CustomText(
                              text: "Single\nPayouts",
                              textalign: TextAlign.center,

                              textFontSize: w * 0.03,
                            ),
                          ],
                        ),

                        SizedBox(width: w * 0.08),

                        /// 🔸 SCHEDULED PAYOUT
                        Column(
                          children: [
                            Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                  width: 1.2,
                                ),
                              ),
                              child: Icon(
                                Icons.schedule,
                                color: Colors.blue,
                                size: w * 0.06,
                              ),
                            ),

                            SizedBox(height: 8),

                            CustomText(
                              text: "Scheduled\nPayouts",
                              textalign: TextAlign.center,

                              textFontSize: w * 0.03,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: h * 0.02),
                  CustomText(
                    text: "Cards",
                    textFontWeight: FontWeight.bold,
                    textFontSize: h * 0.02,
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        /// 🔸 SINGLE PAYOUT
                        Column(
                          children: [
                            Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                  width: 1.2,
                                ),
                              ),
                              child: Icon(
                                Icons.payments_outlined,
                                color: Colors.blue,
                                size: w * 0.06,
                              ),
                            ),

                            SizedBox(height: 8),

                            CustomText(
                              text: "Brand\nGift Cards",
                              textalign: TextAlign.center,

                              textFontSize: w * 0.03,
                            ),
                          ],
                        ),

                        SizedBox(width: w * 0.05),

                        /// 🔸 SCHEDULED PAYOUT
                        Column(
                          children: [
                            Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                  width: 1.2,
                                ),
                              ),
                              child: Icon(
                                Icons.food_bank_outlined,
                                color: Colors.blue,
                                size: w * 0.06,
                              ),
                            ),

                            SizedBox(height: 8),

                            CustomText(
                              text: "Bank\nGift Cards",
                              textalign: TextAlign.center,

                              textFontSize: w * 0.03,
                            ),
                          ],
                        ),
                        SizedBox(width: w * 0.05),

                        /// 🔸 SCHEDULED PAYOUT
                        Column(
                          children: [
                            Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                  width: 1.2,
                                ),
                              ),
                              child: Icon(
                                Icons.card_travel,
                                color: Colors.blue,
                                size: w * 0.06,
                              ),
                            ),

                            SizedBox(height: 8),

                            CustomText(
                              text: "Expense\nGift Cards",
                              textalign: TextAlign.center,

                              textFontSize: w * 0.03,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: h * 0.02),
                  CustomText(
                    text: "Marketplace",
                    textFontWeight: FontWeight.bold,
                    textFontSize: h * 0.02,
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        /// 🔸 SINGLE PAYOUT
                        Column(
                          children: [
                            Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                  width: 1.2,
                                ),
                              ),
                              child: Icon(
                                Icons.payment,
                                color: Colors.blue,
                                size: w * 0.06,
                              ),
                            ),

                            SizedBox(height: 8),

                            CustomText(
                              text: "Bill\nPayments",
                              textalign: TextAlign.center,

                              textFontSize: w * 0.03,
                            ),
                          ],
                        ),

                        SizedBox(width: w * 0.05),

                        /// 🔸 SCHEDULED PAYOUT
                        Column(
                          children: [
                            Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                  width: 1.2,
                                ),
                              ),
                              child: Icon(
                                Icons.notifications_active,
                                color: Colors.blue,
                                size: w * 0.06,
                              ),
                            ),

                            SizedBox(height: 8),

                            CustomText(
                              text: "Loans\n",
                              textalign: TextAlign.center,

                              textFontSize: w * 0.03,
                            ),
                          ],
                        ),
                        SizedBox(width: w * 0.05),

                        /// 🔸 SCHEDULED PAYOUT
                        Column(
                          children: [
                            Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                  width: 1.2,
                                ),
                              ),
                              child: Icon(
                                Icons.card_giftcard,
                                color: Colors.blue,
                                size: w * 0.06,
                              ),
                            ),

                            SizedBox(height: 8),

                            CustomText(
                              text: "Partener\nRewards",
                              textalign: TextAlign.center,

                              textFontSize: w * 0.03,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: h * 0.02),

                  SizedBox(height: h * 0.02),

                  /// 📰 BLOGS
                  // const CustomText(
                  //   text: "Blogs Curated for you",
                  //   textFontWeight: FontWeight.bold,
                  // ),
                  // SizedBox(height: h * 0.015),
                  //
                  // SizedBox(
                  //   height: h * 0.16,
                  //   child: ListView(
                  //     scrollDirection: Axis.horizontal,
                  //     children: [
                  //       _blogCard(w),
                  //       SizedBox(width: w * 0.03),
                  //       _blogCard(w),
                  //     ],
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        ],
      );}),

    );
  }

  /// 🔘 Button
  Widget _btn(String t, IconData i) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(i, size: 18),
          const SizedBox(width: 6),
          CustomText(text: t),
        ],
      ),
    );
  }

  /// 📦 Grid
  Widget _grid(String title, List<String> items) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: _card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(text: title, textFontWeight: FontWeight.bold),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 12,
              crossAxisSpacing: 10,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (_, i) => Column(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: Color(0xffeef3ff),
                  child: Icon(Icons.apps, size: 18),
                ),
                const SizedBox(height: 5),
                CustomText(
                  text: items[i],
                  textFontSize: 10,
                  textalign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 📊 Rows
  Widget _row(
    String l,
    String r, {
    bool bold = false,
    bool red = false,
    bool small = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: l,
          textFontWeight: bold ? FontWeight.bold : FontWeight.normal,
          textColor: red ? Colors.red : Colors.black,
          textFontSize: small ? 11 : 14,
        ),

        CustomText(
          text: r,
          textFontWeight: bold ? FontWeight.bold : FontWeight.normal,
          textColor: red ? Colors.red : Colors.black,
          textFontSize: small ? 11 : 14,
        ),
      ],
    );
  }

  /// 🧾 Top Products
  Widget _topProducts() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: _card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          CustomText(text: "Top Products", textFontWeight: FontWeight.bold),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(text: "Payouts ₹50"),
              CustomText(text: "Bill Payments ₹0"),
            ],
          ),
          SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(text: "AEPS ₹0"),
              CustomText(text: "Remittance ₹0"),
            ],
          ),
        ],
      ),
    );
  }

  /// 📰 Blog Card
  Widget _blogCard(double w) {
    return Container(
      width: w * 0.65,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.blue,
      ),
    );
  }

  BoxDecoration _card() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
    );
  }
}

class DigiItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const DigiItem({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 55,
          width: 55,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.blue, size: 26),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
