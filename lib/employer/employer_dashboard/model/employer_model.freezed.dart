// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

EmployerModel _$EmployerModelFromJson(Map<String, dynamic> json) {
  return _EmployerModel.fromJson(json);
}

/// @nodoc
mixin _$EmployerModel {
  String get id => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get token => throw _privateConstructorUsedError;
  String get companyName => throw _privateConstructorUsedError;
  String get contactPerson => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  bool get profileCompleted => throw _privateConstructorUsedError;
  String get phoneNumber => throw _privateConstructorUsedError;
  String get companyAddress => throw _privateConstructorUsedError;
  String get companyWebsite => throw _privateConstructorUsedError;
  String get industryType => throw _privateConstructorUsedError;
  String get logoUrl => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get lastLogin => throw _privateConstructorUsedError;

  /// Serializes this EmployerModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EmployerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmployerModelCopyWith<EmployerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployerModelCopyWith<$Res> {
  factory $EmployerModelCopyWith(
    EmployerModel value,
    $Res Function(EmployerModel) then,
  ) = _$EmployerModelCopyWithImpl<$Res, EmployerModel>;
  @useResult
  $Res call({
    String id,
    String email,
    String token,
    String companyName,
    String contactPerson,
    String role,
    bool profileCompleted,
    String phoneNumber,
    String companyAddress,
    String companyWebsite,
    String industryType,
    String logoUrl,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? lastLogin,
  });
}

/// @nodoc
class _$EmployerModelCopyWithImpl<$Res, $Val extends EmployerModel>
    implements $EmployerModelCopyWith<$Res> {
  _$EmployerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployerModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? token = null,
    Object? companyName = null,
    Object? contactPerson = null,
    Object? role = null,
    Object? profileCompleted = null,
    Object? phoneNumber = null,
    Object? companyAddress = null,
    Object? companyWebsite = null,
    Object? industryType = null,
    Object? logoUrl = null,
    Object? createdAt = freezed,
    Object? lastLogin = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            token: null == token
                ? _value.token
                : token // ignore: cast_nullable_to_non_nullable
                      as String,
            companyName: null == companyName
                ? _value.companyName
                : companyName // ignore: cast_nullable_to_non_nullable
                      as String,
            contactPerson: null == contactPerson
                ? _value.contactPerson
                : contactPerson // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            profileCompleted: null == profileCompleted
                ? _value.profileCompleted
                : profileCompleted // ignore: cast_nullable_to_non_nullable
                      as bool,
            phoneNumber: null == phoneNumber
                ? _value.phoneNumber
                : phoneNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            companyAddress: null == companyAddress
                ? _value.companyAddress
                : companyAddress // ignore: cast_nullable_to_non_nullable
                      as String,
            companyWebsite: null == companyWebsite
                ? _value.companyWebsite
                : companyWebsite // ignore: cast_nullable_to_non_nullable
                      as String,
            industryType: null == industryType
                ? _value.industryType
                : industryType // ignore: cast_nullable_to_non_nullable
                      as String,
            logoUrl: null == logoUrl
                ? _value.logoUrl
                : logoUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            lastLogin: freezed == lastLogin
                ? _value.lastLogin
                : lastLogin // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EmployerModelImplCopyWith<$Res>
    implements $EmployerModelCopyWith<$Res> {
  factory _$$EmployerModelImplCopyWith(
    _$EmployerModelImpl value,
    $Res Function(_$EmployerModelImpl) then,
  ) = __$$EmployerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String email,
    String token,
    String companyName,
    String contactPerson,
    String role,
    bool profileCompleted,
    String phoneNumber,
    String companyAddress,
    String companyWebsite,
    String industryType,
    String logoUrl,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? lastLogin,
  });
}

