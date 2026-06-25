import 'package:flutter/material.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';
import '../../custom_widgets/custom_text.dart';

class LinkYourAccountScreen extends StatelessWidget {
  LinkYourAccountScreen({super.key});

  final List<Map<String, String>> banks = [
    {"name": "Axis Bank", "image": "assets/images/bank_logo/axis.png"},
    {"name": "ICICI Bank", "image": "assets/images/bank_logo/icici.png"},
    {"name": "IndusInd Bank", "image": "assets/images/bank_logo/indusland.png"},
    {"name": "Yes Bank", "image": "assets/images/bank_logo/yes.png"},
    {"name": "IDFC FIRST Bank", "image": "assets/images/bank_logo/idfc.png"},
    {"name": "RBL Bank", "image": "assets/images/bank_logo/rbl.png"},
    {"name": "AU Bank", "image": "assets/images/bank_logo/AUBANK.png"},
  ];

  final List<Map<String, String>> comingSoonBanks = [
    {"name": "SBI Bank", "image": "assets/images/bank_logo/sbi.png"},
    {"name": "HDFC Bank", "image": "assets/images/bank_logo/hdfc.png"},
    {"name": "Kotak Mahindra", "image": "assets/images/bank_logo/kotak.png"},
    {"name": "Standard Chartered", "image": "assets/images/bank_logo/stb_bank.png"},
    {"name": "DBS Bank", "image": "assets/images/bank_logo/dbs.png"},
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    // 🔥 Responsive grid
    final crossAxisCount = width < 360
        ? 2
        : width < 600
        ? 3
        : 4;

    return Scaffold(
      backgroundColor: AppColors.lightGray,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: height * 0.02),

                /// HEADER
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(
                        Icons.arrow_back,
                        size: width * 0.06,
                        color: const Color(0xff2D2D4D),
                      ),
                    ),

                    SizedBox(width: width * 0.02),

                    CustomText(text:
                      "Link Your Account",

                        textFontSize: width * 0.055,
                        textFontWeight: FontWeight.w700,

                    ),
                  ],
                ),

                SizedBox(height: height * 0.02),

                CustomText(text:
                  "Select Bank to Link or Open an Account",

                    textFontSize: width * 0.04,
                    textFontWeight: FontWeight.w500,
                ),

                SizedBox(height: height * 0.025),

                /// ACTIVE BANKS
                _buildGrid(context, banks, crossAxisCount, width, height),

                SizedBox(height: height * 0.03),

                CustomText(text:
                  "Coming Soon",    textFontSize: width * 0.05,
                    textFontWeight: FontWeight.w600,
                    textColor: const Color(0xff2D2D4D),

                ),

                SizedBox(height: height * 0.02),

                /// COMING SOON BANKS
                _buildGrid(context, comingSoonBanks, crossAxisCount, width, height),

                SizedBox(height: height * 0.04),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGrid(
      BuildContext context,
      List<Map<String, String>> data,
      int crossAxisCount,
      double width,
      double height,
      ) {
    return GridView.builder(
      itemCount: data.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: width * 0.03,
        mainAxisSpacing: height * 0.015,
        childAspectRatio: 0.9,
      ),
      itemBuilder: (context, index) {
        final item = data[index];

        return InkWell(
          onTap: () {
            debugPrint("Selected Bank: ${item["name"]}");
          },
          child: BankCard(
            bankName: item["name"]!,
            bankImage: item["image"]!,
          ),
        );
      },
    );
  }
}

/// ================= BANK CARD =================
class BankCard extends StatelessWidget {
  final String bankName;
  final String bankImage;

  const BankCard({
    super.key,
    required this.bankName,
    required this.bankImage,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    return Container(
      padding: EdgeInsets.all(width * 0.025),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          /// IMAGE (RESPONSIVE)
          SizedBox(
            height: width * 0.12,
            width: width * 0.12,
            child: Image.asset(
              bankImage,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.image_not_supported);
              },
            ),
          ),

          SizedBox(height: height * 0.01),

          /// TEXT
          CustomText(text:
            bankName,
            textalign: TextAlign.center,
            maxLines: 2,
                textFontSize: width * 0.03,
              textFontWeight: FontWeight.w600,
              textColor: const Color(0xff2D2D4D),

          ),
        ],
      ),
    );
  }
}