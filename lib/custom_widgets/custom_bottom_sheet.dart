import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'custom_text.dart';
import 'color.dart';

class CustomImagePickerBottomSheet {
  static void show({
    required VoidCallback onCameraTap,
    required VoidCallback onGalleryTap,
    String title = "Select Image Source",
  }) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(25),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Handle
            Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const SizedBox(height: 20),

            CustomText(
              text: title,
              textFontSize: 18,
              textFontWeight: FontWeight.w600,
            ),

            const SizedBox(height: 20),

            /// Camera
            ListTile(
              onTap: () {
                Get.back();
                onCameraTap();
              },
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primaryblue.withOpacity(.1),

                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.camera_alt,
                  color: AppColors.primaryblue,
                ),
              ),
              title: const CustomText(
                text: "Camera",
                textFontWeight: FontWeight.w600,
              ),
              subtitle: const CustomText(
                text: "Take a new photo",
              ),
            ),

            const SizedBox(height: 10),

            /// Gallery
            ListTile(
              onTap: () {
                Get.back();
                onGalleryTap();
              },
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primaryblue.withOpacity(.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.photo_library,
                  color: AppColors.primaryblue,
                ),
              ),
              title: const CustomText(
                text: "Gallery",
                textFontWeight: FontWeight.w600,
              ),
              subtitle: const CustomText(
                text: "Choose from photos",
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}