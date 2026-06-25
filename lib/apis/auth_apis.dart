import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:suivre_paynew/session/SessionManager.dart';

import '../url/api_url.dart';

class Auth extends GetxController {
  RxBool loading = false.obs;
  RxString message = "".obs;
  RxString username = "".obs;
  RxBool mobileloading = false.obs;
  RxBool emailloading = false.obs;
  RxString resetToken = "".obs;
  Future<bool> registerApi({
    required String fullname,
    required String email,
    required String mobile,
    required String Role,
  }) async {
    try {
      loading.value = true;

      final response = await http.post(
        Uri.parse(ApiConstants.register),
        headers: {"Accept": "application/json"},
        body: {
          "fullname": fullname,
          "email": email,
          "mobile": mobile,
          "role": Role,
        },
      );

      print("Status Code : ${response.statusCode}");
      print("Response : ${response.body}");

      final jsonData = jsonDecode(response.body);

      bool status = jsonData["status"] ?? false;

      message.value = jsonData["message"] ?? "No message";

      final data = jsonData["data"];

      if (response.statusCode == 200 && status == true) {
        if (data != null) {
          username.value = data["username"]?.toString() ?? "";
          print("usrnameeeeeeeeeeeeeeeeeeeeeee${username.value}");
        }

        return true;
      } else {
        return false;
      }
    } catch (e) {
      message.value = "Exception: ${e.toString()}";
      print(e);

      return false;
    } finally {
      loading.value = false;
    }
  }

  RxString password = "".obs;
  RxString mpin = "".obs;
  RxString name = "".obs;
  RxString email = "".obs;

  Future<bool> registerOTPverifyApi({
    required String userName,

  }) async {
    try {
      loading.value = true;

      final response = await http.post(
        Uri.parse(ApiConstants.registerOtp),

        headers: {"Accept": "application/json"},

        body: { "username": userName, },
      );

      print("Status Code : ${response.statusCode}");
      print("Response : ${response.body}");

      final jsonData = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        bool status = jsonData["status"] ?? false;

        String message = jsonData["message"] ?? "";

        if (status) {
          final data = jsonData["data"];

          username.value = data["username"] ?? "";
          SessionManager.setUsername(username.value);
          password.value = data["password"] ?? "";
          SessionManager.setPwd(password.value);
          mpin.value = data["mpin"] ?? "";
          SessionManager.setMpin(mpin.value);
          name.value = data["name"] ?? "";

          email.value = data["email"] ?? "";
          print("mpinnnnnnnnnnnnnnn${SessionManager.getMpin()}");
          print("paswordddddddd${SessionManager.getPwd()}");
          print("usernameeeeeeee${SessionManager.getUsername()}");
        }

        Get.snackbar(
          status ? "Success" : "Error",
          message,
          backgroundColor: status ? Colors.green : Colors.red,
          colorText: Colors.white,
        );

        return status;
      } else {
        Get.snackbar(
          "Error",
          jsonData["message"] ?? "Something went wrong",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );

        return false;
      }
    } catch (e) {
      print(e);

      Get.snackbar(
        "Exception",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return false;
    } finally {
      loading.value = false;
    }
  }

  Future<bool> LoginApi({
    required String Username,
    required String password,
  }) async {
    try {
      loading.value = true;
      final response = await http.post(
        Uri.parse(ApiConstants.login), // better rename later
        headers: {"Accept": "application/json"},
        body: {"username": Username, "password": password},
      );

      print("Status Code : ${response.statusCode}");
      print("Response : ${response.body}");

      final jsonData = jsonDecode(response.body);

      bool status = jsonData["status"] ?? false;

      message.value = jsonData["message"] ?? "No message";
      if (status) {
        final data = jsonData["data"];

        username.value = data["username"] ?? "";
        SessionManager.setUsername(username.value);

        print("usernameeeeeeee${SessionManager.getUsername()}");
      }
      return status;
    } catch (e) {
      message.value = "Exception: ${e.toString()}";
      print(e);

      return false;
    } finally {
      loading.value = false;
    }
  }

  Future<bool> LoginOtpverifyApi({
    required String userName,
    required String otp,
  }) async {
    try {
      loading.value = true;

      final response = await http.post(
        Uri.parse(ApiConstants.LoginOtpverify),
        headers: {"Accept": "application/json"},
        body: {
          "username": userName,
          "otp": otp,
        },
      );

      print("Status Code : ${response.statusCode}");
      print("Response : ${response.body}");

      final jsonData = jsonDecode(response.body);

      bool status = jsonData["status"] ?? false;

      message.value = jsonData["message"] ?? "No message";

      if (status) {
        username.value = jsonData["username"]?.toString() ?? "";
      }

      return status;
    } catch (e) {
      message.value = "Exception: ${e.toString()}";
      print(e);
      return false;
    } finally {
      loading.value = false;
    }
  }

  Future<bool> ForgtPwd({required String username}) async {
    try {
      loading.value = true;
      final response = await http.post(
        Uri.parse(ApiConstants.forgotPwd), // better rename later
        headers: {"Accept": "application/json"},
        body: {"username": username.toString()},
      );

      print("Status Code : ${response.statusCode}");
      print("Response : ${response.body}");

      final jsonData = jsonDecode(response.body);

      bool status = jsonData["status"] ?? false;

      message.value = jsonData["message"] ?? "No message";

      return status;
    } catch (e) {
      message.value = "Exception: ${e.toString()}";
      print(e);

      return false;
    } finally {
      loading.value = false;
    }
  }

