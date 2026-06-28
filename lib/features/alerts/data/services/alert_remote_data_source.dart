import 'dart:convert';

import 'package:alera_ua/common/constants/api_constants.dart';
import 'package:alera_ua/features/alerts/data/dto/active_alert_dto.dart';
import 'package:dio/dio.dart';

class AlertRemoteDataSource {
  AlertRemoteDataSource({required Dio dio}) : _dio = dio;

  final Dio _dio;

  Future<ActiveAlertDto> getActiveAlerts() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/v1/alerts/active.json',
      queryParameters: {'token': ApiConstants.apiToken},
    );

    if (response.data == null) {
      throw const EmptyResponseException();
    }

    return ActiveAlertDto.fromJson(response.data!);
  }

  Future<bool> getAlertByUid(int regionUid) async {
    final response = await _dio.get<String>(
      '/v1/iot/active_air_raid_alerts/$regionUid.json',
      queryParameters: {'token': ApiConstants.apiToken},
    );
    if (response.data == null) {
      throw const EmptyResponseException();
    }
    final status = jsonDecode(response.data!) as String;
    return status == 'A' || status == 'P';
  }
}

class EmptyResponseException implements Exception {
  const EmptyResponseException();

  @override
  String toString() => 'Response body is empty';
}
