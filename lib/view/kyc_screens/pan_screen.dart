import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../custom_widgets/color.dart';
import '../../../custom_widgets/custom_button.dart';
import '../../../custom_widgets/custom_field.dart';
import '../../../custom_widgets/custom_text.dart';
import '../../apis/kyc_apis/pan_api_controller.dart';
import '../../controller/pan_controller.dart';
import '../../custom_widgets/custom_bottom_sheet.dart';

class PanScreen extends StatefulWidget {
  const PanScreen({super.key});

  @override
  State<PanScreen> createState() => _PanScreenState();
}

class _PanScreenState extends State<PanScreen> {
  final PanController controller = Get.put(PanController());
  final PanApiController apiController = Get.put(PanApiController());

  void showImagePickerBottomSheet() {
    CustomImagePickerBottomSheet.show(
      title: "Select PAN Image",
      onCameraTap: () {
        controller.pickImage(ImageSource.camera);
      },
      onGalleryTap: () {
        controller.pickImage(ImageSource.gallery);
      },
    );
  }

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
          text: "PAN Verification",
          textFontSize: w * 0.05,
          textFontWeight: FontWeight.w600,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: w * 0.04,
          vertical: h * 0.03,
        ),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// PAN NUMBER
              CustomText(
                text: "PAN Number",
                textFontSize: w * 0.042,
                textFontWeight: FontWeight.w600,
              ),

              SizedBox(height: h * 0.015),

              AppFormFields.custTextFormOther(
                context: context,
                controller: controller.panNumberController,
                hintText: "ABCDE1234F",
                borderRadius: 5,
                keyboardType: TextInputType.text,
                maxLength: 10,
                textCapitalization: TextCapitalization.characters,
                prefixIcon: Icon(
                  Icons.badge_outlined,
                  size: w * 0.06,
                ),
                autovalidateMode:
                AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return "Enter PAN Number";
                  }

                  if (!RegExp(
                    r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$',
                  ).hasMatch(
                    value.trim().toUpperCase(),
                  )) {
                    return "Enter Valid PAN Number";
                  }

                  return null;
                },
              ),

              SizedBox(height: h * 0.03),

              /// PAN IMAGE
              CustomText(
                text: "Upload PAN Card",
                textFontSize: w * 0.042,
                textFontWeight: FontWeight.w600,
              ),

              SizedBox(height: h * 0.015),

              Obx(
                    () => _uploadCard(
                  image: controller.panImage.value,
                  title: "Upload PAN Front Side",
                  w: w,
                  h: h,
                  onTap: showImagePickerBottomSheet,
                  errorText: controller.imageError.value.isEmpty
                      ? null
                      : controller.imageError.value,
                ),
              ),

              SizedBox(height: h * 0.03),

              /// CONSENT
              Obx(
                    () => Row(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Checkbox(
                      value: controller
                          .consentChecked.value,
                      onChanged: (value) {
                        controller.consentChecked
                            .value = value ?? false;
                      },
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: h * 0.015,
                        ),
                        child: CustomText(
                          text:
                          "I agree to use my PAN card for verification purpose.",
                          textFontSize: w * 0.033,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(w * 0.05),
        child: AppButtons.solid(
          context: context,
          width: double.infinity,
          text: "Next",
          onClicked:(){ controller.submit(context);}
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
    final hasError = errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: h * 0.22,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
              BorderRadius.circular(w * 0.04),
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
              MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.cloud_upload_outlined,
                  size: w * 0.12,
                  color:
                  AppColors.primaryblue,
                ),
                SizedBox(
                  height: h * 0.01,
                ),
                CustomText(
                  text: title,
                  textFontSize: w * 0.038,
                  textColor: Colors.grey,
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
                width: double.infinity,
              ),
            ),
          ),
        ),

        if (hasError)
          Padding(
            padding: EdgeInsets.only(
              top: h * 0.008,
              left: w * 0.02,
            ),
            child: Text(
              errorText!,
              style: TextStyle(
                color: Colors.red,
                fontSize: w * 0.032,
              ),
            ),
          ),
      ],
    );
  }
}