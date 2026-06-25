import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/agreementdata_controller.dart';

import 'success_screen.dart';

class SubmitScreen extends StatelessWidget {
  SubmitScreen({super.key});

  final AgreementController controller =
  Get.find<AgreementController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Submit Agreement",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.picture_as_pdf,
                  color: Colors.red,
                ),
                title: const Text(
                  "Agreement.pdf",
                ),
                subtitle: const Text(
                  "Ready for submission",
                ),
              ),
            ),
            const Spacer(),
            Obx(
                  () => controller.isLoading.value
                  ? const CircularProgressIndicator()
                  : SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () async {
                    await controller.uploadPdf();

                    Get.off(
                          () => const SuccessScreen(),
                    );
                  },
                  child: const Text(
                    "Submit Agreement",
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}