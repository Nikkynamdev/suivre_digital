import 'dart:convert';

import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:suivre_paynew/session/SessionManager.dart';

import '../../model/dashboard_model.dart';
import '../../url/api_url.dart';

class DashboardController extends GetxController {

  RxBool loading = false.obs;
  RxString message = "".obs;

  Rxn<DashboardModel> dashboard = Rxn<DashboardModel>();

  @override
  void onInit() {
    super.onInit();
    getDashboard();
  }

  Future<void> getDashboard() async {
    try {
      loading.value = true;

      final response = await http.post(
        Uri.parse(ApiConstants.Dashboard),
        headers: {"Accept": "application/json"},
        body: {"username":SessionManager.getUsername().toString()}
      );

      final jsonData = jsonDecode(response.body);
print("dashboard api respinseeeeeee${response.body}");
      message.value = jsonData["message"] ?? "";

      if (response.statusCode == 200 &&
          jsonData["status"] == true) {

        dashboard.value =
            DashboardModel.fromJson(jsonData);
      }

    } catch (e) {
      message.value = e.toString();
    } finally {
      loading.value = false;
    }
  }
}