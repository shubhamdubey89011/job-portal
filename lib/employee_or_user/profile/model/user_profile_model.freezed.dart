// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UserProfileModel _$UserProfileModelFromJson(Map<String, dynamic> json) {
  return _UserProfileModel.fromJson(json);
}

/// @nodoc
mixin _$UserProfileModel {
  String get userId => throw _privateConstructorUsedError;
  String get fullName => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get mobileNumber => throw _privateConstructorUsedError;
  String get gender => throw _privateConstructorUsedError;
  String get dob => throw _privateConstructorUsedError;
  String get city => throw _privateConstructorUsedError;
  String get state => throw _privateConstructorUsedError;
  String get country => throw _privateConstructorUsedError;
  Education get education => throw _privateConstructorUsedError;
  Experience get experience => throw _privateConstructorUsedError;
  String get resumeUrl => throw _privateConstructorUsedError;
  String get profileImageUrl => throw _privateConstructorUsedError;
  List<AppliedJob> get appliedJobs => throw _privateConstructorUsedError;
  String get jobRole => throw _privateConstructorUsedError;

  /// Serializes this UserProfileModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserProfileModelCopyWith<UserProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProfileModelCopyWith<$Res> {
  factory $UserProfileModelCopyWith(
    UserProfileModel value,
    $Res Function(UserProfileModel) then,
  ) = _$UserProfileModelCopyWithImpl<$Res, UserProfileModel>;
  @useResult
  $Res call({
    String userId,
    String fullName,
    String email,
    String mobileNumber,
    String gender,
    String dob,
    String city,
    String state,
    String country,
    Education education,
    Experience experience,
    String resumeUrl,
    String profileImageUrl,
    List<AppliedJob> appliedJobs,
    String jobRole,
  });

  $EducationCopyWith<$Res> get education;
  $ExperienceCopyWith<$Res> get experience;
}

