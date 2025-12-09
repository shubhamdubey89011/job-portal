import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile_model.freezed.dart';
part 'user_profile_model.g.dart';

@freezed
class UserProfileModel with _$UserProfileModel {
  const factory UserProfileModel({
    required String userId,
    @Default('') String fullName,
    @Default('') String email,
    @Default('') String mobileNumber,
    @Default('') String gender,
    @Default('') String dob,
    @Default('') String city,
    @Default('') String state,
    @Default('') String country,
    @Default(Education()) Education education,
    @Default(Experience()) Experience experience,
    @Default('') String resumeUrl,
    @Default('') String profileImageUrl,
    @Default([]) List<AppliedJob> appliedJobs,
    @Default('') String jobRole,
  }) = _UserProfileModel;

  factory UserProfileModel.fromJson(Map<String, dynamic> json) =>
      _$UserProfileModelFromJson(json);
}

@freezed
class AppliedJob with _$AppliedJob {
  const factory AppliedJob({
    required String jobId,
    @Default(true) bool isApplied,
    @Default('') String appliedAt,
  }) = _AppliedJob;

  factory AppliedJob.fromJson(Map<String, dynamic> json) =>
      _$AppliedJobFromJson(json);
}


@freezed
class Education with _$Education {
  const factory Education({
    @Default('') String qualification,
    @Default('') String specialization,
    @Default('') String university,
    @Default(0) int passingYear,
    @Default(0.0) double percentage,
  }) = _Education;

  factory Education.fromJson(Map<String, dynamic> json) =>
      _$EducationFromJson(json);
}

@freezed
class Experience with _$Experience {
  const factory Experience({
    @Default(0) int totalExperienceYears,
    @Default('') String lastCompany,
    @Default('') String designation,
    @Default([]) List<String> skills,
  }) = _Experience;

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);
}

