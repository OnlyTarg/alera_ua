import 'package:alera_ua/features/alerts/domain/repository/alerts_repository.dart';
import 'package:alera_ua/features/alerts/presentation/map/bloc/alerts_map_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AlertsMapCubit extends Cubit<AlertsMapState> {
  AlertsMapCubit(this._alertsRepository) : super(AlertsInitial());

  final AlertsRepository _alertsRepository;

  Future<void> loadActiveAlerts() async {
    if (state is AlertsLoading) return;

    emit(AlertsLoading());

    try {
      final result = await _alertsRepository.getActiveAlerts();
      emit(AlertsLoaded(activeAlerts: result.alerts));
    } catch (_) {
      emit(AlertsError(errorMessage: 'Failed to load alerts.'));
    }
  }
}
