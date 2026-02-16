// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hospital_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeptModelImpl _$$DeptModelImplFromJson(Map<String, dynamic> json) =>
    _$DeptModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      iconAssetPath: json['icon_asset_path'] as String,
      floorMapImageUrl: json['floor_map_image_url'] as String,
      roomNumber: json['room_number'] as String,
    );

Map<String, dynamic> _$$DeptModelImplToJson(_$DeptModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon_asset_path': instance.iconAssetPath,
      'floor_map_image_url': instance.floorMapImageUrl,
      'room_number': instance.roomNumber,
    };

_$HospitalModelImpl _$$HospitalModelImplFromJson(Map<String, dynamic> json) =>
    _$HospitalModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
    );

Map<String, dynamic> _$$HospitalModelImplToJson(_$HospitalModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'city': instance.city,
      'state': instance.state,
    };
