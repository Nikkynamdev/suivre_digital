import 'dart:async';
import 'package:get/get.dart';

class OtpTimerController extends GetxController {
  final RxInt secondsRemaining = 30.obs;
  final RxBool canResend = false.obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    canResend.value = false;
    secondsRemaining.value = 30;

    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (secondsRemaining.value > 0) {
          secondsRemaining.value--;
        } else {
          canResend.value = true;
          timer.cancel();
        }
      },
    );
  }

  void resendOtp() {
    // Call Resend OTP API here

    startTimer();

    Get.snackbar(
      "Success",
      "OTP Sent Successfully",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}