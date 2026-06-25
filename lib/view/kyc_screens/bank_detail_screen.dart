import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../custom_widgets/color.dart';
import '../../../custom_widgets/custom_button.dart';
import '../../../custom_widgets/custom_field.dart';
import '../../../custom_widgets/custom_text.dart';
import '../../apis/kyc_apis/bank_details_api_controller.dart';
import '../../controller/bank_controller.dart';
import '../../custom_widgets/custom_bottom_sheet.dart';

class BankDetailsScreen extends StatefulWidget {
  const BankDetailsScreen({super.key});

  @override
  State<BankDetailsScreen> createState() =>
      _BankDetailsScreenState();
}

class _BankDetailsScreenState
    extends State<BankDetailsScreen> {
  final BankDetailsApiController apiController =
  Get.put(BankDetailsApiController());
  final BankController controller =
  Get.put(BankController());
  void showImagePickerBottomSheet() {
    CustomImagePickerBottomSheet.show(
      title: "Select Passbook Image",
      onCameraTap: () {
        controller.pickImage(
          ImageSource.camera,
        );
      },
      onGalleryTap: () {
        controller.pickImage(
          ImageSource.gallery,
        );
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
        centerTitle: true,
        title: CustomText(
          text: "Bank Details",
          textFontSize: w * .05,
          textFontWeight: FontWeight.w600,
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(w * .04),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              CustomText(
                text: "Bank Account Number",
                textFontSize: w * .040,
                textFontWeight:
                FontWeight.w600,
              ),

              SizedBox(height: h * .01),

              AppFormFields.custTextFormOther(
                context: context,
                controller: controller
                    .bankAccountController,
                hintText: "1234567890",
                keyboardType:
                TextInputType.number,
                prefixIcon: const Icon(
                  Icons.account_balance,
                ),
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return "Enter Account Number";
                  }
                  return null;
                },
              ),

              SizedBox(height: h * .025),

              CustomText(
                text: "IFSC Code",
                textFontSize: w * .040,
                textFontWeight:
                FontWeight.w600,
              ),

              SizedBox(height: h * .01),

              AppFormFields.custTextFormOther(
                context: context,
                controller:
                controller.ifscController,
                hintText: "SBIN0001234",
                textCapitalization:
                TextCapitalization
                    .characters,
                prefixIcon:
                const Icon(Icons.account_balance),
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return "Enter IFSC Code";
                  }



                  return null;
                },
              ),

              SizedBox(height: h * .03),

              CustomText(
                text: "Upload Bank Passbook",
                textFontSize: w * .040,
                textFontWeight:
                FontWeight.w600,
              ),

              SizedBox(height: h * .015),
              Obx(
                    () => _uploadCard(
                  image: controller.passbookImage.value,
                  title: "Upload Passbook Image",
                  w: w,
                  h: h,
                  onTap: () {
                    CustomImagePickerBottomSheet.show(
                      title: "Select Passbook Image",
                      onCameraTap: () {
                        controller.pickImage(ImageSource.camera);
                      },
                      onGalleryTap: () {
                        controller.pickImage(ImageSource.gallery);
                      },
                    );
                  },
                  errorText: controller.imageError.value.isEmpty
                      ? null
                      : controller.imageError.value,
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(w * .04),
        child:Obx(
              () => AppButtons.solid(
            context: context,
            width: double.infinity,
            text: controller
                .apiController.loading.value
                ? "Please Wait..."
                : "Submit",
            onClicked: controller
                .apiController.loading.value
                ? null
                : () => controller.submit(context),
          ),
        )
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
            height: h * .22,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
              BorderRadius.circular(
                12,
              ),
              border: Border.all(
                color: hasError
                    ? Colors.red
                    : AppColors.mediumGray,
              ),
            ),
            child: image == null
                ? Column(
              mainAxisAlignment:
              MainAxisAlignment
                  .center,
              children: [
                Icon(
                  Icons
                      .cloud_upload_outlined,
                  size: w * .12,
                  color: AppColors
                      .primaryblue,
                ),
                SizedBox(
                    height:
                    h * .01),
                CustomText(
                  text: title,
                  textColor:
                  Colors.grey,
                ),
              ],
            )
                : ClipRRect(
              borderRadius:
              BorderRadius.circular(
                  12),
              child: Image.file(
                image,
                fit: BoxFit.cover,
                width:
                double.infinity,
              ),
            ),
          ),
        ),

        if (hasError)
          Padding(
            padding:
            const EdgeInsets.only(
              top: 8,
            ),
            child: Container(
              width: double.infinity,
              padding:
              const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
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