  Future<bool> ForgtOtpverify({
    required String username,
    required String otp,
    required String email_otp,
  }) async {
    try {
      loading.value = true;
      final response = await http.post(
        Uri.parse(ApiConstants.forgotOtpverify), // better rename later
        headers: {"Accept": "application/json"},
        body: {"username": username, "otp": otp, "email_otp": email_otp},
      );

      print("Status Code : ${response.statusCode}");
      print("Response : ${response.body}");

      final jsonData = jsonDecode(response.body);

      bool status = jsonData["status"] ?? false;

      message.value = jsonData["message"] ?? "No message";
      if (status) {
        final data = jsonData["data"];
        resetToken.value = data["reset_token"] ?? "";
      }
      return status;
    } catch (e) {
      message.value = "Exception: ${e.toString()}";
      print(e);

      return false;
    } finally {
      loading.value = false;
    }
  }

  Future<bool> MobileOtpverify({
    required String username,
    required String mobileOtp,
  }) async {
    try {
      mobileloading.value = true;
      final response = await http.post(
        Uri.parse(ApiConstants.ForgotmobileOtpVerify), // better rename later
        headers: {"Accept": "application/json"},
        body: {"username": username, "otp": mobileOtp},
      );
      mobileloading.value = false;
      print("Status Code : ${response.statusCode}");
      print("Response mobile otp verifyt : ${response.body}");

      final jsonData = jsonDecode(response.body);

      bool status = jsonData["status"] ?? false;

      message.value = jsonData["message"] ?? "No message";

      return status;
    } catch (e) {
      message.value = "Exception: ${e.toString()}";
      print(e);

      return false;
    } finally {
      loading.value = false;
    }
  }

  Future<bool> EmailOtpverify({
    required String username,
    required String emailOtp,
  }) async {
    try {
      emailloading.value = true;
      final response = await http.post(
        Uri.parse(ApiConstants.ForgotemailOtpverify), // better rename later
        headers: {"Accept": "application/json"},
        body: {"username": username, "email_otp": emailOtp},
      );

      emailloading.value = false;
      print("Status Code : ${response.statusCode}");
      print("Response : ${response.body}");

      final jsonData = jsonDecode(response.body);

      bool status = jsonData["status"] ?? false;

      message.value = jsonData["message"] ?? "No message";

      return status;
    } catch (e) {
      message.value = "Exception: ${e.toString()}";
      print(e);

      return false;
    } finally {
      loading.value = false;
    }
  }

  Future<bool> ForgotNewPwd({
    required String username,
    required String reset_token,
    required String newPassword,
    required String confirmPwd,
  }) async {
    try {
      loading.value = true;
      final response = await http.post(
        Uri.parse(ApiConstants.ForgotnewPwd), // better rename later
        headers: {"Accept": "application/json"},
        body: {
          "username": username,
          "reset_token": reset_token,
          "new_password": newPassword,
          "confirm_password": confirmPwd,
        },
      );

      print("Status Code : ${response.statusCode}");
      print("Response : ${response.body}");

      final jsonData = jsonDecode(response.body);

      bool status = jsonData["status"] ?? false;

      message.value = jsonData["message"] ?? "No message";


      return status;
    } catch (e) {
      message.value = "Exception: ${e.toString()}";
      print(e);

      return false;
    } finally {
      loading.value = false;
    }
  }
  Future<bool> MobileRegisterOtpverify({
    required String username,
    required String mobileOtp,
  }) async {
    try {
      mobileloading.value = true;
      final response = await http.post(
        Uri.parse(ApiConstants.RegistermobileOtpVerify), // better rename later
        headers: {"Accept": "application/json"},
        body: {"username": username, "otp": mobileOtp},
      );
      mobileloading.value = false;
      print("Status Code : ${response.statusCode}");
      print("Response mobile otp verifyt : ${response.body}");

      final jsonData = jsonDecode(response.body);

      bool status = jsonData["status"] ?? false;

      message.value = jsonData["message"] ?? "No message";

      return status;
    } catch (e) {
      message.value = "Exception: ${e.toString()}";
      print(e);

      return false;
    } finally {
      loading.value = false;
    }
  }

  Future<bool> EmailOtpRegisterverify({
    required String username,
    required String emailOtp,
  }) async {
    try {
      emailloading.value = true;
      final response = await http.post(
        Uri.parse(ApiConstants.RegisteremailOtpverify), // better rename later
        headers: {"Accept": "application/json"},
        body: {"username": username, "email_otp": emailOtp},
      );
      print("bodyyyyyyyyyy : ${{"username": username, "email_otp": emailOtp}}");
      emailloading.value = false;
      print("Status Code : ${response.statusCode}");
      print("Response : ${response.body}");

      final jsonData = jsonDecode(response.body);

      bool status = jsonData["status"] ?? false;

      message.value = jsonData["message"] ?? "No message";

      return status;
    } catch (e) {
      message.value = "Exception: ${e.toString()}";
      print(e);

      return false;
    } finally {
      loading.value = false;
    }
  }
}
