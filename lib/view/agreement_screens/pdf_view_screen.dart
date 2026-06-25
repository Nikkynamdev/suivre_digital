import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:printing/printing.dart';

import '../../controller/agreementdata_controller.dart';

import 'submit_screen.dart';

class PdfPreviewScreen extends StatelessWidget {
  PdfPreviewScreen({super.key});

  final AgreementController controller =
  Get.find<AgreementController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Agreement Preview",
        ),
      ),
      body: PdfPreview(
        canChangePageFormat: false,
        canChangeOrientation: false,
        canDebug: false,
        build: (format) async {
          return controller.generatedPdf!;
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  controller.downloadPdf();
                },
                child: const Text(
                  "Download",
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Get.to(
                        () => SubmitScreen(),
                  );
                },
                child: const Text(
                  "Continue",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}