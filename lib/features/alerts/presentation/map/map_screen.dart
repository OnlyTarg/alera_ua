import 'package:alera_ua/common/constants/region_overlays.dart';
import 'package:alera_ua/common/extensions/date_extensions.dart';
import 'package:alera_ua/common/theme/app_colors.dart';
import 'package:alera_ua/common/theme/app_paddings.dart';
import 'package:alera_ua/common/theme/app_radius.dart';
import 'package:alera_ua/common/theme/app_spacing.dart';
import 'package:alera_ua/common/theme/text_styles.dart';
import 'package:alera_ua/features/alerts/presentation/map/bloc/alerts_map_cubit.dart';
import 'package:alera_ua/features/alerts/presentation/map/bloc/alerts_map_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: AppColors.appBarInitColor,
        title: Text('Alerts Map', style: TextStyles.screenTitle),
        actions: [
          IconButton(
            onPressed: () {
              context.read<AlertsMapCubit>().loadActiveAlerts();
            },
            icon: const Icon(Icons.restart_alt),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.gradientMapBackgroundTopColor,
              AppColors.gradientMapBackgroundBottomColor,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: BlocBuilder<AlertsMapCubit, AlertsMapState>(
          builder: (context, state) {
            if (state is AlertsLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is AlertsError) {
              return Center(
                child: Text(state.errorMessage, style: TextStyles.screenTitle),
              );
            }
            if (state is AlertsLoaded) {
              return Column(
                children: [
                  SizedBox(height: AppSpacing.lg),
                  Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Image.asset('assets/images/1Map.png'),
                      ...state.activeAlerts.map((alert) {
                        final imagePath =
                            RegionOverlays.overlays[alert.locationOblast];
                        if (imagePath == null) {
                          return const SizedBox();
                        }
                        return Image.asset(imagePath);
                      }),
                    ],
                  ),
                  SizedBox(height: AppSpacing.lg),
                  Expanded(
                    child: ListView.separated(
                      itemCount: state.activeAlerts.length,
                      padding: AppPaddings.horizontal16,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        final region = state.activeAlerts[index];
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
                              const Icon(
                                Icons.warning_rounded,
                                color: AppColors.regionIconColor,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      region.locationTitle ?? '',
                                      style: TextStyles.regionTitle,
                                    ),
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
                      },
                    ),
                  ),
                ],
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
