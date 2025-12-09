// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserProfileModelImpl _$$UserProfileModelImplFromJson(
  Map<String, dynamic> json,
) => _$UserProfileModelImpl(
  userId: json['userId'] as String,
  fullName: json['fullName'] as String? ?? '',
  email: json['email'] as String? ?? '',
  mobileNumber: json['mobileNumber'] as String? ?? '',
  gender: json['gender'] as String? ?? '',
  dob: json['dob'] as String? ?? '',
  city: json['city'] as String? ?? '',
  state: json['state'] as String? ?? '',
  country: json['country'] as String? ?? '',
  education: json['education'] == null
      ? const Education()
      : Education.fromJson(json['education'] as Map<String, dynamic>),
  experience: json['experience'] == null
      ? const Experience()
      : Experience.fromJson(json['experience'] as Map<String, dynamic>),
  resumeUrl: json['resumeUrl'] as String? ?? '',
  profileImageUrl: json['profileImageUrl'] as String? ?? '',
  appliedJobs:
      (json['appliedJobs'] as List<dynamic>?)
          ?.map((e) => AppliedJob.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  jobRole: json['jobRole'] as String? ?? '',
);

Map<String, dynamic> _$$UserProfileModelImplToJson(
  _$UserProfileModelImpl instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'fullName': instance.fullName,
  'email': instance.email,
  'mobileNumber': instance.mobileNumber,
  'gender': instance.gender,
  'dob': instance.dob,
  'city': instance.city,
  'state': instance.state,
  'country': instance.country,
  'education': instance.education,
  'experience': instance.experience,
  'resumeUrl': instance.resumeUrl,
  'profileImageUrl': instance.profileImageUrl,
  'appliedJobs': instance.appliedJobs,
  'jobRole': instance.jobRole,
};

_$AppliedJobImpl _$$AppliedJobImplFromJson(Map<String, dynamic> json) =>
    _$AppliedJobImpl(
      jobId: json['jobId'] as String,
      isApplied: json['isApplied'] as bool? ?? true,
      appliedAt: json['appliedAt'] as String? ?? '',
    );

Map<String, dynamic> _$$AppliedJobImplToJson(_$AppliedJobImpl instance) =>
    <String, dynamic>{
      'jobId': instance.jobId,
      'isApplied': instance.isApplied,
      'appliedAt': instance.appliedAt,
    };

_$EducationImpl _$$EducationImplFromJson(Map<String, dynamic> json) =>
    _$EducationImpl(
      qualification: json['qualification'] as String? ?? '',
      specialization: json['specialization'] as String? ?? '',
      university: json['university'] as String? ?? '',
      passingYear: (json['passingYear'] as num?)?.toInt() ?? 0,
      percentage: (json['percentage'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$EducationImplToJson(_$EducationImpl instance) =>
    <String, dynamic>{
      'qualification': instance.qualification,
      'specialization': instance.specialization,
      'university': instance.university,
      'passingYear': instance.passingYear,
      'percentage': instance.percentage,
    };

_$ExperienceImpl _$$ExperienceImplFromJson(
  Map<String, dynamic> json,
) => _$ExperienceImpl(
  totalExperienceYears: (json['totalExperienceYears'] as num?)?.toInt() ?? 0,
  lastCompany: json['lastCompany'] as String? ?? '',
  designation: json['designation'] as String? ?? '',
  skills:
      (json['skills'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$$ExperienceImplToJson(_$ExperienceImpl instance) =>
    <String, dynamic>{
      'totalExperienceYears': instance.totalExperienceYears,
      'lastCompany': instance.lastCompany,
      'designation': instance.designation,
      'skills': instance.skills,
    };
