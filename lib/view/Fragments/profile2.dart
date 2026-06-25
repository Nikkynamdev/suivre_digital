import 'package:flutter/material.dart';
import 'package:suivre_paynew/custom_widgets/color.dart';
import 'package:suivre_paynew/custom_widgets/custom_navigator.dart';
import 'package:suivre_paynew/view/auth_screens/splash_screen.dart';
import '../../custom_widgets/custom_text.dart';
import '../../session/SessionManager.dart';

class Profile2Screen extends StatefulWidget {
  const Profile2Screen({super.key});

  @override
  State<Profile2Screen> createState() => _Profile2ScreenState();
}

class _Profile2ScreenState extends State<Profile2Screen> {
  bool isLockEnabled = false;
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          /// 🔵 HEADER
          Container(
            width: w,
            padding: EdgeInsets.only(
              left: w * 0.05,
              right: w * 0.05,
              top: h * 0.04,
              bottom: h * 0.01, // 🔽 reduce this
            ),
            decoration: BoxDecoration(color: Colors.blue.shade50),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Top Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      text: "Profile",
                      textFontSize: w * 0.06,
                      textFontWeight: FontWeight.bold,
                    ),
                    const Icon(Icons.qr_code_scanner),
                  ],
                ),

                /// Name + Avatar
              ],
            ),
          ),

          /// 🔽 BODY
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              // padding: EdgeInsets.symmetric(horizontal: w * 0.04),
              children: [
                Container(
                  //  width: w,
                  padding: EdgeInsets.symmetric(
                    horizontal: w * 0.04,
                    vertical: h * 0.03,
                  ),
                  decoration: BoxDecoration(color: Colors.blue.shade50),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: "Pragya Nand Tiwari",
                            textFontSize: w * 0.045,
                            textFontWeight: FontWeight.w600,
                          ),
                          SizedBox(height: h * 0.005),
                          CustomText(
                            text: "TERRAPAY SOLUTIONS",
                            textFontSize: w * 0.03,
                            textColor: Colors.grey,
                          ),
                        ],
                      ),
                      CircleAvatar(
                        radius: w * 0.08,
                        backgroundColor: Colors.blue.shade100,
                        child: CustomText(
                          text: "PNT",
                          textFontSize: w * 0.04,
                          textFontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: w * 0.04),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sectionTitle("MY ACCOUNT"),
                      menuItem(Icons.person_outline, "Edit Profile"),
                      menuItem(Icons.description_outlined, "Statements"),
                      menuItem(Icons.receipt_long_outlined, "Invoices"),
                      menuItem(Icons.folder_open_outlined, "Resources"),

                      sectionTitle("SUPPORT"),
                      menuItem(Icons.headphones_outlined, "Helpdesk"),
                      menuItem(Icons.policy_outlined, "Policies"),

                      sectionTitle("SECURITY"),
                      menuItem(Icons.lock_outline, "Change iPIN"),
                      switchItem(Icons.lock, "Lock Screen", isLockEnabled, (
                        val,
                      ) {
                        setState(() => isLockEnabled = val);
                      }),

                      sectionTitle("SHARE"),
                      menuItem(Icons.star_border, "Rate Us"),
                      menuItem(Icons.share_outlined, "Invite your friends"),
                      switchItem(
                        Icons.dark_mode_outlined,
                        "Dark mode",
                        isDarkMode,
                        (val) {
                          setState(() => isDarkMode = val);
                        },
                      ),

                      menuItem(Icons.info_outline, "About Device"),
                      menuItem(Icons.delete_outline, "Clear Cache"),
                      menuItem(Icons.logout, "Logout", onTap: _logout),

                      SizedBox(height: h * 0.02),

                      /// Footer
                      Center(
                        child: Column(
                          children: [
                            CustomText(
                              text: "Suivre Pay",
                              textFontSize: w * 0.05,
                              textFontWeight: FontWeight.bold,
                              textColor: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 5),
                            CustomText(
                              text: "Made with ❤️ in India",
                              textFontSize: w * 0.03,
                              textColor: Colors.grey,
                            ),
                            CustomText(
                              text: "v 12.5.3",
                              textFontSize: w * 0.03,
                              textColor: Colors.grey,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: h * 0.02),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _logout() async {
    final bool? result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(Icons.logout_rounded, color: AppColors.orange, size: 22),
              SizedBox(width: 8),
              CustomText(
                text: "Logout",
                textFontWeight: FontWeight.bold,
                textFontSize: 20,
              ),
            ],
          ),
          content: CustomText(text: "Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: CustomText(text: "Cancel", textColor: AppColors.black),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                fixedSize: Size(100, 40),
                backgroundColor: AppColors.orange,
                foregroundColor: AppColors.white,
              ),
              child: CustomText(text: "Logout", textFontSize: 15),
            ),
          ],
        );
      },
    );

    if (result == true) {
      // Update login status
      await SessionManager.prefs.setBool("is_logged_in", false);
      await SessionManager.clearSession();
      // Optional: clear saved credentials
      await SessionManager.prefs.remove(SessionManager.KEY_USERNAME);
      await SessionManager.prefs.remove(SessionManager.KEY_PWD);
      await SessionManager.prefs.remove(SessionManager.KEY_MPIN);

      if (!mounted) return;

      CustomNavigator.pushReplacement(
        context,
        SplashScreen(),
        transition: TransitionType.slideLeft,
      );
    }
  }

  /// 🔹 Section Title
  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: CustomText(
        text: title,
        textFontSize: 12,
        textFontWeight: FontWeight.bold,
        textColor: Colors.grey,
      ),
    );
  }

  Widget menuItem(IconData icon, String title, {VoidCallback? onTap}) {
    return ListTile(
      dense: true,
      visualDensity: const VisualDensity(vertical: -2),
      minLeadingWidth: 30,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.blue, size: 20),
      title: CustomText(text: title, textFontSize: 16),
      trailing: const Icon(Icons.chevron_right, size: 18),
      onTap: onTap,
    );
  }

  /// 🔹 Switch Item
  Widget switchItem(
    IconData icon,
    String title,
    bool value,
    Function(bool) onChanged,
  ) {
    return ListTile(
      dense: true,
      visualDensity: const VisualDensity(vertical: -3),
      minLeadingWidth: 30,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.blue, size: 20),
      title: CustomText(text: title, textFontSize: 14),
      trailing: Transform.scale(
        scale: 0.8, // 🔽 reduce size (try 0.7–0.9)
        child: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.primaryblue,
          activeTrackColor: Colors.blue.shade200,
        ),
      ),
    );
  }
}
