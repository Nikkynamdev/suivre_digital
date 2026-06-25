import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../custom_widgets/color.dart';
import '../../../custom_widgets/custom_button.dart';
import '../../../custom_widgets/custom_text.dart';
import '../../controller/check_liveness_controller.dart';

class CheckLivenessScreen extends StatefulWidget {
  const CheckLivenessScreen({super.key});

  @override
  State<CheckLivenessScreen> createState() =>
      _CheckLivenessScreenState();
}

class _CheckLivenessScreenState
    extends State<CheckLivenessScreen> {
  final CheckLivenessController controller =
  Get.put(CheckLivenessController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    final w = size.width;
    final h = size.height;

    return Scaffold(
      backgroundColor: const Color(0xffF8F9FC),

      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        title: CustomText(
          text: "Check Liveness",
          textFontSize: w * 0.05,
          textFontWeight: FontWeight.w600,
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(w * 0.04),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            CustomText(
              text: "Capture Selfie",
              textFontSize: w * 0.042,
              textFontWeight:
              FontWeight.w600,
            ),

            SizedBox(height: h * 0.015),

            Obx(
                  () => _uploadCard(
                image:
                controller.selfieImage.value,
                title:
                "Tap To Capture Selfie",
                w: w,
                h: h,
                onTap:
                controller.captureSelfie,
                errorText: controller
                    .imageError
                    .value
                    .isEmpty
                    ? null
                    : controller
                    .imageError.value,
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(w * 0.05),
        child: Obx(
              () => AppButtons.solid(
            context: context,
            width: double.infinity,
            text: controller.livenessApi.loading.value
                ? "Verifying..."
                : "Verify",
            onClicked: controller.livenessApi.loading.value
                ? null
                : () {
              controller.submit(context);
            },
          ),
        ),
      ),
    );
  }

  Widget _uploadCard({
    required File? image,
    required String title,
    required VoidCallback onTap,
    required double w,
    required double h,
    String? errorText,
  }) {
    final hasError =
        errorText != null &&
            errorText.isNotEmpty;

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: h * 0.35,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
              BorderRadius.circular(
                w * 0.04,
              ),
              border: Border.all(
                color: hasError
                    ? Colors.red
                    : AppColors.mediumGray,
                width: hasError ? 1.5 : 1,
              ),
            ),
            child: image == null
                ? Column(
              mainAxisAlignment:
              MainAxisAlignment
                  .center,
              children: [
                Icon(
                  Icons.face,
                  size: w * 0.18,
                  color: AppColors
                      .primaryblue,
                ),
                SizedBox(
                  height:
                  h * 0.01,
                ),
                CustomText(
                  text: title,
                  textColor:
                  Colors.grey,
                  textFontSize:
                  w * 0.04,
                ),
              ],
            )
                : ClipRRect(
              borderRadius:
              BorderRadius.circular(
                w * 0.04,
              ),
              child: Image.file(
                image,
                fit: BoxFit.cover,
                width:
                double.infinity,
                height:
                double.infinity,
              ),
            ),
          ),
        ),

        if (hasError)
          Padding(
            padding:
            EdgeInsets.only(
              top: h * 0.01,
            ),
            child: Container(
              width: double.infinity,
              padding:
              const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color:
                Colors.red.shade50,
                borderRadius:
                BorderRadius
                    .circular(8),
              ),
              child: Text(
                errorText!,
                style: TextStyle(
                  color: Colors
                      .red.shade700,
                ),
              ),
            ),
          ),
      ],
    );
  }
}