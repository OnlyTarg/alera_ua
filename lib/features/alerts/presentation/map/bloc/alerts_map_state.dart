import 'package:alera_ua/features/alerts/domain/entity/active_alert_entity.dart';
import 'package:equatable/equatable.dart';

sealed class AlertsMapState extends Equatable {
  const AlertsMapState();

  @override
  List<Object?> get props => [];
}

class AlertsInitial extends AlertsMapState {
  const AlertsInitial();
}

class AlertsLoading extends AlertsMapState {
  const AlertsLoading();
}

class AlertsLoaded extends AlertsMapState {
  const AlertsLoaded({required this.activeAlerts});

  final List<AlertEntity> activeAlerts;

  @override
  List<Object?> get props => [activeAlerts];
}

class AlertsError extends AlertsMapState {
  const AlertsError({required this.errorMessage});

  final String errorMessage;

  @override
  List<Object?> get props => [errorMessage];
}
