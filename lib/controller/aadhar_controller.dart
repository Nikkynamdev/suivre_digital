import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../custom_widgets/custom_bottom_sheet.dart';

class AadhaarVerificationController extends GetxController {
  final ImagePicker picker = ImagePicker();

  Rx<File?> frontImage = Rx<File?>(null);
  Rx<File?> backImage = Rx<File?>(null);

  RxString frontImageError = ''.obs;
  RxString backImageError = ''.obs;

  Future<void> pickImage({
    required bool isFront,
    required ImageSource source,
  }) async {
    final XFile? image = await picker.pickImage(source: source);

    if (image == null) return;

    if (isFront) {
      frontImage.value = File(image.path);
      frontImageError.value = '';
    } else {
      backImage.value = File(image.path);
      backImageError.value = '';
    }
  }

  void showImagePicker({required bool isFront}) {
    CustomImagePickerBottomSheet.show(
      title: "Select Image Source",
      onCameraTap: () {
        pickImage(
          isFront: isFront,
          source: ImageSource.camera,
        );
      },
      onGalleryTap: () {
        pickImage(
          isFront: isFront,
          source: ImageSource.gallery,
        );
      },
    );
  }

  bool validateImages() {
    bool valid = true;

    if (frontImage.value == null) {
      frontImageError.value = "Please upload front image";
      valid = false;
    }

    if (backImage.value == null) {
      backImageError.value = "Please upload back image";
      valid = false;
    }

    return valid;
  }
}