/// @nodoc
class __$$EmployerModelImplCopyWithImpl<$Res>
    extends _$EmployerModelCopyWithImpl<$Res, _$EmployerModelImpl>
    implements _$$EmployerModelImplCopyWith<$Res> {
  __$$EmployerModelImplCopyWithImpl(
    _$EmployerModelImpl _value,
    $Res Function(_$EmployerModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmployerModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? token = null,
    Object? companyName = null,
    Object? contactPerson = null,
    Object? role = null,
    Object? profileCompleted = null,
    Object? phoneNumber = null,
    Object? companyAddress = null,
    Object? companyWebsite = null,
    Object? industryType = null,
    Object? logoUrl = null,
    Object? createdAt = freezed,
    Object? lastLogin = freezed,
  }) {
    return _then(
      _$EmployerModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
        companyName: null == companyName
            ? _value.companyName
            : companyName // ignore: cast_nullable_to_non_nullable
                  as String,
        contactPerson: null == contactPerson
            ? _value.contactPerson
            : contactPerson // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        profileCompleted: null == profileCompleted
            ? _value.profileCompleted
            : profileCompleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        phoneNumber: null == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        companyAddress: null == companyAddress
            ? _value.companyAddress
            : companyAddress // ignore: cast_nullable_to_non_nullable
                  as String,
        companyWebsite: null == companyWebsite
            ? _value.companyWebsite
            : companyWebsite // ignore: cast_nullable_to_non_nullable
                  as String,
        industryType: null == industryType
            ? _value.industryType
            : industryType // ignore: cast_nullable_to_non_nullable
                  as String,
        logoUrl: null == logoUrl
            ? _value.logoUrl
            : logoUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        lastLogin: freezed == lastLogin
            ? _value.lastLogin
            : lastLogin // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployerModelImpl implements _EmployerModel {
  const _$EmployerModelImpl({
    required this.id,
    required this.email,
    required this.token,
    required this.companyName,
    required this.contactPerson,
    required this.role,
    required this.profileCompleted,
    this.phoneNumber = '',
    this.companyAddress = '',
    this.companyWebsite = '',
    this.industryType = '',
    this.logoUrl = '',
    @TimestampConverter() this.createdAt,
    @TimestampConverter() this.lastLogin,
  });

  factory _$EmployerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployerModelImplFromJson(json);

  @override
  final String id;
  @override
  final String email;
  @override
  final String token;
  @override
  final String companyName;
  @override
  final String contactPerson;
  @override
  final String role;
  @override
  final bool profileCompleted;
  @override
  @JsonKey()
  final String phoneNumber;
  @override
  @JsonKey()
  final String companyAddress;
  @override
  @JsonKey()
  final String companyWebsite;
  @override
  @JsonKey()
  final String industryType;
  @override
  @JsonKey()
  final String logoUrl;
  @override
  @TimestampConverter()
  final DateTime? createdAt;
  @override
  @TimestampConverter()
  final DateTime? lastLogin;

  @override
  String toString() {
    return 'EmployerModel(id: $id, email: $email, token: $token, companyName: $companyName, contactPerson: $contactPerson, role: $role, profileCompleted: $profileCompleted, phoneNumber: $phoneNumber, companyAddress: $companyAddress, companyWebsite: $companyWebsite, industryType: $industryType, logoUrl: $logoUrl, createdAt: $createdAt, lastLogin: $lastLogin)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployerModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.companyName, companyName) ||
                other.companyName == companyName) &&
            (identical(other.contactPerson, contactPerson) ||
                other.contactPerson == contactPerson) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.profileCompleted, profileCompleted) ||
                other.profileCompleted == profileCompleted) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.companyAddress, companyAddress) ||
                other.companyAddress == companyAddress) &&
            (identical(other.companyWebsite, companyWebsite) ||
                other.companyWebsite == companyWebsite) &&
            (identical(other.industryType, industryType) ||
                other.industryType == industryType) &&
            (identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.lastLogin, lastLogin) ||
                other.lastLogin == lastLogin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    email,
    token,
    companyName,
    contactPerson,
    role,
    profileCompleted,
    phoneNumber,
    companyAddress,
    companyWebsite,
    industryType,
    logoUrl,
    createdAt,
    lastLogin,
  );

  /// Create a copy of EmployerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployerModelImplCopyWith<_$EmployerModelImpl> get copyWith =>
      __$$EmployerModelImplCopyWithImpl<_$EmployerModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployerModelImplToJson(this);
  }
}

abstract class _EmployerModel implements EmployerModel {
  const factory _EmployerModel({
    required final String id,
    required final String email,
    required final String token,
    required final String companyName,
    required final String contactPerson,
    required final String role,
    required final bool profileCompleted,
    final String phoneNumber,
    final String companyAddress,
    final String companyWebsite,
    final String industryType,
    final String logoUrl,
    @TimestampConverter() final DateTime? createdAt,
    @TimestampConverter() final DateTime? lastLogin,
  }) = _$EmployerModelImpl;

  factory _EmployerModel.fromJson(Map<String, dynamic> json) =
      _$EmployerModelImpl.fromJson;

  @override
  String get id;
  @override
  String get email;
  @override
  String get token;
  @override
  String get companyName;
  @override
  String get contactPerson;
  @override
  String get role;
  @override
  bool get profileCompleted;
  @override
  String get phoneNumber;
  @override
  String get companyAddress;
  @override
  String get companyWebsite;
  @override
  String get industryType;
  @override
  String get logoUrl;
  @override
  @TimestampConverter()
  DateTime? get createdAt;
  @override
  @TimestampConverter()
  DateTime? get lastLogin;

  /// Create a copy of EmployerModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmployerModelImplCopyWith<_$EmployerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