/// @nodoc
class _$UserProfileModelCopyWithImpl<$Res, $Val extends UserProfileModel>
    implements $UserProfileModelCopyWith<$Res> {
  _$UserProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? fullName = null,
    Object? email = null,
    Object? mobileNumber = null,
    Object? gender = null,
    Object? dob = null,
    Object? city = null,
    Object? state = null,
    Object? country = null,
    Object? education = null,
    Object? experience = null,
    Object? resumeUrl = null,
    Object? profileImageUrl = null,
    Object? appliedJobs = null,
    Object? jobRole = null,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            fullName: null == fullName
                ? _value.fullName
                : fullName // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            mobileNumber: null == mobileNumber
                ? _value.mobileNumber
                : mobileNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            gender: null == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as String,
            dob: null == dob
                ? _value.dob
                : dob // ignore: cast_nullable_to_non_nullable
                      as String,
            city: null == city
                ? _value.city
                : city // ignore: cast_nullable_to_non_nullable
                      as String,
            state: null == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as String,
            country: null == country
                ? _value.country
                : country // ignore: cast_nullable_to_non_nullable
                      as String,
            education: null == education
                ? _value.education
                : education // ignore: cast_nullable_to_non_nullable
                      as Education,
            experience: null == experience
                ? _value.experience
                : experience // ignore: cast_nullable_to_non_nullable
                      as Experience,
            resumeUrl: null == resumeUrl
                ? _value.resumeUrl
                : resumeUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            profileImageUrl: null == profileImageUrl
                ? _value.profileImageUrl
                : profileImageUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            appliedJobs: null == appliedJobs
                ? _value.appliedJobs
                : appliedJobs // ignore: cast_nullable_to_non_nullable
                      as List<AppliedJob>,
            jobRole: null == jobRole
                ? _value.jobRole
                : jobRole // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }

  /// Create a copy of UserProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EducationCopyWith<$Res> get education {
    return $EducationCopyWith<$Res>(_value.education, (value) {
      return _then(_value.copyWith(education: value) as $Val);
    });
  }

  /// Create a copy of UserProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExperienceCopyWith<$Res> get experience {
    return $ExperienceCopyWith<$Res>(_value.experience, (value) {
      return _then(_value.copyWith(experience: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserProfileModelImplCopyWith<$Res>
    implements $UserProfileModelCopyWith<$Res> {
  factory _$$UserProfileModelImplCopyWith(
    _$UserProfileModelImpl value,
    $Res Function(_$UserProfileModelImpl) then,
  ) = __$$UserProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String userId,
    String fullName,
    String email,
    String mobileNumber,
    String gender,
    String dob,
    String city,
    String state,
    String country,
    Education education,
    Experience experience,
    String resumeUrl,
    String profileImageUrl,
    List<AppliedJob> appliedJobs,
    String jobRole,
  });

  @override
  $EducationCopyWith<$Res> get education;
  @override
  $ExperienceCopyWith<$Res> get experience;
}

/// @nodoc
class __$$UserProfileModelImplCopyWithImpl<$Res>
    extends _$UserProfileModelCopyWithImpl<$Res, _$UserProfileModelImpl>
    implements _$$UserProfileModelImplCopyWith<$Res> {
  __$$UserProfileModelImplCopyWithImpl(
    _$UserProfileModelImpl _value,
    $Res Function(_$UserProfileModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? fullName = null,
    Object? email = null,
    Object? mobileNumber = null,
    Object? gender = null,
    Object? dob = null,
    Object? city = null,
    Object? state = null,
    Object? country = null,
    Object? education = null,
    Object? experience = null,
    Object? resumeUrl = null,
    Object? profileImageUrl = null,
    Object? appliedJobs = null,
    Object? jobRole = null,
  }) {
    return _then(
      _$UserProfileModelImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _value.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        mobileNumber: null == mobileNumber
            ? _value.mobileNumber
            : mobileNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        gender: null == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as String,
        dob: null == dob
            ? _value.dob
            : dob // ignore: cast_nullable_to_non_nullable
                  as String,
        city: null == city
            ? _value.city
            : city // ignore: cast_nullable_to_non_nullable
                  as String,
        state: null == state
            ? _value.state
            : state // ignore: cast_nullable_to_non_nullable
                  as String,
        country: null == country
            ? _value.country
            : country // ignore: cast_nullable_to_non_nullable
                  as String,
        education: null == education
            ? _value.education
            : education // ignore: cast_nullable_to_non_nullable
                  as Education,
        experience: null == experience
            ? _value.experience
            : experience // ignore: cast_nullable_to_non_nullable
                  as Experience,
        resumeUrl: null == resumeUrl
            ? _value.resumeUrl
            : resumeUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        profileImageUrl: null == profileImageUrl
            ? _value.profileImageUrl
            : profileImageUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        appliedJobs: null == appliedJobs
            ? _value._appliedJobs
            : appliedJobs // ignore: cast_nullable_to_non_nullable
                  as List<AppliedJob>,
        jobRole: null == jobRole
            ? _value.jobRole
            : jobRole // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserProfileModelImpl implements _UserProfileModel {
  const _$UserProfileModelImpl({
    required this.userId,
    this.fullName = '',
    this.email = '',
    this.mobileNumber = '',
    this.gender = '',
    this.dob = '',
    this.city = '',
    this.state = '',
    this.country = '',
    this.education = const Education(),
    this.experience = const Experience(),
    this.resumeUrl = '',
    this.profileImageUrl = '',
    final List<AppliedJob> appliedJobs = const [],
    this.jobRole = '',
  }) : _appliedJobs = appliedJobs;

  factory _$UserProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserProfileModelImplFromJson(json);

  @override
  final String userId;
  @override
  @JsonKey()
  final String fullName;
  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final String mobileNumber;
  @override
  @JsonKey()
  final String gender;
  @override
  @JsonKey()
  final String dob;
  @override
  @JsonKey()
  final String city;
  @override
  @JsonKey()
  final String state;
  @override
  @JsonKey()
  final String country;
  @override
  @JsonKey()
  final Education education;
  @override
  @JsonKey()
  final Experience experience;
  @override
  @JsonKey()
  final String resumeUrl;
  @override
  @JsonKey()
  final String profileImageUrl;
  final List<AppliedJob> _appliedJobs;
  @override
  @JsonKey()
  List<AppliedJob> get appliedJobs {
    if (_appliedJobs is EqualUnmodifiableListView) return _appliedJobs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_appliedJobs);
  }

  @override
  @JsonKey()
  final String jobRole;

  @override
  String toString() {
    return 'UserProfileModel(userId: $userId, fullName: $fullName, email: $email, mobileNumber: $mobileNumber, gender: $gender, dob: $dob, city: $city, state: $state, country: $country, education: $education, experience: $experience, resumeUrl: $resumeUrl, profileImageUrl: $profileImageUrl, appliedJobs: $appliedJobs, jobRole: $jobRole)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserProfileModelImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.mobileNumber, mobileNumber) ||
                other.mobileNumber == mobileNumber) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.dob, dob) || other.dob == dob) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.education, education) ||
                other.education == education) &&
            (identical(other.experience, experience) ||
                other.experience == experience) &&
            (identical(other.resumeUrl, resumeUrl) ||
                other.resumeUrl == resumeUrl) &&
            (identical(other.profileImageUrl, profileImageUrl) ||
                other.profileImageUrl == profileImageUrl) &&
            const DeepCollectionEquality().equals(
              other._appliedJobs,
              _appliedJobs,
            ) &&
            (identical(other.jobRole, jobRole) || other.jobRole == jobRole));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    fullName,
    email,
    mobileNumber,
    gender,
    dob,
    city,
    state,
    country,
    education,
    experience,
    resumeUrl,
    profileImageUrl,
    const DeepCollectionEquality().hash(_appliedJobs),
    jobRole,
  );

  /// Create a copy of UserProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserProfileModelImplCopyWith<_$UserProfileModelImpl> get copyWith =>
      __$$UserProfileModelImplCopyWithImpl<_$UserProfileModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UserProfileModelImplToJson(this);
  }
}

