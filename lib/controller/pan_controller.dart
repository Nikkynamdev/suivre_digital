import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/view/kyc_screens/business_detail_screen.dart';

import '../apis/kyc_apis/pan_api_controller.dart';

class PanController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final TextEditingController panNumberController = TextEditingController();

  final Rx<File?> panImage = Rx<File?>(null);

  final RxString imageError = ''.obs;

  final RxBool consentChecked = false.obs;

  final ImagePicker picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final XFile? image = await picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (image != null) {
      panImage.value = File(image.path);
      imageError.value = '';
    }
  }

  bool validateForm() {
    imageError.value = panImage.value == null ? "Please upload PAN image" : '';

    if (!formKey.currentState!.validate()) {
      return false;
    }

    if (panImage.value == null) {
      Get.snackbar(
        "Error",
        "Please upload PAN image",
        backgroundColor: AppColors.lightred,
        colorText: Colors.black,
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    if (!consentChecked.value) {
      Get.snackbar(
        "Error",
        "Please accept consent",
        backgroundColor: AppColors.lightred,
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    return true;
  }

  Future<void> submit(BuildContext context) async {
    imageError.value = "";

    if (!formKey.currentState!.validate()) {
      return;
    }

    if (panImage.value == null) {
      imageError.value = "Please upload PAN card image";
      return;
    }

    if (!consentChecked.value) {
      Get.snackbar(
        "Consent Required",
        "Please accept consent to continue",
        backgroundColor: AppColors.lightred,
      );
      return;
    }

    final apiController = Get.find<PanApiController>();

    bool success = await apiController.PanVerifyApi(
      pan: panNumberController.text.trim().toUpperCase(),
      panImagePath: panImage.value!.path,
    );

    if (success) {
      Get.snackbar(
        "Success",
        apiController.message.value,
        backgroundColor: AppColors.green,
      );
      CustomNavigator.push(
        context,
        BusinessDetailsScreen(),
        transition: TransitionType.slideLeft,
      );
    } else {
      Get.snackbar(
        "Failed",
        apiController.message.value,
        backgroundColor: AppColors.lightred,
      );
    }
  }

  @override
  void onClose() {
    panNumberController.dispose();
    super.onClose();
  }
}
