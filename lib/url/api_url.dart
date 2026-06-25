class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://suivrepay.com/User/Api/';

  static const String register = '$baseUrl/register_init.php';
  static const String registerOtp = '$baseUrl/register_verify_final.php';
  static const String login = '$baseUrl/login_init.php';
  static const String forgotPwd = '$baseUrl/forgot_init.php';
  static const String forgotOtpverify="$baseUrl/forgot_verify_final.php";
  static const String ForgotmobileOtpVerify="$baseUrl/forgot_verify_mob_otp.php";
  static const String ForgotemailOtpverify="$baseUrl/forgot_verify_email_otp.php";
  static const String ForgotnewPwd="$baseUrl/forgot_update.php";
  static const String Dashboard= "$baseUrl/dashboard.php";
  static const String RegistermobileOtpVerify="$baseUrl/verify_mobile_register_otp.php";
  static const String RegisteremailOtpverify="$baseUrl/verify_email_register_otp.php";
  static const String LoginOtpverify="$baseUrl/login_verify.php";
  static const String Aadhar="$baseUrl/kyc_api.php";
}
