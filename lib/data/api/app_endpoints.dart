abstract class AppEndpoints {
  //auth
  static const login = '/api/v1/auth/login';
  static const forgot_password = 'auth/user/forgot-password';
  static const resend_otp = 'auth/user/resend-otp';
  static const forgot_password_verify_otp =
      'auth/user/forgot-password/verify-otp';
  static const reset_password = 'auth/user/reset-password';
}