abstract class _UserProfileModel implements UserProfileModel {
  const factory _UserProfileModel({
    required final String userId,
    final String fullName,
    final String email,
    final String mobileNumber,
    final String gender,
    final String dob,
    final String city,
    final String state,
    final String country,
    final Education education,
    final Experience experience,
    final String resumeUrl,
    final String profileImageUrl,
    final List<AppliedJob> appliedJobs,
    final String jobRole,
  }) = _$UserProfileModelImpl;

  factory _UserProfileModel.fromJson(Map<String, dynamic> json) =
      _$UserProfileModelImpl.fromJson;

  @override
  String get userId;
  @override
  String get fullName;
  @override
  String get email;
  @override
  String get mobileNumber;
  @override
  String get gender;
  @override
  String get dob;
  @override
  String get city;
  @override
  String get state;
  @override
  String get country;
  @override
  Education get education;
  @override
  Experience get experience;
  @override
  String get resumeUrl;
  @override
  String get profileImageUrl;
  @override
  List<AppliedJob> get appliedJobs;
  @override
  String get jobRole;

  /// Create a copy of UserProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserProfileModelImplCopyWith<_$UserProfileModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AppliedJob _$AppliedJobFromJson(Map<String, dynamic> json) {
  return _AppliedJob.fromJson(json);
}

