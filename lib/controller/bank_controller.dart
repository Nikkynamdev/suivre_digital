import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:image_picker/image_picker.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/view/main_screen.dart';

import '../apis/kyc_apis/bank_details_api_controller.dart';
import '../custom_widgets/color.dart';

class BankController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final BankDetailsApiController apiController = Get.put(
    BankDetailsApiController(),
  );
  final TextEditingController bankAccountController = TextEditingController();

  final TextEditingController ifscController = TextEditingController();

  final Rx<File?> passbookImage = Rx<File?>(null);

  final RxString imageError = ''.obs;

  final ImagePicker picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final XFile? image = await picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (image != null) {
      passbookImage.value = File(image.path);
      imageError.value = '';
    }
  }

  bool validateForm() {
    imageError.value = passbookImage.value == null
        ? "Please upload bank passbook"
        : '';

    if (!formKey.currentState!.validate()) {
      return false;
    }

    if (passbookImage.value == null) {
      return false;
    }

    return true;
  }

  Future<void> submit(context) async {
    imageError.value = "";

    if (!formKey.currentState!.validate()) {
      return;
    }

    if (passbookImage.value == null) {
      imageError.value = "Please upload bank passbook image";
      return;
    }

    bool success = await apiController.bankDetailApi(
      bank_acc: bankAccountController.text.trim(),
      bank_ifsc: ifscController.text.trim().toUpperCase(),
      bank_passbook_img: passbookImage.value!.path,
    );

    if (success) {
      Get.snackbar(
        "Success",
        apiController.message.value,
        backgroundColor: AppColors.green,
      );
      CustomNavigator.push(
        context,
        MainScreen(),
        transition: TransitionType.slideLeft,
      );
      // Navigate next screen
      // Get.to(() => NextScreen());
    } else {
      Get.snackbar(
        backgroundColor: AppColors.lightred,
        "Error",
        apiController.message.value,
      );
    }
  }

  @override
  void onClose() {
    bankAccountController.dispose();
    ifscController.dispose();
    super.onClose();
  }
}
