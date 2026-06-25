import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:suivre_paynew/session/SessionManager.dart';

import '../../url/api_url.dart';

class AadharApiController extends GetxController {
  RxBool loading = false.obs;
  RxString message = "".obs;
  RxString username = "".obs;
  RxBool mobileloading = false.obs;
  RxBool emailloading = false.obs;
  RxString resetToken = "".obs;

  Future<bool> aadharApi({
    required String aadharNumber,
    required String aadhar_front,
    required String aadhar_back,
  }) async {
    try {
      loading.value = true;

      var request = http.MultipartRequest(
        'POST',
        Uri.parse(ApiConstants.Aadhar),
      );

      request.fields['action'] = 'generate_otp';
      request.fields['aadhaar'] = aadharNumber;
      request.fields['user_id'] = SessionManager.getUsername().toString();

      request.files.add(
        await http.MultipartFile.fromPath('aadhaar_front', aadhar_front),
      );

      request.files.add(
        await http.MultipartFile.fromPath('aadhaar_back', aadhar_back),
      );

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      print(
        "Response useriddddddd: ${SessionManager.getUsername().toString()}",
      );
      print("Status Code: ${response.statusCode}");
      print("Response: ${response.body}");

      final jsonData = jsonDecode(response.body);

      message.value = jsonData["message"] ?? "";

      if (jsonData["ref_id"] != null) {
        resetToken.value = jsonData["ref_id"].toString();
      }

      if (response.statusCode == 200 && jsonData["status"] == "success") {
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
