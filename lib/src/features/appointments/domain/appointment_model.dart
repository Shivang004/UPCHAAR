import 'package:freezed_annotation/freezed_annotation.dart';

part 'appointment_model.freezed.dart';
part 'appointment_model.g.dart';

enum AppointmentStatus { queued, completed, missed, cancelled }

@freezed
class AppointmentModel with _$AppointmentModel {
  const factory AppointmentModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'doctor_id') String? doctorId,
    @JsonKey(name: 'hospital_id') required String hospitalId,
    @JsonKey(name: 'department_id') required String departmentId,
    @JsonKey(name: 'token_number') required int tokenNumber,
    @Default(AppointmentStatus.queued) AppointmentStatus status,
    // Timestamp needs converter
    // @TimestampConverter() required DateTime date, 
    // Simplified for now:
    required DateTime date, 
  }) = _AppointmentModel;

  factory AppointmentModel.fromJson(Map<String, dynamic> json) => _$AppointmentModelFromJson(json);
}
