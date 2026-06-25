import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:image_picker/image_picker.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/custom_widgets/custom_text.dart';
import 'package:suivre_paynew/view/kyc_screens/aadhar_otp_screen.dart';
import '../../apis/kyc_apis/aadhar_api_controller.dart';
import '../../controller/aadhar_controller.dart';
import '../../custom_widgets/aadhar_inputformatter.dart';
import '../../custom_widgets/color.dart';
import '../../custom_widgets/custom_button.dart';
import '../../custom_widgets/custom_field.dart';

class AadhaarVerificationScreen extends StatefulWidget {
  const AadhaarVerificationScreen({super.key});

  @override
  State<AadhaarVerificationScreen> createState() =>
      _AadhaarVerificationScreenState();
}

class _AadhaarVerificationScreenState extends State<AadhaarVerificationScreen> {
  final TextEditingController aadhaarController = TextEditingController();

  final AadhaarVerificationController controller = Get.put(
    AadhaarVerificationController(),
  );
  final _formKey = GlobalKey<FormState>();
  final AadharApiController apiController = Get.put(AadharApiController());
  File? frontImage;
  File? backImage;

  String? frontImageError;
  String? backImageError;

  bool isConsentChecked = false;

  final ImagePicker picker = ImagePicker();

  Future<void> submit(double w, double h) async {
    if (!_formKey.currentState!.validate()) return;

    if (!controller.validateImages()) {
      Get.snackbar(
        "Error",
        "Upload both Aadhaar images",
        backgroundColor: AppColors.lightred,
      );
      return;
    }

    if (!isConsentChecked) {
      Get.snackbar(
        "Error",
        "Please accept consent",
        backgroundColor: AppColors.lightred,
      );
      return;
    }

    String aadhaarNumber = aadhaarController.text.replaceAll(" ", "");

    bool success = await apiController.aadharApi(
      aadharNumber: aadhaarController.text.replaceAll(" ", ""),
      aadhar_front: controller.frontImage.value!.path,
      aadhar_back: controller.backImage.value!.path,
    );

    if (success) {
      Get.to(
            () => AadhaarOtpScreen(
          refId: apiController.resetToken.value,
        ),
      );
    }
   else {
      Get.snackbar(
        "Error",
        apiController.message.value,
        backgroundColor: AppColors.lightred,
      );
    }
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
        title: CustomText(
          text: "Aadhaar Verification",
          textFontSize: w * 0.05,
          textFontWeight: FontWeight.w600,
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: w * 0.04, vertical: h * 0.05),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Aadhaar Field
              CustomText(
                text: "Aadhaar Number",
                textFontSize: w * 0.042,
                textFontWeight: FontWeight.w600,
              ),
              SizedBox(height: h * 0.015),

              AppFormFields.custTextFormOther(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                controller: aadhaarController,
                prefixIcon: Icon(Icons.badge_outlined, size: w * 0.06),
                hintText: "1234 5678 9012",
                borderRadius: 5,
                context: context,

                inputFormatters: [AadhaarInputFormatter()],

                keyboardType: TextInputType.number,

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Aadhaar Number";
                  }

                  // remove spaces before validation
                  String cleanValue = value.replaceAll(' ', '');

                  if (cleanValue.length != 12) {
                    return "Aadhaar must be 12 digits";
                  }

                  return null;
                },
              ),

              SizedBox(height: h * 0.025),

              /// FRONT IMAGE
              CustomText(
                text: "Upload Aadhaar Front",
                textFontSize: w * 0.042,
                textFontWeight: FontWeight.w600,
              ),
              SizedBox(height: h * 0.015),

              Obx(
                () => _uploadCard(
                  image: controller.frontImage.value,
                  title: "Upload Front Side",
                  w: w,
                  h: h,
                  onTap: () {
                    controller.showImagePicker(isFront: true);
                  },
                  errorText: controller.frontImageError.value.isEmpty
                      ? null
                      : controller.frontImageError.value,
                ),
              ),

              SizedBox(height: h * 0.02),

              /// BACK IMAGE
              CustomText(
                text: "Upload Aadhaar Back",
                textFontSize: w * 0.042,
                textFontWeight: FontWeight.w600,
              ),
              SizedBox(height: h * 0.015),

              Obx(
                () => _uploadCard(
                  image: controller.backImage.value,
                  title: "Upload Back Side",
                  w: w,
                  h: h,
                  onTap: () {
                    controller.showImagePicker(isFront: false);
                  },
                  errorText: controller.backImageError.value.isEmpty
                      ? null
                      : controller.backImageError.value,
                ),
              ),

              SizedBox(height: h * 0.03),

              /// CONSENT
              Row(
                children: [
                  Checkbox(
                    value: isConsentChecked,
                    onChanged: (value) {
                      setState(() {
                        isConsentChecked = value ?? false;
                      });
                    },
                    fillColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.selected)) {
                        return AppColors.primaryblue;
                      }
                      return AppColors.white;
                    }),
                    checkColor: Colors.white,
                    side: const BorderSide(color: AppColors.primaryblue),
                  ),
                  Expanded(
                    child: CustomText(
                      text:
                          "I agree to use my Aadhaar for verification purpose.",
                      textFontSize: w * 0.033,
                    ),
                  ),
                ],
              ),

              SizedBox(height: h * 0.03),

              /// SUBMIT BUTTON
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(w * 0.05),
        child: Obx(
              () => AppButtons.solid(
            width: double.infinity,
            context: context,
            text: apiController.loading.value ? "Please Wait..." : "Next",
            onClicked: apiController.loading.value
                ? null
                : () => submit(w, h),
          ),
        ),
      ),
    );
  }

  /// UPLOAD CARD (WITH VALIDATION)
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
              color: AppColors.white,
              borderRadius: BorderRadius.circular(w * 0.04),
              border: Border.all(
                color: hasError ? AppColors.red : AppColors.mediumGray,
                width: hasError ? 1.5 : 1,
              ),
            ),
            child: image == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.cloud_upload_outlined,
                        size: w * 0.12,
                        color: hasError ? AppColors.red : AppColors.primaryblue,
                      ),
                      SizedBox(height: h * 0.01),
                      CustomText(
                        text: title,
                        textFontSize: w * 0.038,
                        textColor: Colors.grey,
                      ),
                    ],
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(w * 0.04),
                    child: Image.file(
                      image!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
          ),
        ),

        if (hasError)
          Padding(
            padding: EdgeInsets.only(top: h * 0.008, left: w * 0.02),
            child: Text(
              errorText!,
              style: TextStyle(color: AppColors.red, fontSize: w * 0.032),
            ),
          ),
      ],
    );
  }
}
