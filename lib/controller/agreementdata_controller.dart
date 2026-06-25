import 'dart:typed_data';
import 'dart:ui';

import 'package:dio/dio.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart' hide MultipartFile, FormData;
import 'package:syncfusion_flutter_pdf/pdf.dart';

import '../model/agreement_retailerdata_model.dart';

class AgreementController extends GetxController {
  RxBool isLoading = false.obs;

  Uint8List? generatedPdf;

  RetailerData? retailerData;

  /// Fetch Data From API
  Future<RetailerData> fetchRetailerData() async {
    return RetailerData(
      retailerName: "Nikita Namdev",
      businessName: "ABC Store",
      address: "Delhi",
      mobile: "9876543210",
      pan: "ABCDE1234F",
      aadhaar: "123456789012",
    );
  }

  Future<Uint8List> generatePdf(
      RetailerData data,
      ) async {

    final ByteData template =
    await rootBundle.load(
      'assets/pdf/SUIVREPAY_RETILERS_Agreement.pdf',
    );

    final PdfDocument document =
    PdfDocument(
      inputBytes:
      template.buffer.asUint8List(),
    );

    final ByteData fontData =
    await rootBundle.load(
      'assets/font/NotoSans-regularfont.ttf',
    );

    final PdfTrueTypeFont font =
    PdfTrueTypeFont(
      fontData.buffer.asUint8List(),
      10,
    );

    final PdfPage page1 =
    document.pages[0];

    page1.graphics.drawString(
      data.retailerName,
      font,
      bounds: const Rect.fromLTWH(
        330,
        155,
        200,
        20,
      ),
    );

    page1.graphics.drawString(
      data.businessName,
      font,
      bounds: const Rect.fromLTWH(
        300,
        175,
        200,
        20,
      ),
    );

    page1.graphics.drawString(
      data.address,
      font,
      bounds: const Rect.fromLTWH(
        120,
        195,
        350,
        40,
      ),
    );

    page1.graphics.drawString(
      data.mobile,
      font,
      bounds: const Rect.fromLTWH(
        160,
        215,
        200,
        20,
      ),
    );

    page1.graphics.drawString(
      data.pan,
      font,
      bounds: const Rect.fromLTWH(
        70,
        235,
        200,
        20,
      ),
    );

    page1.graphics.drawString(
      data.aadhaar,
      font,
      bounds: const Rect.fromLTWH(
        110,
        255,
        200,
        20,
      ),
    );

    final List<int> bytes =
    document.saveSync();

    document.dispose();

    return Uint8List.fromList(bytes);
  }

  /// Generate Agreement
  Future<void> generateAgreement() async {
    try {
      isLoading.value = true;

      retailerData =
      await fetchRetailerData();

      generatedPdf =
      await generatePdf(
        retailerData!,
      );

      Get.snackbar(
        "Success",
        "PDF Generated Successfully",
      );

      /// Navigate To Preview Screen
      // Get.to(() => PdfPreviewScreen());

    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Download PDF
  Future<void> downloadPdf() async {
    try {
      if (generatedPdf == null) {
        Get.snackbar(
          "Error",
          "Generate PDF first",
        );
        return;
      }

      await FileSaver.instance.saveFile(
        name:
        "Agreement_${DateTime.now().millisecondsSinceEpoch}",
        bytes: generatedPdf!,
        file: "pdf",
        mimeType: MimeType.pdf,
      );

      Get.snackbar(
        "Success",
        "PDF Downloaded",
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    }
  }

  /// Upload PDF API
  Future<void> uploadPdf() async {
    try {
      if (generatedPdf == null) {
        Get.snackbar(
          "Error",
          "Generate PDF first",
        );
        return;
      }

      isLoading.value = true;

      FormData formData =
      FormData.fromMap({
        "file":
        MultipartFile.fromBytes(
          generatedPdf!,
          filename:
          "agreement.pdf",
        ),
      });

      final response =
      await Dio().post(
        "YOUR_UPLOAD_API",
        data: formData,
      );

      if (response.statusCode ==
          200) {
        Get.snackbar(
          "Success",
          "PDF Uploaded Successfully",
        );

        /// Navigate To Success Screen
        // Get.off(() => SuccessScreen());
      }
    } catch (e) {
      Get.snackbar(
        "Upload Failed",
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }
}