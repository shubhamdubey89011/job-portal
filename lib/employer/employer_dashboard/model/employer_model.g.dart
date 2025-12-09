// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EmployerModelImpl _$$EmployerModelImplFromJson(Map<String, dynamic> json) =>
    _$EmployerModelImpl(
      id: json['id'] as String,
      email: json['email'] as String,
      token: json['token'] as String,
      companyName: json['companyName'] as String,
      contactPerson: json['contactPerson'] as String,
      role: json['role'] as String,
      profileCompleted: json['profileCompleted'] as bool,
      phoneNumber: json['phoneNumber'] as String? ?? '',
      companyAddress: json['companyAddress'] as String? ?? '',
      companyWebsite: json['companyWebsite'] as String? ?? '',
      industryType: json['industryType'] as String? ?? '',
      logoUrl: json['logoUrl'] as String? ?? '',
      createdAt: const TimestampConverter().fromJson(json['createdAt']),
      lastLogin: const TimestampConverter().fromJson(json['lastLogin']),
    );

Map<String, dynamic> _$$EmployerModelImplToJson(_$EmployerModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'token': instance.token,
      'companyName': instance.companyName,
      'contactPerson': instance.contactPerson,
      'role': instance.role,
      'profileCompleted': instance.profileCompleted,
      'phoneNumber': instance.phoneNumber,
      'companyAddress': instance.companyAddress,
      'companyWebsite': instance.companyWebsite,
      'industryType': instance.industryType,
      'logoUrl': instance.logoUrl,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'lastLogin': const TimestampConverter().toJson(instance.lastLogin),
    };
