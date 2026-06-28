import 'package:alera_ua/common/constants/app_durations.dart';
import 'package:alera_ua/common/extensions/region_state_extensions.dart';
import 'package:alera_ua/common/theme/app_spacing.dart';
import 'package:alera_ua/common/theme/text_styles.dart';
import 'package:alera_ua/common/widgets/circle_loader.dart';
import 'package:alera_ua/common/widgets/error_state_widget.dart';
import 'package:alera_ua/features/alerts/presentation/region/bloc/region_state.dart';
import 'package:flutter/material.dart';

class RegionStatusWidget extends StatelessWidget {
  const RegionStatusWidget({required this.state, this.onPressed, super.key});

  final RegionState state;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: AppDurations.medium,
      child: switch (state) {
        RegionAlertsLoading() => CircleLoader(),
        RegionAlertsLoaded() => _buildStatus(),
        RegionAlertsError(:final errorMessage) => ErrorStateWidget(
          key: const ValueKey('error'),
          errorMessage: errorMessage,
          onPressed: onPressed,
        ),
        RegionAlertsInitial() => Image.asset(
          'assets/illustrations/city.png',
          key: const ValueKey('initial'),
        ),
      },
    );
  }

  Widget _buildStatus() {
    return Column(
      key: const ValueKey('loaded'),
      mainAxisSize: MainAxisSize.min,
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.8, end: 1.0),
          duration: AppDurations.medium,
          builder: (_, value, child) {
            return Transform.scale(scale: value, child: child);
          },
          child: Image.asset(state.imagePath),
        ),
        const SizedBox(height: AppSpacing.xl),
        AnimatedOpacity(
          duration: AppDurations.medium,
          opacity: 1,
          child: Text(
            state.title,
            textAlign: TextAlign.center,
            style: TextStyles.alertTitle,
          ),
        ),
      ],
    );
  }
}
