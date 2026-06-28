import 'package:alera_ua/features/alerts/data/mappers/active_alert_mapper.dart';
import 'package:alera_ua/features/alerts/data/services/alert_remote_data_source.dart';
import 'package:alera_ua/features/alerts/domain/entity/active_alert_entity.dart';
import 'package:alera_ua/features/alerts/domain/repository/alerts_repository.dart';

class AlertsRepositoryImpl implements AlertsRepository {
  AlertsRepositoryImpl({required AlertRemoteDataSource alertRemoteDataSource})
    : _alertRemoteDataSource = alertRemoteDataSource;

  final AlertRemoteDataSource _alertRemoteDataSource;

  @override
  Future<ActiveAlertEntity> getActiveAlerts() async =>
      (await _alertRemoteDataSource.getActiveAlerts()).toEntity();

  @override
  Future<bool> getAlertByUid(int regionUid) =>
      _alertRemoteDataSource.getAlertByUid(regionUid);
}
