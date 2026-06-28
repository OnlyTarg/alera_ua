import 'package:alera_ua/common/extensions/date_extensions.dart';
import 'package:alera_ua/common/theme/app_colors.dart';
import 'package:alera_ua/common/theme/app_paddings.dart';
import 'package:alera_ua/common/theme/app_radius.dart';
import 'package:alera_ua/common/theme/app_spacing.dart';
import 'package:alera_ua/common/theme/text_styles.dart';
import 'package:alera_ua/features/alerts/domain/entity/active_alert_entity.dart';
import 'package:flutter/material.dart';

class AlertsRegionCard extends StatelessWidget {
  const AlertsRegionCard({required this.region, super.key});

  final AlertEntity region;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all12,
      decoration: BoxDecoration(
        color: AppColors.regionCardColor,
        borderRadius: AppRadius.radiusSm,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 8,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_rounded, color: AppColors.regionIconColor),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(region.locationTitle ?? '', style: TextStyles.regionTitle),
                Text(
                  region.startedAt?.toAlertDate() ?? '',
                  style: TextStyles.regionSubtitle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