/// @nodoc
mixin _$AppliedJob {
  String get jobId => throw _privateConstructorUsedError;
  bool get isApplied => throw _privateConstructorUsedError;
  String get appliedAt => throw _privateConstructorUsedError;

  /// Serializes this AppliedJob to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppliedJob
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppliedJobCopyWith<AppliedJob> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppliedJobCopyWith<$Res> {
  factory $AppliedJobCopyWith(
    AppliedJob value,
    $Res Function(AppliedJob) then,
  ) = _$AppliedJobCopyWithImpl<$Res, AppliedJob>;
  @useResult
  $Res call({String jobId, bool isApplied, String appliedAt});
}

/// @nodoc
class _$AppliedJobCopyWithImpl<$Res, $Val extends AppliedJob>
    implements $AppliedJobCopyWith<$Res> {
  _$AppliedJobCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppliedJob
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? isApplied = null,
    Object? appliedAt = null,
  }) {
    return _then(
      _value.copyWith(
            jobId: null == jobId
                ? _value.jobId
                : jobId // ignore: cast_nullable_to_non_nullable
                      as String,
            isApplied: null == isApplied
                ? _value.isApplied
                : isApplied // ignore: cast_nullable_to_non_nullable
                      as bool,
            appliedAt: null == appliedAt
                ? _value.appliedAt
                : appliedAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AppliedJobImplCopyWith<$Res>
    implements $AppliedJobCopyWith<$Res> {
  factory _$$AppliedJobImplCopyWith(
    _$AppliedJobImpl value,
    $Res Function(_$AppliedJobImpl) then,
  ) = __$$AppliedJobImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String jobId, bool isApplied, String appliedAt});
}

/// @nodoc
class __$$AppliedJobImplCopyWithImpl<$Res>
    extends _$AppliedJobCopyWithImpl<$Res, _$AppliedJobImpl>
    implements _$$AppliedJobImplCopyWith<$Res> {
  __$$AppliedJobImplCopyWithImpl(
    _$AppliedJobImpl _value,
    $Res Function(_$AppliedJobImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppliedJob
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? isApplied = null,
    Object? appliedAt = null,
  }) {
    return _then(
      _$AppliedJobImpl(
        jobId: null == jobId
            ? _value.jobId
            : jobId // ignore: cast_nullable_to_non_nullable
                  as String,
        isApplied: null == isApplied
            ? _value.isApplied
            : isApplied // ignore: cast_nullable_to_non_nullable
                  as bool,
        appliedAt: null == appliedAt
            ? _value.appliedAt
            : appliedAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AppliedJobImpl implements _AppliedJob {
  const _$AppliedJobImpl({
    required this.jobId,
    this.isApplied = true,
    this.appliedAt = '',
  });

  factory _$AppliedJobImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppliedJobImplFromJson(json);

  @override
  final String jobId;
  @override
  @JsonKey()
  final bool isApplied;
  @override
  @JsonKey()
  final String appliedAt;

  @override
  String toString() {
    return 'AppliedJob(jobId: $jobId, isApplied: $isApplied, appliedAt: $appliedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppliedJobImpl &&
            (identical(other.jobId, jobId) || other.jobId == jobId) &&
            (identical(other.isApplied, isApplied) ||
                other.isApplied == isApplied) &&
            (identical(other.appliedAt, appliedAt) ||
                other.appliedAt == appliedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, jobId, isApplied, appliedAt);

  /// Create a copy of AppliedJob
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppliedJobImplCopyWith<_$AppliedJobImpl> get copyWith =>
      __$$AppliedJobImplCopyWithImpl<_$AppliedJobImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppliedJobImplToJson(this);
  }
}

abstract class _AppliedJob implements AppliedJob {
  const factory _AppliedJob({
    required final String jobId,
    final bool isApplied,
    final String appliedAt,
  }) = _$AppliedJobImpl;

  factory _AppliedJob.fromJson(Map<String, dynamic> json) =
      _$AppliedJobImpl.fromJson;

  @override
  String get jobId;
  @override
  bool get isApplied;
  @override
  String get appliedAt;

  /// Create a copy of AppliedJob
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppliedJobImplCopyWith<_$AppliedJobImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Education _$EducationFromJson(Map<String, dynamic> json) {
  return _Education.fromJson(json);
}

/// @nodoc
mixin _$Education {
  String get qualification => throw _privateConstructorUsedError;
  String get specialization => throw _privateConstructorUsedError;
  String get university => throw _privateConstructorUsedError;
  int get passingYear => throw _privateConstructorUsedError;
  double get percentage => throw _privateConstructorUsedError;

  /// Serializes this Education to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Education
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EducationCopyWith<Education> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EducationCopyWith<$Res> {
  factory $EducationCopyWith(Education value, $Res Function(Education) then) =
      _$EducationCopyWithImpl<$Res, Education>;
  @useResult
  $Res call({
    String qualification,
    String specialization,
    String university,
    int passingYear,
    double percentage,
  });
}

/// @nodoc
class _$EducationCopyWithImpl<$Res, $Val extends Education>
    implements $EducationCopyWith<$Res> {
  _$EducationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Education
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? qualification = null,
    Object? specialization = null,
    Object? university = null,
    Object? passingYear = null,
    Object? percentage = null,
  }) {
    return _then(
      _value.copyWith(
            qualification: null == qualification
                ? _value.qualification
                : qualification // ignore: cast_nullable_to_non_nullable
                      as String,
            specialization: null == specialization
                ? _value.specialization
                : specialization // ignore: cast_nullable_to_non_nullable
                      as String,
            university: null == university
                ? _value.university
                : university // ignore: cast_nullable_to_non_nullable
                      as String,
            passingYear: null == passingYear
                ? _value.passingYear
                : passingYear // ignore: cast_nullable_to_non_nullable
                      as int,
            percentage: null == percentage
                ? _value.percentage
                : percentage // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EducationImplCopyWith<$Res>
    implements $EducationCopyWith<$Res> {
  factory _$$EducationImplCopyWith(
    _$EducationImpl value,
    $Res Function(_$EducationImpl) then,
  ) = __$$EducationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String qualification,
    String specialization,
    String university,
    int passingYear,
    double percentage,
  });
}

/// @nodoc
class __$$EducationImplCopyWithImpl<$Res>
    extends _$EducationCopyWithImpl<$Res, _$EducationImpl>
    implements _$$EducationImplCopyWith<$Res> {
  __$$EducationImplCopyWithImpl(
    _$EducationImpl _value,
    $Res Function(_$EducationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Education
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? qualification = null,
    Object? specialization = null,
    Object? university = null,
    Object? passingYear = null,
    Object? percentage = null,
  }) {
    return _then(
      _$EducationImpl(
        qualification: null == qualification
            ? _value.qualification
            : qualification // ignore: cast_nullable_to_non_nullable
                  as String,
        specialization: null == specialization
            ? _value.specialization
            : specialization // ignore: cast_nullable_to_non_nullable
                  as String,
        university: null == university
            ? _value.university
            : university // ignore: cast_nullable_to_non_nullable
                  as String,
        passingYear: null == passingYear
            ? _value.passingYear
            : passingYear // ignore: cast_nullable_to_non_nullable
                  as int,
        percentage: null == percentage
            ? _value.percentage
            : percentage // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EducationImpl implements _Education {
  const _$EducationImpl({
    this.qualification = '',
    this.specialization = '',
    this.university = '',
    this.passingYear = 0,
    this.percentage = 0.0,
  });

  factory _$EducationImpl.fromJson(Map<String, dynamic> json) =>
      _$$EducationImplFromJson(json);

  @override
  @JsonKey()
  final String qualification;
  @override
  @JsonKey()
  final String specialization;
  @override
  @JsonKey()
  final String university;
  @override
  @JsonKey()
  final int passingYear;
  @override
  @JsonKey()
  final double percentage;

  @override
  String toString() {
    return 'Education(qualification: $qualification, specialization: $specialization, university: $university, passingYear: $passingYear, percentage: $percentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EducationImpl &&
            (identical(other.qualification, qualification) ||
                other.qualification == qualification) &&
            (identical(other.specialization, specialization) ||
                other.specialization == specialization) &&
            (identical(other.university, university) ||
                other.university == university) &&
            (identical(other.passingYear, passingYear) ||
                other.passingYear == passingYear) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    qualification,
    specialization,
    university,
    passingYear,
    percentage,
  );

  /// Create a copy of Education
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EducationImplCopyWith<_$EducationImpl> get copyWith =>
      __$$EducationImplCopyWithImpl<_$EducationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EducationImplToJson(this);
  }
}

abstract class _Education implements Education {
  const factory _Education({
    final String qualification,
    final String specialization,
    final String university,
    final int passingYear,
    final double percentage,
  }) = _$EducationImpl;

  factory _Education.fromJson(Map<String, dynamic> json) =
      _$EducationImpl.fromJson;

  @override
  String get qualification;
  @override
  String get specialization;
  @override
  String get university;
  @override
  int get passingYear;
  @override
  double get percentage;

  /// Create a copy of Education
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EducationImplCopyWith<_$EducationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Experience _$ExperienceFromJson(Map<String, dynamic> json) {
  return _Experience.fromJson(json);
}

/// @nodoc
mixin _$Experience {
  int get totalExperienceYears => throw _privateConstructorUsedError;
  String get lastCompany => throw _privateConstructorUsedError;
  String get designation => throw _privateConstructorUsedError;
  List<String> get skills => throw _privateConstructorUsedError;

  /// Serializes this Experience to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Experience
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExperienceCopyWith<Experience> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExperienceCopyWith<$Res> {
  factory $ExperienceCopyWith(
    Experience value,
    $Res Function(Experience) then,
  ) = _$ExperienceCopyWithImpl<$Res, Experience>;
  @useResult
  $Res call({
    int totalExperienceYears,
    String lastCompany,
    String designation,
    List<String> skills,
  });
}

/// @nodoc
class _$ExperienceCopyWithImpl<$Res, $Val extends Experience>
    implements $ExperienceCopyWith<$Res> {
  _$ExperienceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Experience
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalExperienceYears = null,
    Object? lastCompany = null,
    Object? designation = null,
    Object? skills = null,
  }) {
    return _then(
      _value.copyWith(
            totalExperienceYears: null == totalExperienceYears
                ? _value.totalExperienceYears
                : totalExperienceYears // ignore: cast_nullable_to_non_nullable
                      as int,
            lastCompany: null == lastCompany
                ? _value.lastCompany
                : lastCompany // ignore: cast_nullable_to_non_nullable
                      as String,
            designation: null == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String,
            skills: null == skills
                ? _value.skills
                : skills // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExperienceImplCopyWith<$Res>
    implements $ExperienceCopyWith<$Res> {
  factory _$$ExperienceImplCopyWith(
    _$ExperienceImpl value,
    $Res Function(_$ExperienceImpl) then,
  ) = __$$ExperienceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int totalExperienceYears,
    String lastCompany,
    String designation,
    List<String> skills,
  });
}

/// @nodoc
class __$$ExperienceImplCopyWithImpl<$Res>
    extends _$ExperienceCopyWithImpl<$Res, _$ExperienceImpl>
    implements _$$ExperienceImplCopyWith<$Res> {
  __$$ExperienceImplCopyWithImpl(
    _$ExperienceImpl _value,
    $Res Function(_$ExperienceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Experience
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalExperienceYears = null,
    Object? lastCompany = null,
    Object? designation = null,
    Object? skills = null,
  }) {
    return _then(
      _$ExperienceImpl(
        totalExperienceYears: null == totalExperienceYears
            ? _value.totalExperienceYears
            : totalExperienceYears // ignore: cast_nullable_to_non_nullable
                  as int,
        lastCompany: null == lastCompany
            ? _value.lastCompany
            : lastCompany // ignore: cast_nullable_to_non_nullable
                  as String,
        designation: null == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String,
        skills: null == skills
            ? _value._skills
            : skills // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExperienceImpl implements _Experience {
  const _$ExperienceImpl({
    this.totalExperienceYears = 0,
    this.lastCompany = '',
    this.designation = '',
    final List<String> skills = const [],
  }) : _skills = skills;

  factory _$ExperienceImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExperienceImplFromJson(json);

  @override
  @JsonKey()
  final int totalExperienceYears;
  @override
  @JsonKey()
  final String lastCompany;
  @override
  @JsonKey()
  final String designation;
  final List<String> _skills;
  @override
  @JsonKey()
  List<String> get skills {
    if (_skills is EqualUnmodifiableListView) return _skills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_skills);
  }

  @override
  String toString() {
    return 'Experience(totalExperienceYears: $totalExperienceYears, lastCompany: $lastCompany, designation: $designation, skills: $skills)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExperienceImpl &&
            (identical(other.totalExperienceYears, totalExperienceYears) ||
                other.totalExperienceYears == totalExperienceYears) &&
            (identical(other.lastCompany, lastCompany) ||
                other.lastCompany == lastCompany) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            const DeepCollectionEquality().equals(other._skills, _skills));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalExperienceYears,
    lastCompany,
    designation,
    const DeepCollectionEquality().hash(_skills),
  );

  /// Create a copy of Experience
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExperienceImplCopyWith<_$ExperienceImpl> get copyWith =>
      __$$ExperienceImplCopyWithImpl<_$ExperienceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExperienceImplToJson(this);
  }
}

abstract class _Experience implements Experience {
  const factory _Experience({
    final int totalExperienceYears,
    final String lastCompany,
    final String designation,
    final List<String> skills,
  }) = _$ExperienceImpl;

  factory _Experience.fromJson(Map<String, dynamic> json) =
      _$ExperienceImpl.fromJson;

  @override
  int get totalExperienceYears;
  @override
  String get lastCompany;
  @override
  String get designation;
  @override
  List<String> get skills;

  /// Create a copy of Experience
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExperienceImplCopyWith<_$ExperienceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
