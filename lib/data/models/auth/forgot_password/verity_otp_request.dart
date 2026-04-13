import 'package:freezed_annotation/freezed_annotation.dart';

part 'verity_otp_request.g.dart';

@JsonSerializable()
class VerityOtpRequest {
  const VerityOtpRequest({required this.email, required this.otp});

  factory VerityOtpRequest.fromJson(Map<String, dynamic> json) =>
      _$VerityOtpRequestFromJson(json);

  @JsonKey(name: 'email')
  final String email;

  @JsonKey(name: 'otp')
  final String otp;

  Map<String, dynamic> toJson() => _$VerityOtpRequestToJson(this);
}
