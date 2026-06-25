import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';

import '../../apis/kyc_apis/business_detail_api_controller.dart';
import '../../custom_widgets/color.dart';
import '../../custom_widgets/custom_button.dart';
import '../../custom_widgets/custom_field.dart';
import '../../custom_widgets/custom_text.dart';
import 'liveness_check_screen.dart';

class BusinessDetailsScreen extends StatefulWidget {
  const BusinessDetailsScreen({super.key});

  @override
  State<BusinessDetailsScreen> createState() => _BusinessDetailsScreenState();
}

class _BusinessDetailsScreenState extends State<BusinessDetailsScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController businessNameController = TextEditingController();

  final TextEditingController businessAddressController =
      TextEditingController();

  final TextEditingController businessEmailController = TextEditingController();
  final BusinessDetailApiController apiController = Get.put(
    BusinessDetailApiController(),
  );

  Future<void> submit() async {
    if (!_formKey.currentState!.validate()) return;

    bool success = await apiController.businessDetailApi(
      business_name: businessNameController.text.trim(),
      business_category: "Retailer", // replace with selected category
      business_address: businessAddressController.text.trim(),
      business_email: businessEmailController.text.trim(),
    );

    if (success) {
      Get.snackbar(
        backgroundColor: AppColors.green,
        "Success",
        apiController.message.value,
      );

      CustomNavigator.push(
        context,
        CheckLivenessScreen(),
        transition: TransitionType.slideLeft,
      );
    } else {
      Get.snackbar(
        backgroundColor: AppColors.lightred,
        "Error",
        apiController.message.value,
      );
    }
  }

  @override
  void dispose() {
    businessNameController.dispose();
    businessAddressController.dispose();
    businessEmailController.dispose();
    super.dispose();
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
          text: "Business Details",
          textFontSize: w * .05,
          textFontWeight: FontWeight.w600,
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(w * .04),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// BUSINESS NAME
              CustomText(
                text: "Business Name",
                textFontSize: w * .040,
                textFontWeight: FontWeight.w600,
              ),

              SizedBox(height: h * .01),

              AppFormFields.custTextFormOther(
                context: context,
                controller: businessNameController,
                hintText: "My Retail Shop",
                borderRadius: 8,
                prefixIcon: const Icon(Icons.store_outlined),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter Business Name";
                  }
                  return null;
                },
              ),

              SizedBox(height: h * .025),

              /// BUSINESS ADDRESS
              CustomText(
                text: "Business Address",
                textFontSize: w * .040,
                textFontWeight: FontWeight.w600,
              ),

              SizedBox(height: h * .01),

              AppFormFields.custTextFormOther(
                context: context,
                controller: businessAddressController,
                hintText: "123 Market Street",
                borderRadius: 8,
                maxLines: 3,
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(bottom: 40),
                  child: Icon(Icons.location_on_outlined),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter Business Address";
                  }
                  return null;
                },
              ),

              SizedBox(height: h * .025),

              /// BUSINESS EMAIL
              CustomText(
                text: "Business Email",
                textFontSize: w * .040,
                textFontWeight: FontWeight.w600,
              ),

              SizedBox(height: h * .01),

              AppFormFields.custTextFormOther(
                context: context,
                controller: businessEmailController,
                hintText: "shop@example.com",
                borderRadius: 8,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email_outlined),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter Business Email";
                  }

                  if (!RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  ).hasMatch(value)) {
                    return "Enter Valid Email";
                  }

                  return null;
                },
              ),

              SizedBox(height: h * .05),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(w * .04),
        child: Obx(
          () => AppButtons.solid(
            context: context,
            width: double.infinity,
            text: apiController.loading.value ? "Please Wait..." : "Next",
            onClicked: apiController.loading.value ? null : () => submit(),
          ),
        ),
      ),
    );
  }
}
