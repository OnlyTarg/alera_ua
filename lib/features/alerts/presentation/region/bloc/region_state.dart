import 'package:equatable/equatable.dart';

sealed class RegionState extends Equatable {
  const RegionState();

  @override
  List<Object?> get props => [];
}

class RegionAlertsInitial extends RegionState {
  const RegionAlertsInitial();
}

class RegionAlertsLoading extends RegionState {
  const RegionAlertsLoading();
}

class RegionAlertsLoaded extends RegionState {
  const RegionAlertsLoaded({
    required this.regionUid,
    required this.hasAlertsInRegion,
  });

  final bool hasAlertsInRegion;
  final int regionUid;

  @override
  List<Object?> get props => [regionUid, hasAlertsInRegion];
}

class RegionAlertsError extends RegionState {
  const RegionAlertsError({required this.errorMessage});

  final String errorMessage;

  @override
  List<Object?> get props => [errorMessage];
}
