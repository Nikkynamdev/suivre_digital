import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../session/SessionManager.dart';
import '../../url/api_url.dart';

class VerifyAadhaarOtpController extends GetxController {
  RxBool loading = false.obs;
  RxString message = "".obs;

  Future<bool> verifyOtp({
    required String refId,
    required String otp,
  }) async {
    try {
      loading.value = true;

      final response = await http.post(
        Uri.parse(ApiConstants.Aadhar),
        headers: {
          "Accept": "application/json",
        },
        body: {
          "action": "verify_otp",
          "reference_id": refId,
          "otp": otp,
          "user_id":SessionManager.getUsername().toString()
        },
      );

      print("Verify OTP Response : ${{
          "action": "verify_otp",
          "ref_id": refId,
          "otp": otp,
          "user_id":SessionManager.getUsername().toString()
    }}");
      print("responseeeeeee${response.body}");

      final jsonData = jsonDecode(response.body);

      message.value = jsonData["message"] ?? "";

      if (response.statusCode == 200 &&
          jsonData["status"].toString().toLowerCase() == "success") {
        return true;
      }

      return false;
    } catch (e) {
      message.value = e.toString();
      return false;
    } finally {
      loading.value = false;
    }
  }
}