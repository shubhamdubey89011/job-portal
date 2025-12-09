import 'package:freezed_annotation/freezed_annotation.dart';

part 'employer_profile_model.freezed.dart';
part 'employer_profile_model.g.dart';

@freezed
class EmployerProfileModel with _$EmployerProfileModel {
  const factory EmployerProfileModel({
    required String fullName,
    required String email,
    required String companyName,
    required String designation,
    required String mobileNumber,
    required String status,
  }) = _EmployerProfileModel;

  factory EmployerProfileModel.fromJson(Map<String, dynamic> json) =>
      _$EmployerProfileModelFromJson(json);
}
