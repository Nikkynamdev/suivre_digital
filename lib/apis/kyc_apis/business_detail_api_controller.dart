import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:suivre_paynew/session/SessionManager.dart';

import '../../url/api_url.dart';

class BusinessDetailApiController extends GetxController {
  RxBool loading = false.obs;
  RxString message = "".obs;

  Future<bool> businessDetailApi({
    required String business_name,
    required String business_category,
    required String business_address,
    required String business_email,
  }) async {
    try {
      loading.value = true;

      final response = await http.post(
        Uri.parse(ApiConstants.Aadhar),
        headers: {"Accept": "application/json"},
        body: {
          "action": "business_details",
          "business_name": business_name,
          "business_category": business_category,
          "business_address": business_address,
          "business_email": business_email,
          "user_id": SessionManager.getUsername().toString(),
        },
      );

      print("Verify OTP Response : ${response.body}");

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
