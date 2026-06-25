import 'package:flutter/material.dart';
import 'package:suivre_paynew/custom_widgets/custom_text.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';

class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {

  String selectedType = "Select Contact Type";

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController companyCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();

  /// 🔹 BOTTOM SHEET
  void showTypeSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  /// 🔹 DRAG HANDLE
                  Container(
                    height: 4,
                    width: 40,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  /// 🔹 TITLE
                  CustomText(
                    text: "Select Contact Type",
                    textFontSize: 16,
                    textFontWeight: FontWeight.w600,
                  ),

                  const SizedBox(height: 16),

                  /// 🔹 OPTIONS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _typeCard("Retailer", setModalState),
                      _typeCard("User", setModalState),
                      _typeCard("Vendor", setModalState),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }
  IconData _getIcon(String type) {
    switch (type) {
      case "Retailer":
        return Icons.storefront_outlined;
      case "User":
        return Icons.person_outline;
      case "Vendor":
        return Icons.business_outlined;
      default:
        return Icons.circle;
    }
  }
  Widget _typeCard(String type, Function setModalState) {
    bool isSelected = selectedType == type;

    return GestureDetector(
      onTap: () {
        setModalState(() {
          selectedType = type;
        });
        setState(() {});
        Navigator.pop(context);
      },

      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryblue
                : Colors.grey.shade300,
          ),
          color: isSelected
              ? AppColors.primaryblue.withOpacity(0.1)
              : Colors.white,
        ),

        child: Column(
          children: [
            Icon(
              _getIcon(type),
              color: isSelected
                  ? AppColors.primaryblue
                  : Colors.grey,
            ),
            const SizedBox(height: 6),
            CustomText(
              text: type,
              textColor: isSelected
                  ? AppColors.primaryblue
                  : Colors.grey,
              textFontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }
  Widget _typeItem(String type) {
    return ListTile(
      title: CustomText(text: type),
      onTap: () {
        setState(() {
          selectedType = type;
        });
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 🔹 HEADER
              Row(
                children: [
                  const Icon(Icons.arrow_back),
                  const SizedBox(width: 10),
                  CustomText(
                    text: "Add Contact",
                    textFontSize: 20,
                    textFontWeight: FontWeight.w600,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// 🔹 FORM CARD
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.grey.shade300),
                    ),

                    child: Column(
                      children: [

                        /// 🔹 CONTACT TYPE
                        GestureDetector(
                          onTap: showTypeSheet,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: AppColors.primaryblue),
                              color: AppColors.primaryblue.withOpacity(0.05),
                            ),
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                CustomText(
                                  text: selectedType,
                                  textColor: selectedType ==
                                      "Select Contact Type"
                                      ? Colors.grey
                                      : AppColors.primaryblue,
                                ),
                                Icon(Icons.keyboard_arrow_down,
                                    color: AppColors.primaryblue),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        /// 🔹 INPUTS
                        _inputField("Contact Person Name", nameCtrl),
                        _inputField("Company Name", companyCtrl),
                        _inputField("Email ID", emailCtrl),
                        _inputField("Phone Number", phoneCtrl,
                            isPhone: true),
                      ],
                    ),
                  ),
                ),
              ),

              /// 🔹 ADD BUTTON
              Container(
                height: 55,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primaryblue,
                      AppColors.primaryblue.withOpacity(0.7),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: CustomText(
                    text: "Add Contact",
                    textColor: Colors.white,
                    textFontSize: 16,
                    textFontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 INPUT FIELD WIDGET
  Widget _inputField(String hint, TextEditingController controller,
      {bool isPhone = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          controller: controller,
          keyboardType:
          isPhone ? TextInputType.phone : TextInputType.text,
          decoration: InputDecoration(
            hintText: hint,
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}