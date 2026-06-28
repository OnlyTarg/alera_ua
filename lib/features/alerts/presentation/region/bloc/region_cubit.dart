import 'package:alera_ua/features/alerts/domain/repository/alerts_repository.dart';
import 'package:alera_ua/features/alerts/presentation/region/bloc/region_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegionCubit extends Cubit<RegionState> {
  RegionCubit(this._alertsRepository) : super(RegionAlertsInitial());

  final AlertsRepository _alertsRepository;

  Future<void> getAlertByUid(int regionUid) async {
    emit(RegionAlertsLoading());

    try {
      final result = await _alertsRepository.getAlertByUid(regionUid);
      emit(RegionAlertsLoaded(regionUid: regionUid, hasAlertsInRegion: result));
    } catch (_) {
      emit(RegionAlertsError(errorMessage: 'Failed to load region alerts.'));
    }
  }
}
