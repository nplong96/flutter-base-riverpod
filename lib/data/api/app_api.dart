import 'package:dio/dio.dart';
import 'package:myapp/data/api/app_endpoints.dart';
import 'package:myapp/data/models/auth/forgot_password/forgot_password_request.dart';
import 'package:myapp/data/models/auth/forgot_password/forgot_password_response.dart';
import 'package:myapp/data/models/auth/forgot_password/reset_password_request.dart';
import 'package:myapp/data/models/auth/forgot_password/reset_password_response.dart';
import 'package:myapp/data/models/auth/forgot_password/verity_otp_request.dart';
import 'package:myapp/data/models/auth/forgot_password/verity_otp_response.dart';
import 'package:retrofit/retrofit.dart';

part 'app_api.g.dart';

@RestApi()
abstract class AppApi {
  factory AppApi(Dio dio, {String? baseUrl}) = _AppApi;

  @POST(AppEndpoints.login)
  Future<void> login();

  @POST(AppEndpoints.forgot_password)
  Future<ForgotPasswordResponse> forgotPassword(
    @Body() ForgotPasswordRequest request,
  );

  @POST(AppEndpoints.resend_otp)
  Future<ForgotPasswordResponse> resendOTP(
    @Body() ForgotPasswordRequest request,
  );

  @POST(AppEndpoints.forgot_password_verify_otp)
  Future<VerityOtpResponse> forgotPasswordVerifyOTP(
    @Body() VerityOtpRequest request,
  );

  @POST(AppEndpoints.reset_password)
  Future<ResetPasswordResponse> resetPassword(
    @Body() ResetPasswordRequest request,
  );
}
