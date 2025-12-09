// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mobile_login_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MobileLoginModel _$MobileLoginModelFromJson(Map<String, dynamic> json) {
  return _MobileLoginModel.fromJson(json);
}

/// @nodoc
mixin _$MobileLoginModel {
  String get mobileNumber => throw _privateConstructorUsedError;
  String get otp => throw _privateConstructorUsedError;

  /// Serializes this MobileLoginModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MobileLoginModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MobileLoginModelCopyWith<MobileLoginModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MobileLoginModelCopyWith<$Res> {
  factory $MobileLoginModelCopyWith(
    MobileLoginModel value,
    $Res Function(MobileLoginModel) then,
  ) = _$MobileLoginModelCopyWithImpl<$Res, MobileLoginModel>;
  @useResult
  $Res call({String mobileNumber, String otp});
}

/// @nodoc
class _$MobileLoginModelCopyWithImpl<$Res, $Val extends MobileLoginModel>
    implements $MobileLoginModelCopyWith<$Res> {
  _$MobileLoginModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MobileLoginModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? mobileNumber = null, Object? otp = null}) {
    return _then(
      _value.copyWith(
            mobileNumber: null == mobileNumber
                ? _value.mobileNumber
                : mobileNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            otp: null == otp
                ? _value.otp
                : otp // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MobileLoginModelImplCopyWith<$Res>
    implements $MobileLoginModelCopyWith<$Res> {
  factory _$$MobileLoginModelImplCopyWith(
    _$MobileLoginModelImpl value,
    $Res Function(_$MobileLoginModelImpl) then,
  ) = __$$MobileLoginModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String mobileNumber, String otp});
}

/// @nodoc
class __$$MobileLoginModelImplCopyWithImpl<$Res>
    extends _$MobileLoginModelCopyWithImpl<$Res, _$MobileLoginModelImpl>
    implements _$$MobileLoginModelImplCopyWith<$Res> {
  __$$MobileLoginModelImplCopyWithImpl(
    _$MobileLoginModelImpl _value,
    $Res Function(_$MobileLoginModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MobileLoginModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? mobileNumber = null, Object? otp = null}) {
    return _then(
      _$MobileLoginModelImpl(
        mobileNumber: null == mobileNumber
            ? _value.mobileNumber
            : mobileNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        otp: null == otp
            ? _value.otp
            : otp // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MobileLoginModelImpl implements _MobileLoginModel {
  const _$MobileLoginModelImpl({required this.mobileNumber, required this.otp});

  factory _$MobileLoginModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MobileLoginModelImplFromJson(json);

  @override
  final String mobileNumber;
  @override
  final String otp;

  @override
  String toString() {
    return 'MobileLoginModel(mobileNumber: $mobileNumber, otp: $otp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MobileLoginModelImpl &&
            (identical(other.mobileNumber, mobileNumber) ||
                other.mobileNumber == mobileNumber) &&
            (identical(other.otp, otp) || other.otp == otp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, mobileNumber, otp);

  /// Create a copy of MobileLoginModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MobileLoginModelImplCopyWith<_$MobileLoginModelImpl> get copyWith =>
      __$$MobileLoginModelImplCopyWithImpl<_$MobileLoginModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MobileLoginModelImplToJson(this);
  }
}

abstract class _MobileLoginModel implements MobileLoginModel {
  const factory _MobileLoginModel({
    required final String mobileNumber,
    required final String otp,
  }) = _$MobileLoginModelImpl;

  factory _MobileLoginModel.fromJson(Map<String, dynamic> json) =
      _$MobileLoginModelImpl.fromJson;

  @override
  String get mobileNumber;
  @override
  String get otp;

  /// Create a copy of MobileLoginModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MobileLoginModelImplCopyWith<_$MobileLoginModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
