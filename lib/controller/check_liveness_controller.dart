import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/view/kyc_screens/bank_detail_screen.dart';

import '../apis/kyc_apis/LivenessCheckApiController.dart';
import '../custom_widgets/color.dart';

class CheckLivenessController extends GetxController {
  final picker = ImagePicker();

  Rx<File?> selfieImage = Rx<File?>(null);
  RxString imageError = ''.obs;

  final Livenesscheckapicontroller livenessApi = Get.put(
    Livenesscheckapicontroller(),
  );

  Future<void> captureSelfie() async {
    final XFile? image = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (image != null) {
      selfieImage.value = File(image.path);
      imageError.value = '';
    }
  }

  Future<void> submit(BuildContext context) async {
    if (selfieImage.value == null) {
      imageError.value = "Please capture selfie";
      return;
    }

    imageError.value = '';

    bool success = await livenessApi.LivenesscheckApi(
      selfie: selfieImage.value!.path,
    );

    if (success) {
      Get.snackbar(backgroundColor: AppColors.green,
        "Success",
        livenessApi.message.value,
        snackPosition: SnackPosition.BOTTOM,
      );
      CustomNavigator.push(
        context,
        BankDetailsScreen(),
        transition: TransitionType.slideLeft,
      );

      /// Next Screen Navigation
      // Get.to(() => NextScreen());
    } else {
      Get.snackbar(backgroundColor: AppColors.lightred,
        "Failed",
        livenessApi.message.value.isEmpty
            ? "Liveness verification failed"
            : livenessApi.message.value,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
