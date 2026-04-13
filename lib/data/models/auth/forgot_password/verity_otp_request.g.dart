// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verity_otp_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerityOtpRequest _$VerityOtpRequestFromJson(Map<String, dynamic> json) =>
    VerityOtpRequest(
      email: json['email'] as String,
      otp: json['otp'] as String,
    );

Map<String, dynamic> _$VerityOtpRequestToJson(VerityOtpRequest instance) =>
    <String, dynamic>{'email': instance.email, 'otp': instance.otp};
