// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'applied_user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AppliedUserModel _$AppliedUserModelFromJson(Map<String, dynamic> json) {
  return _AppliedUserModel.fromJson(json);
}

/// @nodoc
mixin _$AppliedUserModel {
  String? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  String? get userName => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get resumeUrl => throw _privateConstructorUsedError;
  String? get company => throw _privateConstructorUsedError;
  List<String>? get skills => throw _privateConstructorUsedError;
  int? get experience => throw _privateConstructorUsedError;
  bool? get isShortlisted => throw _privateConstructorUsedError;
  bool? get isRejected => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _fromJson, toJson: _toJson)
  DateTime? get appliedAt => throw _privateConstructorUsedError; // NEW OPTIONAL FIELDS
  @JsonKey(fromJson: _fromJson, toJson: _toJson)
  DateTime? get shortlistedAt => throw _privateConstructorUsedError;
  String? get jobId => throw _privateConstructorUsedError;
  String? get createdBy => throw _privateConstructorUsedError;
  String? get chatId => throw _privateConstructorUsedError;

  /// Serializes this AppliedUserModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppliedUserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppliedUserModelCopyWith<AppliedUserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppliedUserModelCopyWith<$Res> {
  factory $AppliedUserModelCopyWith(
    AppliedUserModel value,
    $Res Function(AppliedUserModel) then,
  ) = _$AppliedUserModelCopyWithImpl<$Res, AppliedUserModel>;
  @useResult
  $Res call({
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
    @JsonKey(fromJson: _fromJson, toJson: _toJson) DateTime? shortlistedAt,
    String? jobId,
    String? createdBy,
    String? chatId,
  });
}

