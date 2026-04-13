import 'package:freezed_annotation/freezed_annotation.dart';

part 'verity_otp_response.g.dart';

@JsonSerializable()
class VerityOtpResponse {
  const VerityOtpResponse({required this.token});

  factory VerityOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$VerityOtpResponseFromJson(json);

  @JsonKey(name: 'token')
  final String token;

  Map<String, dynamic> toJson() => _$VerityOtpResponseToJson(this);
}
