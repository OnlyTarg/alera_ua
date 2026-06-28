import 'package:alera_ua/features/alerts/domain/entity/active_alert_entity.dart';

abstract interface class AlertsRepository {
  Future<ActiveAlertEntity> getActiveAlerts();
  Future<bool> getAlertByUid(int regionUid);
}
