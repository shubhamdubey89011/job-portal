// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employer_profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

EmployerProfileModel _$EmployerProfileModelFromJson(Map<String, dynamic> json) {
  return _EmployerProfileModel.fromJson(json);
}

/// @nodoc
mixin _$EmployerProfileModel {
  String get fullName => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get companyName => throw _privateConstructorUsedError;
  String get designation => throw _privateConstructorUsedError;
  String get mobileNumber => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this EmployerProfileModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EmployerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmployerProfileModelCopyWith<EmployerProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployerProfileModelCopyWith<$Res> {
  factory $EmployerProfileModelCopyWith(
    EmployerProfileModel value,
    $Res Function(EmployerProfileModel) then,
  ) = _$EmployerProfileModelCopyWithImpl<$Res, EmployerProfileModel>;
  @useResult
  $Res call({
    String fullName,
    String email,
    String companyName,
    String designation,
    String mobileNumber,
    String status,
  });
}

/// @nodoc
class _$EmployerProfileModelCopyWithImpl<
  $Res,
  $Val extends EmployerProfileModel
>
    implements $EmployerProfileModelCopyWith<$Res> {
  _$EmployerProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullName = null,
    Object? email = null,
    Object? companyName = null,
    Object? designation = null,
    Object? mobileNumber = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            fullName: null == fullName
                ? _value.fullName
                : fullName // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            companyName: null == companyName
                ? _value.companyName
                : companyName // ignore: cast_nullable_to_non_nullable
                      as String,
            designation: null == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String,
            mobileNumber: null == mobileNumber
                ? _value.mobileNumber
                : mobileNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EmployerProfileModelImplCopyWith<$Res>
    implements $EmployerProfileModelCopyWith<$Res> {
  factory _$$EmployerProfileModelImplCopyWith(
    _$EmployerProfileModelImpl value,
    $Res Function(_$EmployerProfileModelImpl) then,
  ) = __$$EmployerProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String fullName,
    String email,
    String companyName,
    String designation,
    String mobileNumber,
    String status,
  });
}

/// @nodoc
class __$$EmployerProfileModelImplCopyWithImpl<$Res>
    extends _$EmployerProfileModelCopyWithImpl<$Res, _$EmployerProfileModelImpl>
    implements _$$EmployerProfileModelImplCopyWith<$Res> {
  __$$EmployerProfileModelImplCopyWithImpl(
    _$EmployerProfileModelImpl _value,
    $Res Function(_$EmployerProfileModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmployerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullName = null,
    Object? email = null,
    Object? companyName = null,
    Object? designation = null,
    Object? mobileNumber = null,
    Object? status = null,
  }) {
    return _then(
      _$EmployerProfileModelImpl(
        fullName: null == fullName
            ? _value.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        companyName: null == companyName
            ? _value.companyName
            : companyName // ignore: cast_nullable_to_non_nullable
                  as String,
        designation: null == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String,
        mobileNumber: null == mobileNumber
            ? _value.mobileNumber
            : mobileNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployerProfileModelImpl implements _EmployerProfileModel {
  const _$EmployerProfileModelImpl({
    required this.fullName,
    required this.email,
    required this.companyName,
    required this.designation,
    required this.mobileNumber,
    required this.status,
  });

  factory _$EmployerProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployerProfileModelImplFromJson(json);

  @override
  final String fullName;
  @override
  final String email;
  @override
  final String companyName;
  @override
  final String designation;
  @override
  final String mobileNumber;
  @override
  final String status;

  @override
  String toString() {
    return 'EmployerProfileModel(fullName: $fullName, email: $email, companyName: $companyName, designation: $designation, mobileNumber: $mobileNumber, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployerProfileModelImpl &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.companyName, companyName) ||
                other.companyName == companyName) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.mobileNumber, mobileNumber) ||
                other.mobileNumber == mobileNumber) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    fullName,
    email,
    companyName,
    designation,
    mobileNumber,
    status,
  );

  /// Create a copy of EmployerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployerProfileModelImplCopyWith<_$EmployerProfileModelImpl>
  get copyWith =>
      __$$EmployerProfileModelImplCopyWithImpl<_$EmployerProfileModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployerProfileModelImplToJson(this);
  }
}

abstract class _EmployerProfileModel implements EmployerProfileModel {
  const factory _EmployerProfileModel({
    required final String fullName,
    required final String email,
    required final String companyName,
    required final String designation,
    required final String mobileNumber,
    required final String status,
  }) = _$EmployerProfileModelImpl;

  factory _EmployerProfileModel.fromJson(Map<String, dynamic> json) =
      _$EmployerProfileModelImpl.fromJson;

  @override
  String get fullName;
  @override
  String get email;
  @override
  String get companyName;
  @override
  String get designation;
  @override
  String get mobileNumber;
  @override
  String get status;

  /// Create a copy of EmployerProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmployerProfileModelImplCopyWith<_$EmployerProfileModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
