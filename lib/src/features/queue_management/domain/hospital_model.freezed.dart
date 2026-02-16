// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hospital_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeptModel _$DeptModelFromJson(Map<String, dynamic> json) {
  return _DeptModel.fromJson(json);
}

/// @nodoc
mixin _$DeptModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'icon_asset_path')
  String get iconAssetPath => throw _privateConstructorUsedError;
  @JsonKey(name: 'floor_map_image_url')
  String get floorMapImageUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'room_number')
  String get roomNumber => throw _privateConstructorUsedError;

  /// Serializes this DeptModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeptModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeptModelCopyWith<DeptModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeptModelCopyWith<$Res> {
  factory $DeptModelCopyWith(DeptModel value, $Res Function(DeptModel) then) =
      _$DeptModelCopyWithImpl<$Res, DeptModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      @JsonKey(name: 'icon_asset_path') String iconAssetPath,
      @JsonKey(name: 'floor_map_image_url') String floorMapImageUrl,
      @JsonKey(name: 'room_number') String roomNumber});
}

/// @nodoc
class _$DeptModelCopyWithImpl<$Res, $Val extends DeptModel>
    implements $DeptModelCopyWith<$Res> {
  _$DeptModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeptModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? iconAssetPath = null,
    Object? floorMapImageUrl = null,
    Object? roomNumber = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      iconAssetPath: null == iconAssetPath
          ? _value.iconAssetPath
          : iconAssetPath // ignore: cast_nullable_to_non_nullable
              as String,
      floorMapImageUrl: null == floorMapImageUrl
          ? _value.floorMapImageUrl
          : floorMapImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      roomNumber: null == roomNumber
          ? _value.roomNumber
          : roomNumber // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeptModelImplCopyWith<$Res>
    implements $DeptModelCopyWith<$Res> {
  factory _$$DeptModelImplCopyWith(
          _$DeptModelImpl value, $Res Function(_$DeptModelImpl) then) =
      __$$DeptModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      @JsonKey(name: 'icon_asset_path') String iconAssetPath,
      @JsonKey(name: 'floor_map_image_url') String floorMapImageUrl,
      @JsonKey(name: 'room_number') String roomNumber});
}

/// @nodoc
class __$$DeptModelImplCopyWithImpl<$Res>
    extends _$DeptModelCopyWithImpl<$Res, _$DeptModelImpl>
    implements _$$DeptModelImplCopyWith<$Res> {
  __$$DeptModelImplCopyWithImpl(
      _$DeptModelImpl _value, $Res Function(_$DeptModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeptModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? iconAssetPath = null,
    Object? floorMapImageUrl = null,
    Object? roomNumber = null,
  }) {
    return _then(_$DeptModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      iconAssetPath: null == iconAssetPath
          ? _value.iconAssetPath
          : iconAssetPath // ignore: cast_nullable_to_non_nullable
              as String,
      floorMapImageUrl: null == floorMapImageUrl
          ? _value.floorMapImageUrl
          : floorMapImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      roomNumber: null == roomNumber
          ? _value.roomNumber
          : roomNumber // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeptModelImpl implements _DeptModel {
  const _$DeptModelImpl(
      {required this.id,
      required this.name,
      @JsonKey(name: 'icon_asset_path') required this.iconAssetPath,
      @JsonKey(name: 'floor_map_image_url') required this.floorMapImageUrl,
      @JsonKey(name: 'room_number') required this.roomNumber});

  factory _$DeptModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeptModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'icon_asset_path')
  final String iconAssetPath;
  @override
  @JsonKey(name: 'floor_map_image_url')
  final String floorMapImageUrl;
  @override
  @JsonKey(name: 'room_number')
  final String roomNumber;

  @override
  String toString() {
    return 'DeptModel(id: $id, name: $name, iconAssetPath: $iconAssetPath, floorMapImageUrl: $floorMapImageUrl, roomNumber: $roomNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeptModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.iconAssetPath, iconAssetPath) ||
                other.iconAssetPath == iconAssetPath) &&
            (identical(other.floorMapImageUrl, floorMapImageUrl) ||
                other.floorMapImageUrl == floorMapImageUrl) &&
            (identical(other.roomNumber, roomNumber) ||
                other.roomNumber == roomNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, iconAssetPath, floorMapImageUrl, roomNumber);

  /// Create a copy of DeptModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeptModelImplCopyWith<_$DeptModelImpl> get copyWith =>
      __$$DeptModelImplCopyWithImpl<_$DeptModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeptModelImplToJson(
      this,
    );
  }
}

