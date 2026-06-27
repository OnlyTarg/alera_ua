import 'package:alera_ua/features/alerts/domain/entity/active_alert_entity.dart';

sealed class AlertsMapState {}

class AlertsInitial extends AlertsMapState {}

class AlertsLoading extends AlertsMapState {}

class AlertsLoaded extends AlertsMapState {
  AlertsLoaded({required this.activeAlerts});

  final List<AlertEntity> activeAlerts;
}

class AlertsError extends AlertsMapState {
  AlertsError({required this.errorMessage});

  final String errorMessage;
}
