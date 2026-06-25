import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:suivre_paynew/session/SessionManager.dart';
import 'package:suivre_paynew/view/Fragments/home_screen.dart';
import 'package:suivre_paynew/view/agreement.dart';
import 'package:suivre_paynew/view/agreement_screens/agreement_detail_screen.dart';


import 'package:suivre_paynew/view/auth_screens/splash_screen.dart';
import 'package:suivre_paynew/view/kyc_screens/aadhar_screen.dart';
import 'package:suivre_paynew/view/kyc_screens/aadhar_otp_screen.dart';
import 'package:suivre_paynew/view/kyc_screens/bank_detail_screen.dart';
import 'package:suivre_paynew/view/kyc_screens/business_detail_screen.dart';
import 'package:suivre_paynew/view/kyc_screens/liveness_check_screen.dart';
import 'package:suivre_paynew/view/kyc_screens/pan_screen.dart';
import 'package:suivre_paynew/view/popup_screens/success_popup_screen.dart';
import 'package:suivre_paynew/view/root/root_decider.dart';

import 'binding/pan_binding.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
 await SessionManager.init();
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Suivre Pay',
      home: AgreementDetailsScreen(),
    );
  }
}
