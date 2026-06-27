import 'package:alera_ua/features/alerts/data/dto/active_alert_dto.dart';
import 'package:alera_ua/features/alerts/domain/entity/active_alert_entity.dart';

extension ActiveAlertMapper on ActiveAlertDto {
  ActiveAlertEntity toEntity() {
    return ActiveAlertEntity(
      alerts: alerts?.map((e) => e.toEntity()).toList() ?? [],
    );
  }
}

extension AlertMapper on Alert {
  AlertEntity toEntity() {
    return AlertEntity(
      id: id,
      locationTitle: locationTitle,
      locationType: locationType,
      startedAt: startedAt,
      finishedAt: finishedAt is String
          ? DateTime.tryParse(finishedAt as String)
          : null,
      updatedAt: updatedAt,
      alertType: alertType,
      locationUid: locationUid,
      locationOblast: locationOblast,
      locationOblastUid: locationOblastUid,
      locationRaion: locationRaion,
      notes: notes,
      calculated: calculated,
    );
  }
}