abstract class _DeptModel implements DeptModel {
  const factory _DeptModel(
          {required final String id,
          required final String name,
          @JsonKey(name: 'icon_asset_path') required final String iconAssetPath,
          @JsonKey(name: 'floor_map_image_url')
          required final String floorMapImageUrl,
          @JsonKey(name: 'room_number') required final String roomNumber}) =
      _$DeptModelImpl;

  factory _DeptModel.fromJson(Map<String, dynamic> json) =
      _$DeptModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'icon_asset_path')
  String get iconAssetPath;
  @override
  @JsonKey(name: 'floor_map_image_url')
  String get floorMapImageUrl;
  @override
  @JsonKey(name: 'room_number')
  String get roomNumber;

  /// Create a copy of DeptModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeptModelImplCopyWith<_$DeptModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HospitalModel _$HospitalModelFromJson(Map<String, dynamic> json) {
  return _HospitalModel.fromJson(json);
}

/// @nodoc
mixin _$HospitalModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get city => throw _privateConstructorUsedError;
  String get state => throw _privateConstructorUsedError;

  /// Serializes this HospitalModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HospitalModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HospitalModelCopyWith<HospitalModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HospitalModelCopyWith<$Res> {
  factory $HospitalModelCopyWith(
          HospitalModel value, $Res Function(HospitalModel) then) =
      _$HospitalModelCopyWithImpl<$Res, HospitalModel>;
  @useResult
  $Res call(
      {String id, String name, String address, String city, String state});
}

/// @nodoc
class _$HospitalModelCopyWithImpl<$Res, $Val extends HospitalModel>
    implements $HospitalModelCopyWith<$Res> {
  _$HospitalModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HospitalModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = null,
    Object? city = null,
    Object? state = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HospitalModelImplCopyWith<$Res>
    implements $HospitalModelCopyWith<$Res> {
  factory _$$HospitalModelImplCopyWith(
          _$HospitalModelImpl value, $Res Function(_$HospitalModelImpl) then) =
      __$$HospitalModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id, String name, String address, String city, String state});
}

/// @nodoc
class __$$HospitalModelImplCopyWithImpl<$Res>
    extends _$HospitalModelCopyWithImpl<$Res, _$HospitalModelImpl>
    implements _$$HospitalModelImplCopyWith<$Res> {
  __$$HospitalModelImplCopyWithImpl(
      _$HospitalModelImpl _value, $Res Function(_$HospitalModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of HospitalModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = null,
    Object? city = null,
    Object? state = null,
  }) {
    return _then(_$HospitalModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HospitalModelImpl implements _HospitalModel {
  const _$HospitalModelImpl(
      {required this.id,
      required this.name,
      required this.address,
      required this.city,
      required this.state});

  factory _$HospitalModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HospitalModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String address;
  @override
  final String city;
  @override
  final String state;

  @override
  String toString() {
    return 'HospitalModel(id: $id, name: $name, address: $address, city: $city, state: $state)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HospitalModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, address, city, state);

  /// Create a copy of HospitalModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HospitalModelImplCopyWith<_$HospitalModelImpl> get copyWith =>
      __$$HospitalModelImplCopyWithImpl<_$HospitalModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HospitalModelImplToJson(
      this,
    );
  }
}

abstract class _HospitalModel implements HospitalModel {
  const factory _HospitalModel(
      {required final String id,
      required final String name,
      required final String address,
      required final String city,
      required final String state}) = _$HospitalModelImpl;

  factory _HospitalModel.fromJson(Map<String, dynamic> json) =
      _$HospitalModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get address;
  @override
  String get city;
  @override
  String get state;

  /// Create a copy of HospitalModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HospitalModelImplCopyWith<_$HospitalModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
