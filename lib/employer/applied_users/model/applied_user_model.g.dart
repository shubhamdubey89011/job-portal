// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'applied_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppliedUserModelImpl _$$AppliedUserModelImplFromJson(
  Map<String, dynamic> json,
) => _$AppliedUserModelImpl(
  userId: json['userId'] as String?,
  userName: json['name'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  resumeUrl: json['resumeUrl'] as String?,
  company: json['company'] as String?,
  skills: (json['skills'] as List<dynamic>?)?.map((e) => e as String).toList(),
  experience: (json['experience'] as num?)?.toInt(),
  isShortlisted: json['isShortlisted'] as bool?,
  isRejected: json['isRejected'] as bool?,
  appliedAt: _fromJson(json['appliedAt']),
  shortlistedAt: _fromJson(json['shortlistedAt']),
  jobId: json['jobId'] as String?,
  createdBy: json['createdBy'] as String?,
  chatId: json['chatId'] as String?,
);

Map<String, dynamic> _$$AppliedUserModelImplToJson(
  _$AppliedUserModelImpl instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'name': instance.userName,
  'email': instance.email,
  'phone': instance.phone,
  'resumeUrl': instance.resumeUrl,
  'company': instance.company,
  'skills': instance.skills,
  'experience': instance.experience,
  'isShortlisted': instance.isShortlisted,
  'isRejected': instance.isRejected,
  'appliedAt': _toJson(instance.appliedAt),
  'shortlistedAt': _toJson(instance.shortlistedAt),
  'jobId': instance.jobId,
  'createdBy': instance.createdBy,
  'chatId': instance.chatId,
};
