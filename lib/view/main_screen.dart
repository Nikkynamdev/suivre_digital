import 'package:flutter/material.dart';
import 'package:suivre_paynew/view/Fragments/profile2.dart';
import 'package:suivre_paynew/view/Fragments/profile_screen.dart';

import '../custom_widgets/color.dart';
import '../custom_widgets/custom_bottom_nav.dart';
import 'Fragments/contact_screen.dart';
import 'Fragments/home_screen.dart';
import 'Fragments/statement_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final screens = [
    HomeScreen(), // ✅ YOUR UI
    StatementScreen(),
    const Center(child: Text("Scan Screen")),
    ContactsScreen(),
    Profile2Screen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: IndexedStack(index: currentIndex, children: screens),

      bottomNavigationBar: CustomBottomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
