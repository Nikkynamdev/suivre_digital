import 'package:flutter/material.dart';
import 'package:suivre_paynew/custom_widgets/custom_text.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';

class StatementScreen extends StatefulWidget {
  const StatementScreen({super.key});

  @override
  State<StatementScreen> createState() => _StatementScreenState();
}

class _StatementScreenState extends State<StatementScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {}); // rebuild when tab changes
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            /// 🔹 HEADER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    text: "Statements",
                    textFontSize: 20,
                    textFontWeight: FontWeight.w600,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.primaryblue),
                      color: AppColors.primaryblue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.download_rounded,
                          size: 18,
                          color: AppColors.primaryblue,
                        ),
                        const SizedBox(width: 6),
                        CustomText(
                          text: "Download",
                          textColor: AppColors.primaryblue,
                          textFontSize: 13,
                          textFontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 🔹 TAB BAR
            TabBar(
              controller: _tabController,
              labelColor: AppColors.primaryblue,
              unselectedLabelColor: Colors.grey,
              indicatorColor: AppColors.primaryblue,
              indicatorWeight: 2.5,
              labelStyle: const TextStyle(fontWeight: FontWeight.w600),
              tabs: const [
                Tab(text: "Business Wallet"),
                Tab(text: "Bank Accounts"),
                Tab(text: "Collect Orders"),
              ],
            ),

            const SizedBox(height: 16),

            /// 🔹 BALANCE CARD (HIDE ON BANK TAB)
            if (_tabController.index != 1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primaryblue,
                        AppColors.primaryblue.withOpacity(0.7),
                        const Color(0xff6ec6ff),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryblue.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: "Total Balance",
                            textColor: Colors.white.withOpacity(0.9),
                            textFontSize: 13,
                          ),
                          const SizedBox(height: 8),
                          CustomText(
                            text: "₹0.00",
                            textColor: Colors.white,
                            textFontSize: 26,
                            textFontWeight: FontWeight.bold,
                          ),
                        ],
                      ),

                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.refresh, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 16),

            /// 🔹 SEARCH + FILTER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          icon: Icon(Icons.search),
                          hintText: "Search",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryblue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.tune, size: 18, color: Colors.white),
                        const SizedBox(width: 5),
                        CustomText(
                          text: "Filter",
                          textColor: Colors.white,
                          textFontSize: 13,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// 🔹 TAB VIEW
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [EmptyState(), EmptyState(), EmptyState()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔹 EMPTY STATE
class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.receipt_long,
            size: 70,
            color: AppColors.primaryblue.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          CustomText(text: "No transactions yet", textColor: Colors.grey),
        ],
      ),
    );
  }
}
