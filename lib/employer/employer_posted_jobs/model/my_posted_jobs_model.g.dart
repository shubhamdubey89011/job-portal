// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_posted_jobs_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MyPostedJobsModelImpl _$$MyPostedJobsModelImplFromJson(
  Map<String, dynamic> json,
) => _$MyPostedJobsModelImpl(
  jobId: json['jobId'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  experience: json['experience'] as String,
  skills: (json['skills'] as List<dynamic>).map((e) => e as String).toList(),
  createdBy: json['createdBy'] as String,
  appliedUsers: (json['appliedUsers'] as List<dynamic>)
      .map((e) => AppliedUserModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdAt: const TimestampConverter().fromJson(json['createdAt']),
);

Map<String, dynamic> _$$MyPostedJobsModelImplToJson(
  _$MyPostedJobsModelImpl instance,
) => <String, dynamic>{
  'jobId': instance.jobId,
  'title': instance.title,
  'description': instance.description,
  'experience': instance.experience,
  'skills': instance.skills,
  'createdBy': instance.createdBy,
  'appliedUsers': instance.appliedUsers,
  'createdAt': const TimestampConverter().toJson(instance.createdAt),
};
