import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:suivre_paynew/session/SessionManager.dart';

import '../../url/api_url.dart';

class BankDetailsApiController extends GetxController {
  RxBool loading = false.obs;
  RxString message = "".obs;

  Future<bool> bankDetailApi({
    required String bank_acc,
    required String bank_ifsc,
    required String bank_passbook_img,
  }) async {
    try {
      loading.value = true;

      var request = http.MultipartRequest(
        "POST",
        Uri.parse(ApiConstants.Aadhar),
      );

      request.headers.addAll({"Accept": "application/json"});

      request.fields.addAll({
        "action": "bank_details",
        "bank_acc": bank_acc,
        "bank_ifsc": bank_ifsc,
        "user_id": SessionManager.getUsername().toString(),
      });

      /// PAN IMAGE
      request.files.add(
        await http.MultipartFile.fromPath("bank_passbook", bank_passbook_img),
      );

      var streamedResponse = await request.send();

      var response = await http.Response.fromStream(streamedResponse);

      print("BANK dETAIL Verify Response: ${response.body}");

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
