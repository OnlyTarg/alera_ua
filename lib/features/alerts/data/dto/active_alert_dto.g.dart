// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_alert_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActiveAlertDto _$ActiveAlertDtoFromJson(Map<String, dynamic> json) =>
    ActiveAlertDto(
      alerts: (json['alerts'] as List<dynamic>?)
          ?.map((e) => Alert.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Alert _$AlertFromJson(Map<String, dynamic> json) => Alert(
  id: (json['id'] as num?)?.toInt(),
  locationTitle: json['location_title'] as String?,
  locationType: json['location_type'] as String?,
  startedAt: json['started_at'] == null
      ? null
      : DateTime.parse(json['started_at'] as String),
  finishedAt: json['finished_at'],
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  alertType: json['alert_type'] as String?,
  locationUid: Alert._intFromJson(json['location_uid']),
  locationOblast: json['location_oblast'] as String?,
  locationOblastUid: Alert._intFromJson(json['location_oblast_uid']),
  locationRaion: json['location_raion'] as String?,
  notes: json['notes'] as String?,
  calculated: json['calculated'] as bool?,
);
