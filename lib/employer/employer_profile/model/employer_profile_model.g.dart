// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employer_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EmployerProfileModelImpl _$$EmployerProfileModelImplFromJson(
  Map<String, dynamic> json,
) => _$EmployerProfileModelImpl(
  fullName: json['fullName'] as String,
  email: json['email'] as String,
  companyName: json['companyName'] as String,
  designation: json['designation'] as String,
  mobileNumber: json['mobileNumber'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$$EmployerProfileModelImplToJson(
  _$EmployerProfileModelImpl instance,
) => <String, dynamic>{
  'fullName': instance.fullName,
  'email': instance.email,
  'companyName': instance.companyName,
  'designation': instance.designation,
  'mobileNumber': instance.mobileNumber,
  'status': instance.status,
};
