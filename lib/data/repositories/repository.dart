import 'package:myapp/data/api/app_api.dart';
import 'package:myapp/data/models/auth/forgot_password/forgot_password_request.dart';
import 'package:myapp/data/models/auth/forgot_password/forgot_password_response.dart';
import 'package:myapp/data/models/auth/forgot_password/reset_password_request.dart';
import 'package:myapp/data/models/auth/forgot_password/reset_password_response.dart';
import 'package:myapp/data/models/auth/forgot_password/verity_otp_request.dart';
import 'package:myapp/data/models/auth/forgot_password/verity_otp_response.dart';

class ApiRepository {
  final AppApi api;
  ApiRepository(this.api);

  Future<void> login() => api.login();

  Future<ForgotPasswordResponse> forgotPassword(
    ForgotPasswordRequest request,
  ) => api.forgotPassword(request);

  Future<ForgotPasswordResponse> resendOTP(ForgotPasswordRequest request) =>
      api.resendOTP(request);

  Future<VerityOtpResponse> forgotPasswordVerifyOTP(VerityOtpRequest request) =>
      api.forgotPasswordVerifyOTP(request);

  Future<ResetPasswordResponse> forgotPasswordReset(
    ResetPasswordRequest request,
  ) => api.resetPassword(request);
}