/// @nodoc
class _$AppliedUserModelCopyWithImpl<$Res, $Val extends AppliedUserModel>
    implements $AppliedUserModelCopyWith<$Res> {
  _$AppliedUserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppliedUserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? userName = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? resumeUrl = freezed,
    Object? company = freezed,
    Object? skills = freezed,
    Object? experience = freezed,
    Object? isShortlisted = freezed,
    Object? isRejected = freezed,
    Object? appliedAt = freezed,
    Object? shortlistedAt = freezed,
    Object? jobId = freezed,
    Object? createdBy = freezed,
    Object? chatId = freezed,
  }) {
    return _then(
      _value.copyWith(
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String?,
            userName: freezed == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            phone: freezed == phone
                ? _value.phone
                : phone // ignore: cast_nullable_to_non_nullable
                      as String?,
            resumeUrl: freezed == resumeUrl
                ? _value.resumeUrl
                : resumeUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            company: freezed == company
                ? _value.company
                : company // ignore: cast_nullable_to_non_nullable
                      as String?,
            skills: freezed == skills
                ? _value.skills
                : skills // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            experience: freezed == experience
                ? _value.experience
                : experience // ignore: cast_nullable_to_non_nullable
                      as int?,
            isShortlisted: freezed == isShortlisted
                ? _value.isShortlisted
                : isShortlisted // ignore: cast_nullable_to_non_nullable
                      as bool?,
            isRejected: freezed == isRejected
                ? _value.isRejected
                : isRejected // ignore: cast_nullable_to_non_nullable
                      as bool?,
            appliedAt: freezed == appliedAt
                ? _value.appliedAt
                : appliedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            shortlistedAt: freezed == shortlistedAt
                ? _value.shortlistedAt
                : shortlistedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            jobId: freezed == jobId
                ? _value.jobId
                : jobId // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdBy: freezed == createdBy
                ? _value.createdBy
                : createdBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            chatId: freezed == chatId
                ? _value.chatId
                : chatId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AppliedUserModelImplCopyWith<$Res>
    implements $AppliedUserModelCopyWith<$Res> {
  factory _$$AppliedUserModelImplCopyWith(
    _$AppliedUserModelImpl value,
    $Res Function(_$AppliedUserModelImpl) then,
  ) = __$$AppliedUserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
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
    @JsonKey(fromJson: _fromJson, toJson: _toJson) DateTime? shortlistedAt,
    String? jobId,
    String? createdBy,
    String? chatId,
  });
}

/// @nodoc
class __$$AppliedUserModelImplCopyWithImpl<$Res>
    extends _$AppliedUserModelCopyWithImpl<$Res, _$AppliedUserModelImpl>
    implements _$$AppliedUserModelImplCopyWith<$Res> {
  __$$AppliedUserModelImplCopyWithImpl(
    _$AppliedUserModelImpl _value,
    $Res Function(_$AppliedUserModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppliedUserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? userName = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? resumeUrl = freezed,
    Object? company = freezed,
    Object? skills = freezed,
    Object? experience = freezed,
    Object? isShortlisted = freezed,
    Object? isRejected = freezed,
    Object? appliedAt = freezed,
    Object? shortlistedAt = freezed,
    Object? jobId = freezed,
    Object? createdBy = freezed,
    Object? chatId = freezed,
  }) {
    return _then(
      _$AppliedUserModelImpl(
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        userName: freezed == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _value.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        resumeUrl: freezed == resumeUrl
            ? _value.resumeUrl
            : resumeUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        company: freezed == company
            ? _value.company
            : company // ignore: cast_nullable_to_non_nullable
                  as String?,
        skills: freezed == skills
            ? _value._skills
            : skills // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        experience: freezed == experience
            ? _value.experience
            : experience // ignore: cast_nullable_to_non_nullable
                  as int?,
        isShortlisted: freezed == isShortlisted
            ? _value.isShortlisted
            : isShortlisted // ignore: cast_nullable_to_non_nullable
                  as bool?,
        isRejected: freezed == isRejected
            ? _value.isRejected
            : isRejected // ignore: cast_nullable_to_non_nullable
                  as bool?,
        appliedAt: freezed == appliedAt
            ? _value.appliedAt
            : appliedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        shortlistedAt: freezed == shortlistedAt
            ? _value.shortlistedAt
            : shortlistedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        jobId: freezed == jobId
            ? _value.jobId
            : jobId // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdBy: freezed == createdBy
            ? _value.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        chatId: freezed == chatId
            ? _value.chatId
            : chatId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AppliedUserModelImpl implements _AppliedUserModel {
  const _$AppliedUserModelImpl({
    this.userId,
    @JsonKey(name: 'name') this.userName,
    this.email,
    this.phone,
    this.resumeUrl,
    this.company,
    final List<String>? skills,
    this.experience,
    this.isShortlisted,
    this.isRejected,
    @JsonKey(fromJson: _fromJson, toJson: _toJson) this.appliedAt,
    @JsonKey(fromJson: _fromJson, toJson: _toJson) this.shortlistedAt,
    this.jobId,
    this.createdBy,
    this.chatId,
  }) : _skills = skills;

  factory _$AppliedUserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppliedUserModelImplFromJson(json);

  @override
  final String? userId;
  @override
  @JsonKey(name: 'name')
  final String? userName;
  @override
  final String? email;
  @override
  final String? phone;
  @override
  final String? resumeUrl;
  @override
  final String? company;
  final List<String>? _skills;
  @override
  List<String>? get skills {
    final value = _skills;
    if (value == null) return null;
    if (_skills is EqualUnmodifiableListView) return _skills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final int? experience;
  @override
  final bool? isShortlisted;
  @override
  final bool? isRejected;
  @override
  @JsonKey(fromJson: _fromJson, toJson: _toJson)
  final DateTime? appliedAt;
  // NEW OPTIONAL FIELDS
  @override
  @JsonKey(fromJson: _fromJson, toJson: _toJson)
  final DateTime? shortlistedAt;
  @override
  final String? jobId;
  @override
  final String? createdBy;
  @override
  final String? chatId;

  @override
  String toString() {
    return 'AppliedUserModel(userId: $userId, userName: $userName, email: $email, phone: $phone, resumeUrl: $resumeUrl, company: $company, skills: $skills, experience: $experience, isShortlisted: $isShortlisted, isRejected: $isRejected, appliedAt: $appliedAt, shortlistedAt: $shortlistedAt, jobId: $jobId, createdBy: $createdBy, chatId: $chatId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppliedUserModelImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.resumeUrl, resumeUrl) ||
                other.resumeUrl == resumeUrl) &&
            (identical(other.company, company) || other.company == company) &&
            const DeepCollectionEquality().equals(other._skills, _skills) &&
            (identical(other.experience, experience) ||
                other.experience == experience) &&
            (identical(other.isShortlisted, isShortlisted) ||
                other.isShortlisted == isShortlisted) &&
            (identical(other.isRejected, isRejected) ||
                other.isRejected == isRejected) &&
            (identical(other.appliedAt, appliedAt) ||
                other.appliedAt == appliedAt) &&
            (identical(other.shortlistedAt, shortlistedAt) ||
                other.shortlistedAt == shortlistedAt) &&
            (identical(other.jobId, jobId) || other.jobId == jobId) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.chatId, chatId) || other.chatId == chatId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    userName,
    email,
    phone,
    resumeUrl,
    company,
    const DeepCollectionEquality().hash(_skills),
    experience,
    isShortlisted,
    isRejected,
    appliedAt,
    shortlistedAt,
    jobId,
    createdBy,
    chatId,
  );

  /// Create a copy of AppliedUserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppliedUserModelImplCopyWith<_$AppliedUserModelImpl> get copyWith =>
      __$$AppliedUserModelImplCopyWithImpl<_$AppliedUserModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AppliedUserModelImplToJson(this);
  }
}

abstract class _AppliedUserModel implements AppliedUserModel {
  const factory _AppliedUserModel({
    final String? userId,
    @JsonKey(name: 'name') final String? userName,
    final String? email,
    final String? phone,
    final String? resumeUrl,
    final String? company,
    final List<String>? skills,
    final int? experience,
    final bool? isShortlisted,
    final bool? isRejected,
    @JsonKey(fromJson: _fromJson, toJson: _toJson) final DateTime? appliedAt,
    @JsonKey(fromJson: _fromJson, toJson: _toJson)
    final DateTime? shortlistedAt,
    final String? jobId,
    final String? createdBy,
    final String? chatId,
  }) = _$AppliedUserModelImpl;

  factory _AppliedUserModel.fromJson(Map<String, dynamic> json) =
      _$AppliedUserModelImpl.fromJson;

  @override
  String? get userId;
  @override
  @JsonKey(name: 'name')
  String? get userName;
  @override
  String? get email;
  @override
  String? get phone;
  @override
  String? get resumeUrl;
  @override
  String? get company;
  @override
  List<String>? get skills;
  @override
  int? get experience;
  @override
  bool? get isShortlisted;
  @override
  bool? get isRejected;
  @override
  @JsonKey(fromJson: _fromJson, toJson: _toJson)
  DateTime? get appliedAt; // NEW OPTIONAL FIELDS
  @override
  @JsonKey(fromJson: _fromJson, toJson: _toJson)
  DateTime? get shortlistedAt;
  @override
  String? get jobId;
  @override
  String? get createdBy;
  @override
  String? get chatId;

  /// Create a copy of AppliedUserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppliedUserModelImplCopyWith<_$AppliedUserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
