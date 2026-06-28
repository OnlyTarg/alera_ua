import 'package:alera_ua/common/constants/app_durations.dart';
import 'package:alera_ua/common/theme/app_colors.dart';
import 'package:alera_ua/common/theme/app_paddings.dart';
import 'package:alera_ua/common/theme/app_spacing.dart';
import 'package:alera_ua/common/theme/text_styles.dart';
import 'package:alera_ua/common/widgets/circle_loader.dart';
import 'package:alera_ua/common/widgets/error_state_widget.dart';
import 'package:alera_ua/features/alerts/presentation/map/bloc/alerts_map_cubit.dart';
import 'package:alera_ua/features/alerts/presentation/map/bloc/alerts_map_state.dart';
import 'package:alera_ua/features/alerts/presentation/map/widgets/alerts_region_card.dart';
import 'package:alera_ua/features/alerts/presentation/map/widgets/ukraine_map.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.white.withValues(alpha: 0.4),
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
        child: SafeArea(
          child: BlocBuilder<AlertsMapCubit, AlertsMapState>(
            builder: (context, state) {
              return AnimatedSwitcher(
                duration: AppDurations.medium,
                child: switch (state) {
                  AlertsLoading() => Center(
                    key: ValueKey('loading'),
                    child: const CircleLoader(),
                  ),

                  AlertsError(:final errorMessage) => ErrorStateWidget(
                    key: const ValueKey('error'),
                    errorMessage: errorMessage,
                    onPressed: () {
                      context.read<AlertsMapCubit>().loadActiveAlerts();
                    },
                  ),

                  AlertsLoaded(:final activeAlerts) => Column(
                    key: const ValueKey('loaded'),
                    children: [
                      const SizedBox(height: AppSpacing.lg),
                      UkraineMap(activeAlerts: activeAlerts),
                      const SizedBox(height: AppSpacing.lg),
                      Expanded(
                        child: ListView.separated(
                          itemCount: activeAlerts.length,
                          padding: AppPaddings.horizontal16,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: AppSpacing.md),
                          itemBuilder: (_, index) =>
                              AlertsRegionCard(region: activeAlerts[index]),
                        ),
                      ),
                    ],
                  ),

                  AlertsInitial() => const SizedBox.shrink(
                    key: ValueKey('initial'),
                  ),
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
