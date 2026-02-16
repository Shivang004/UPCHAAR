// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      uid: json['uid'] as String,
      abhaId: json['abha_id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      languagePreference: json['language_preference'] as String? ?? 'en',
      isDoctor: json['is_doctor'] as bool? ?? false,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'abha_id': instance.abhaId,
      'name': instance.name,
      'phone': instance.phone,
      'language_preference': instance.languagePreference,
      'is_doctor': instance.isDoctor,
    };
