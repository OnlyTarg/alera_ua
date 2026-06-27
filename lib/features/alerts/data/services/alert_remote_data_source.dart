import 'package:alera_ua/common/constants/api_constants.dart';
import 'package:alera_ua/features/alerts/data/dto/active_alert_dto.dart';
import 'package:dio/dio.dart';

class AlertRemoteDataSource {
  AlertRemoteDataSource({required Dio dio}) : _dio = dio;

  final Dio _dio;

  Future<ActiveAlertDto> getActiveAlerts() async {
    final response = await _dio.get(
      '/v1/alerts/active.json',
      queryParameters: {'token': ApiConstants.apiToken},
    );
    print(response.data);
    return ActiveAlertDto.fromJson(response.data as Map<String, dynamic>);
  }
}
