class ActiveAlertEntity {
  const ActiveAlertEntity({required this.alerts});

  final List<AlertEntity> alerts;
}

class AlertEntity {
  const AlertEntity({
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

  final int? id;
  final String? locationTitle;
  final String? locationType;
  final DateTime? startedAt;
  final DateTime? finishedAt;
  final DateTime? updatedAt;
  final String? alertType;
  final int? locationUid;
  final String? locationOblast;
  final int? locationOblastUid;
  final String? locationRaion;
  final String? notes;
  final bool? calculated;
}
