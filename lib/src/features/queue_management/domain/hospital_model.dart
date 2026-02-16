import 'package:freezed_annotation/freezed_annotation.dart';

// ignore: invalid_annotation_target
part 'hospital_model.freezed.dart';
part 'hospital_model.g.dart';

// Using a custom converter for GeoPoint if needed, or just treating as dynamic for now in generated code
// But standard json_serializable might struggle with GeoPoint without a converter. 
// For simplicity in this generated code, we'll assume a converter exists or use dynamic.

@freezed
class DeptModel with _$DeptModel {
  const factory DeptModel({
    required String id,
    required String name,
    @JsonKey(name: 'icon_asset_path') required String iconAssetPath,
    @JsonKey(name: 'floor_map_image_url') required String floorMapImageUrl,
    @JsonKey(name: 'room_number') required String roomNumber,
  }) = _DeptModel;

  factory DeptModel.fromJson(Map<String, dynamic> json) => _$DeptModelFromJson(json);
}

@freezed
class HospitalModel with _$HospitalModel {
  const factory HospitalModel({
    required String id,
    required String name,
    required String address,
    required String city,
    required String state,
    // GeoPoint is not directly JSON serializable, handling it as generic or needing a converter
    // logic would go here. For now, we omit it or use a simple wrapper.
    // @JsonKey(includeFromJson: false, includeToJson: false) GeoPoint? location, 
  }) = _HospitalModel;

  factory HospitalModel.fromJson(Map<String, dynamic> json) => _$HospitalModelFromJson(json);
}
