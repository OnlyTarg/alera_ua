import 'package:alera_ua/common/constants/app_durations.dart';
import 'package:alera_ua/common/extensions/region_state_extensions.dart';
import 'package:alera_ua/common/theme/app_paddings.dart';
import 'package:alera_ua/common/theme/app_sizes.dart';
import 'package:alera_ua/common/theme/text_styles.dart';
import 'package:alera_ua/features/alerts/presentation/region/bloc/region_cubit.dart';
import 'package:alera_ua/features/alerts/presentation/region/bloc/region_state.dart';
import 'package:alera_ua/features/alerts/presentation/region/widgets/region_dropdown.dart';
import 'package:alera_ua/features/alerts/presentation/region/widgets/region_status_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegionScreen extends StatefulWidget {
  const RegionScreen({super.key});

  @override
  State<RegionScreen> createState() => _RegionScreenState();
}

class _RegionScreenState extends State<RegionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.white.withValues(alpha: 0.4),
        title: Text('Region Alerts', style: TextStyles.screenTitle),
        actions: [
          BlocSelector<RegionCubit, RegionState, int?>(
            selector: (state) =>
                state is RegionAlertsLoaded ? state.regionUid : null,
            builder: (context, regionUid) {
              return IconButton(
                onPressed: regionUid == null
                    ? null
                    : () =>
                          context.read<RegionCubit>().getAlertByUid(regionUid),
                icon: const Icon(Icons.restart_alt),
              );
            },
          ),
        ],
      ),
      body: BlocSelector<RegionCubit, RegionState, List<Color>>(
        selector: (state) => state.gradient,
        builder: (context, gradient) {
          return AnimatedContainer(
            duration: AppDurations.medium,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradient,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              child: Stack(
                children: [
                  Container(
                    alignment: Alignment.center,
                    margin: AppPaddings.horizontal16,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: AppSizes.imageMaxSize,
                        maxHeight: AppSizes.imageMinSize,
                      ),
                      child: BlocBuilder<RegionCubit, RegionState>(
                        builder: (context, state) {
                          return RegionStatusWidget(
                            state: state,
                            onPressed: state is RegionAlertsLoaded
                                ? () => context
                                      .read<RegionCubit>()
                                      .getAlertByUid(state.regionUid)
                                : null,
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: AppPaddings.dropMenuPadding,
                    child: RegionDropdown(
                      onSelected: (region) {
                        context.read<RegionCubit>().getAlertByUid(region.uid);
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
