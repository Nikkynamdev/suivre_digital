import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../controller/agreementdata_controller.dart';

class AgreementScreen extends StatelessWidget {
  AgreementScreen({super.key});

  final AgreementController controller =
  Get.put(AgreementController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Agreement"),
      ),
      body: Center(
        child: Obx(
              () => controller.isLoading.value
              ? const CircularProgressIndicator()
              : ElevatedButton(
            onPressed: () {
              controller.generateAgreement();
            },
            child: const Text(
              "Generate PDF",
            ),
          ),
        ),
      ),
    );
  }
}