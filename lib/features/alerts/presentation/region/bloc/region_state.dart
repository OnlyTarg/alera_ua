sealed class RegionState {}

class RegionAlertsInitial extends RegionState {}

class RegionAlertsLoading extends RegionState {}

class RegionAlertsLoaded extends RegionState {
  RegionAlertsLoaded({
    required this.regionUid,
    required this.hasAlertsInRegion,
  });

  final bool hasAlertsInRegion;
  final int regionUid;
}

class RegionAlertsError extends RegionState {
  RegionAlertsError({required this.errorMessage});

  final String errorMessage;
}
