// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_posted_jobs_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MyPostedJobsModel _$MyPostedJobsModelFromJson(Map<String, dynamic> json) {
  return _MyPostedJobsModel.fromJson(json);
}

/// @nodoc
mixin _$MyPostedJobsModel {
  String get jobId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get experience => throw _privateConstructorUsedError;
  List<String> get skills => throw _privateConstructorUsedError;
  String get createdBy => throw _privateConstructorUsedError;
  List<AppliedUserModel> get appliedUsers => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this MyPostedJobsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MyPostedJobsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MyPostedJobsModelCopyWith<MyPostedJobsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MyPostedJobsModelCopyWith<$Res> {
  factory $MyPostedJobsModelCopyWith(
    MyPostedJobsModel value,
    $Res Function(MyPostedJobsModel) then,
  ) = _$MyPostedJobsModelCopyWithImpl<$Res, MyPostedJobsModel>;
  @useResult
  $Res call({
    String jobId,
    String title,
    String description,
    String experience,
    List<String> skills,
    String createdBy,
    List<AppliedUserModel> appliedUsers,
    @TimestampConverter() DateTime? createdAt,
  });
}

/// @nodoc
class _$MyPostedJobsModelCopyWithImpl<$Res, $Val extends MyPostedJobsModel>
    implements $MyPostedJobsModelCopyWith<$Res> {
  _$MyPostedJobsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MyPostedJobsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? title = null,
    Object? description = null,
    Object? experience = null,
    Object? skills = null,
    Object? createdBy = null,
    Object? appliedUsers = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            jobId: null == jobId
                ? _value.jobId
                : jobId // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            experience: null == experience
                ? _value.experience
                : experience // ignore: cast_nullable_to_non_nullable
                      as String,
            skills: null == skills
                ? _value.skills
                : skills // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            createdBy: null == createdBy
                ? _value.createdBy
                : createdBy // ignore: cast_nullable_to_non_nullable
                      as String,
            appliedUsers: null == appliedUsers
                ? _value.appliedUsers
                : appliedUsers // ignore: cast_nullable_to_non_nullable
                      as List<AppliedUserModel>,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MyPostedJobsModelImplCopyWith<$Res>
    implements $MyPostedJobsModelCopyWith<$Res> {
  factory _$$MyPostedJobsModelImplCopyWith(
    _$MyPostedJobsModelImpl value,
    $Res Function(_$MyPostedJobsModelImpl) then,
  ) = __$$MyPostedJobsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String jobId,
    String title,
    String description,
    String experience,
    List<String> skills,
    String createdBy,
    List<AppliedUserModel> appliedUsers,
    @TimestampConverter() DateTime? createdAt,
  });
}

/// @nodoc
class __$$MyPostedJobsModelImplCopyWithImpl<$Res>
    extends _$MyPostedJobsModelCopyWithImpl<$Res, _$MyPostedJobsModelImpl>
    implements _$$MyPostedJobsModelImplCopyWith<$Res> {
  __$$MyPostedJobsModelImplCopyWithImpl(
    _$MyPostedJobsModelImpl _value,
    $Res Function(_$MyPostedJobsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MyPostedJobsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? title = null,
    Object? description = null,
    Object? experience = null,
    Object? skills = null,
    Object? createdBy = null,
    Object? appliedUsers = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$MyPostedJobsModelImpl(
        jobId: null == jobId
            ? _value.jobId
            : jobId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        experience: null == experience
            ? _value.experience
            : experience // ignore: cast_nullable_to_non_nullable
                  as String,
        skills: null == skills
            ? _value._skills
            : skills // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        createdBy: null == createdBy
            ? _value.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as String,
        appliedUsers: null == appliedUsers
            ? _value._appliedUsers
            : appliedUsers // ignore: cast_nullable_to_non_nullable
                  as List<AppliedUserModel>,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MyPostedJobsModelImpl implements _MyPostedJobsModel {
  const _$MyPostedJobsModelImpl({
    required this.jobId,
    required this.title,
    required this.description,
    required this.experience,
    required final List<String> skills,
    required this.createdBy,
    required final List<AppliedUserModel> appliedUsers,
    @TimestampConverter() this.createdAt,
  }) : _skills = skills,
       _appliedUsers = appliedUsers;

  factory _$MyPostedJobsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MyPostedJobsModelImplFromJson(json);

  @override
  final String jobId;
  @override
  final String title;
  @override
  final String description;
  @override
  final String experience;
  final List<String> _skills;
  @override
  List<String> get skills {
    if (_skills is EqualUnmodifiableListView) return _skills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_skills);
  }

  @override
  final String createdBy;
  final List<AppliedUserModel> _appliedUsers;
  @override
  List<AppliedUserModel> get appliedUsers {
    if (_appliedUsers is EqualUnmodifiableListView) return _appliedUsers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_appliedUsers);
  }

  @override
  @TimestampConverter()
  final DateTime? createdAt;

  @override
  String toString() {
    return 'MyPostedJobsModel(jobId: $jobId, title: $title, description: $description, experience: $experience, skills: $skills, createdBy: $createdBy, appliedUsers: $appliedUsers, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MyPostedJobsModelImpl &&
            (identical(other.jobId, jobId) || other.jobId == jobId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.experience, experience) ||
                other.experience == experience) &&
            const DeepCollectionEquality().equals(other._skills, _skills) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            const DeepCollectionEquality().equals(
              other._appliedUsers,
              _appliedUsers,
            ) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    jobId,
    title,
    description,
    experience,
    const DeepCollectionEquality().hash(_skills),
    createdBy,
    const DeepCollectionEquality().hash(_appliedUsers),
    createdAt,
  );

  /// Create a copy of MyPostedJobsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MyPostedJobsModelImplCopyWith<_$MyPostedJobsModelImpl> get copyWith =>
      __$$MyPostedJobsModelImplCopyWithImpl<_$MyPostedJobsModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MyPostedJobsModelImplToJson(this);
  }
}

abstract class _MyPostedJobsModel implements MyPostedJobsModel {
  const factory _MyPostedJobsModel({
    required final String jobId,
    required final String title,
    required final String description,
    required final String experience,
    required final List<String> skills,
    required final String createdBy,
    required final List<AppliedUserModel> appliedUsers,
    @TimestampConverter() final DateTime? createdAt,
  }) = _$MyPostedJobsModelImpl;

  factory _MyPostedJobsModel.fromJson(Map<String, dynamic> json) =
      _$MyPostedJobsModelImpl.fromJson;

  @override
  String get jobId;
  @override
  String get title;
  @override
  String get description;
  @override
  String get experience;
  @override
  List<String> get skills;
  @override
  String get createdBy;
  @override
  List<AppliedUserModel> get appliedUsers;
  @override
  @TimestampConverter()
  DateTime? get createdAt;

  /// Create a copy of MyPostedJobsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MyPostedJobsModelImplCopyWith<_$MyPostedJobsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
