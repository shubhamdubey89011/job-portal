import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'employer_model.freezed.dart';
part 'employer_model.g.dart';

@freezed
class EmployerModel with _$EmployerModel {
  const factory EmployerModel({
    required String id,
    required String email,
    required String token,
    required String companyName,
    required String contactPerson,
    required String role,
    required bool profileCompleted,
    @Default('') String phoneNumber,
    @Default('') String companyAddress,
    @Default('') String companyWebsite,
    @Default('') String industryType,
    @Default('') String logoUrl,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? lastLogin,
  }) = _EmployerModel;

  factory EmployerModel.fromJson(Map<String, dynamic> json) => _$EmployerModelFromJson(json);
}

/// Custom converter to handle Firestore Timestamps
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
