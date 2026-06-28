import 'dart:ui';

import 'package:alera_ua/common/theme/app_colors.dart';
import 'package:alera_ua/features/alerts/presentation/region/bloc/region_state.dart';

extension RegionStateUI on RegionState {
  List<Color> get gradient => switch (this) {
    RegionAlertsLoaded(hasAlertsInRegion: true) => const [
      AppColors.alertGradientMapBackgroundTopColor,
      AppColors.alertGradientMapBackgroundBottomColor,
    ],
    RegionAlertsLoaded() => const [
      AppColors.safeGradientMapBackgroundTopColor,
      AppColors.safeGradientMapBackgroundBottomColor,
    ],
    _ => const [
      AppColors.gradientMapBackgroundTopColor,
      AppColors.gradientMapBackgroundBottomColor,
    ],
  };

  String get imagePath => switch (this) {
    RegionAlertsLoaded(hasAlertsInRegion: true) =>
      'assets/illustrations/alarm.png',

    RegionAlertsLoaded() => 'assets/illustrations/done.png',

    _ => 'assets/illustrations/city.png',
  };

  String get title => switch (this) {
    RegionAlertsLoaded(hasAlertsInRegion: true) =>
      'Повітряна тривога!\nБудь ласка, пройдіть до укриття',

    RegionAlertsLoaded() => 'Немає тривоги',

    _ => '',
  };
}
