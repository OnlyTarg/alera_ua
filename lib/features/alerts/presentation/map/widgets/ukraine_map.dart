import 'package:alera_ua/common/constants/region_overlays.dart';
import 'package:alera_ua/features/alerts/domain/entity/active_alert_entity.dart';
import 'package:flutter/material.dart';

class UkraineMap extends StatelessWidget {
  const UkraineMap({required this.activeAlerts, super.key});

  final List<AlertEntity> activeAlerts;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Image.asset('assets/images/1Map.png'),
        for (final alert in activeAlerts)
          if (RegionOverlays.overlays[alert.locationOblast]
              case final imagePath?)
            Image.asset(imagePath),
      ],
    );
  }
}
