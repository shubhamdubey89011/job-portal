import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'applied_user_model.freezed.dart';
part 'applied_user_model.g.dart';

@freezed
class AppliedUserModel with _$AppliedUserModel {
  const factory AppliedUserModel({
    String? userId,
    @JsonKey(name: 'name') String? userName,
    String? email,
    String? phone,
    String? resumeUrl,
    String? company,
    List<String>? skills,
    int? experience,
    bool? isShortlisted,
    bool? isRejected,
    @JsonKey(fromJson: _fromJson, toJson: _toJson) DateTime? appliedAt,

    String? jobId,
    String? createdBy,
    String? chatId,
  }) = _AppliedUserModel;

  factory AppliedUserModel.fromJson(Map<String, dynamic> json) =>
      _$AppliedUserModelFromJson(json);

  /// When data comes from employer.appliedUsers ARRAY
  factory AppliedUserModel.fromArray(Map<String, dynamic> json) {
    return AppliedUserModel(
      userId: json['userId'],
      userName: json['name'],
      email: json['email'],
      phone: json['phone'],
      resumeUrl: json['resumeUrl'],
      company: json['company'],
      skills: List<String>.from(json['skills'] ?? []),
      experience: json['experience'] is int
          ? json['experience']
          : int.tryParse(json['experience']?.toString() ?? '0'),
      isShortlisted: json['isShortlisted'] ?? false,
      isRejected: json['isRejected'] ?? false,
      appliedAt: _fromJson(json['appliedAt']),
      jobId: json['jobId'],
      createdBy: json['createdBy'],
      chatId: json['chatId'],
    );
  }
}

DateTime? _fromJson(dynamic value) {
  if (value == null) return null;
  if (value is Timestamp) return value.toDate();
  if (value is DateTime) return value;
  if (value is String) return DateTime.tryParse(value);
  return null;
}

dynamic _toJson(DateTime? date) => date?.toIso8601String();
