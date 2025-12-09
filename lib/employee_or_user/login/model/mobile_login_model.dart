import 'package:freezed_annotation/freezed_annotation.dart';

part 'mobile_login_model.g.dart';
part 'mobile_login_model.freezed.dart';

@freezed
class MobileLoginModel with _$MobileLoginModel {
  const factory MobileLoginModel({
    required String mobileNumber,
    required String otp,
  }) = _MobileLoginModel;

  factory MobileLoginModel.fromJson(Map<String, dynamic> json) =>
      _$MobileLoginModelFromJson(json);
}
