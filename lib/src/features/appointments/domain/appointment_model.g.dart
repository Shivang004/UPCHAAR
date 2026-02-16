// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppointmentModelImpl _$$AppointmentModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AppointmentModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      doctorId: json['doctor_id'] as String?,
      hospitalId: json['hospital_id'] as String,
      departmentId: json['department_id'] as String,
      tokenNumber: (json['token_number'] as num).toInt(),
      status: $enumDecodeNullable(_$AppointmentStatusEnumMap, json['status']) ??
          AppointmentStatus.queued,
      date: DateTime.parse(json['date'] as String),
    );

Map<String, dynamic> _$$AppointmentModelImplToJson(
        _$AppointmentModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'doctor_id': instance.doctorId,
      'hospital_id': instance.hospitalId,
      'department_id': instance.departmentId,
      'token_number': instance.tokenNumber,
      'status': _$AppointmentStatusEnumMap[instance.status]!,
      'date': instance.date.toIso8601String(),
    };

const _$AppointmentStatusEnumMap = {
  AppointmentStatus.queued: 'queued',
  AppointmentStatus.completed: 'completed',
  AppointmentStatus.missed: 'missed',
  AppointmentStatus.cancelled: 'cancelled',
};
