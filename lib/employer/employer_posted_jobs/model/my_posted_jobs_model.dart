import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../applied_users/model/applied_user_model.dart';

part 'my_posted_jobs_model.freezed.dart';
part 'my_posted_jobs_model.g.dart';

@freezed
class MyPostedJobsModel with _$MyPostedJobsModel {
  const factory MyPostedJobsModel({
    required String jobId,
    required String title,
    required String description,
    required String experience,
    required List<String> skills,
    required String createdBy,
    required List<AppliedUserModel> appliedUsers,
    @TimestampConverter() DateTime? createdAt,
  }) = _MyPostedJobsModel;

  factory MyPostedJobsModel.fromJson(Map<String, dynamic> json) =>
      _$MyPostedJobsModelFromJson(json);

  /// -------- FIXED FIRESTORE MAPPING --------
  factory MyPostedJobsModel.fromFirestore(Map<String, dynamic> data) {
    final rawApplied = data["appliedUsers"];

    final jobId = data["jobId"]?.toString() ?? "";

    List<AppliedUserModel> applied = [];

    if (rawApplied is List) {
      applied = rawApplied.map((item) {
        if (item is Map<String, dynamic>) {
          final map = Map<String, dynamic>.from(item);

          return AppliedUserModel(
            userId: map["userId"]?.toString(),
            userName: map["name"]?.toString(),
            email: map["email"]?.toString(),
            phone: map["phone"]?.toString(),
            resumeUrl: map["resumeUrl"]?.toString(),
            company: map["company"]?.toString(),
            skills: map["skills"] != null
                ? List<String>.from(map["skills"])
                : <String>[],
            experience: map["experience"] is int
                ? map["experience"]
                : int.tryParse(map["experience"]?.toString() ?? ""),
            isShortlisted: map["isShortlisted"] ?? false,
            isRejected: map["isRejected"] ?? false,
            appliedAt: _safeDate(map["appliedAt"]),

            /// ✔️ FIX: Inject jobId from parent Job document
            jobId: jobId,

            createdBy: map["createdBy"]?.toString(),
            chatId: map["chatId"]?.toString(),
          );
        }

        return const AppliedUserModel();
      }).toList();
    }

    return MyPostedJobsModel(
      jobId: jobId,
      title: data["title"]?.toString() ?? "",
      description: data["description"]?.toString() ?? "",
      experience: data["experience"]?.toString() ?? "",
      skills: List<String>.from(data["skills"] ?? []),
      createdBy: data["createdBy"]?.toString() ?? "",
      createdAt: _safeDate(data["createdAt"]),
      appliedUsers: applied,
    );
  }

}

/// -------- DATE HELPER --------
DateTime? _safeDate(dynamic value) {
  if (value == null) return null;
  if (value is Timestamp) return value.toDate();
  if (value is String) return DateTime.tryParse(value);
  return null;
}

class TimestampConverter implements JsonConverter<DateTime?, Object?> {
  const TimestampConverter();

  @override
  DateTime? fromJson(Object? json) {
    if (json == null) return null;
    if (json is Timestamp) return json.toDate();
    if (json is String) return DateTime.tryParse(json);
    return null;
  }

  @override
  Object? toJson(DateTime? date) => date?.toIso8601String();
}
