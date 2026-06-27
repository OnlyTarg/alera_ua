import 'package:json_annotation/json_annotation.dart';

part 'active_alert_dto.g.dart';

@JsonSerializable(createToJson: false)
class ActiveAlertDto {
  ActiveAlertDto({required this.alerts});

  factory ActiveAlertDto.fromJson(Map<String, dynamic> json) =>
      _$ActiveAlertDtoFromJson(json);

  final List<Alert>? alerts;
}

@JsonSerializable(createToJson: false)
class Alert {
  Alert({
    required this.id,
    required this.locationTitle,
    required this.locationType,
    required this.startedAt,
    required this.finishedAt,
    required this.updatedAt,
    required this.alertType,
    required this.locationUid,
    required this.locationOblast,
    required this.locationOblastUid,
    required this.locationRaion,
    required this.notes,
    required this.calculated,
  });

  factory Alert.fromJson(Map<String, dynamic> json) => _$AlertFromJson(json);

  static int? _intFromJson(dynamic value) {
    if (value == null) return null;

    if (value is int) return value;

    if (value is String) {
      return int.tryParse(value);
    }

    return null;
  }

  final int? id;

  @JsonKey(name: 'location_title')
  final String? locationTitle;

  @JsonKey(name: 'location_type')
  final String? locationType;

  @JsonKey(name: 'started_at')
  final DateTime? startedAt;

  @JsonKey(name: 'finished_at')
  final dynamic finishedAt;

  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @JsonKey(name: 'alert_type')
  final String? alertType;

  @JsonKey(name: 'location_uid', fromJson: _intFromJson)
  final int? locationUid;

  @JsonKey(name: 'location_oblast')
  final String? locationOblast;

  @JsonKey(name: 'location_oblast_uid', fromJson: _intFromJson)
  final int? locationOblastUid;

  @JsonKey(name: 'location_raion')
  final String? locationRaion;

  final String? notes;
  final bool? calculated;
}
