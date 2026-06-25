import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:suivre_paynew/view/auth_screens/splash_screen.dart';
import 'package:suivre_paynew/view/kyc_screens/aadhar_screen.dart';
import 'package:suivre_paynew/view/main_screen.dart';

import '../../apis/dashboard_apis/dashboard_controller.dart';
import '../../session/SessionManager.dart';
import '../Fragments/home_screen.dart';

class RootDecider extends StatefulWidget {
  const RootDecider({super.key});

  @override
  State<RootDecider> createState() => _RootDeciderState();
}

class _RootDeciderState extends State<RootDecider> {
  DashboardController controller = Get.put(DashboardController());

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    await Future.delayed(const Duration(seconds: 2));

    if (controller.dashboard.value != null) {
      final data = controller.dashboard.value!.data;

      if (data != null) {
        SessionManager.setEmail(data.email ?? "");
        print("Email: ${SessionManager.getEmail()}");
      }
    }

    bool isLoggedIn = SessionManager.isLoggedIn();

    if (!mounted) return;

    if (isLoggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const AadhaarVerificationScreen(),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}