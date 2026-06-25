import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suivre_paynew/view/agreement_screens/pdf_view_screen.dart';

import '../../controller/agreementdata_controller.dart';


class AgreementDetailsScreen extends StatelessWidget {
  AgreementDetailsScreen({super.key});

  final AgreementController controller =
  Get.put(AgreementController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Agreement Details"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: const [
                    InfoTile(
                      title: "Retailer Name",
                      value: "Nikita Namdev",
                    ),
                    Divider(),
                    InfoTile(
                      title: "Business Name",
                      value: "ABC Store",
                    ),
                    Divider(),
                    InfoTile(
                      title: "Mobile",
                      value: "9876543210",
                    ),
                    Divider(),
                    InfoTile(
                      title: "PAN",
                      value: "ABCDE1234F",
                    ),
                  ],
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
                    await controller.generateAgreement();

                    if (controller.generatedPdf != null) {
                      Get.to(
                            () => PdfPreviewScreen(),
                      );
                    }
                  },
                  child: const Text(
                    "Generate Agreement",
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

class InfoTile extends StatelessWidget {
  final String title;
  final String value;

  const InfoTile({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      subtitle: Text(
        value,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}