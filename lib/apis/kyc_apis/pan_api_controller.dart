import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:suivre_paynew/session/SessionManager.dart';

import '../../url/api_url.dart';

class PanApiController extends GetxController {
  RxBool loading = false.obs;
  RxString message = "".obs;

  Future<bool> PanVerifyApi({
    required String pan,
    required String panImagePath,
  }) async {
    try {
      loading.value = true;

      var request = http.MultipartRequest(
        "POST",
        Uri.parse(ApiConstants.Aadhar),
      );

      request.headers.addAll({"Accept": "application/json"});

      request.fields.addAll({
        "action": "verify_pan",
        "pan": pan,
        "email": SessionManager.getEmail().toString(),
        "user_id": SessionManager.getUsername().toString(),
      });

      /// PAN IMAGE
      request.files.add(
        await http.MultipartFile.fromPath("pan_image", panImagePath),
      );

      var streamedResponse = await request.send();

      var response = await http.Response.fromStream(streamedResponse);

      print("PAN Verify Response: ${response.body}");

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
