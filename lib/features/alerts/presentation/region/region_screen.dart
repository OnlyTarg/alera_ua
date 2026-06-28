import 'package:alera_ua/common/constants/region_uid.dart';
import 'package:alera_ua/common/theme/app_colors.dart';
import 'package:alera_ua/common/theme/app_paddings.dart';
import 'package:alera_ua/common/theme/text_styles.dart';
import 'package:alera_ua/features/alerts/presentation/region/bloc/region_cubit.dart';
import 'package:alera_ua/features/alerts/presentation/region/bloc/region_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegionScreen extends StatefulWidget {
  const RegionScreen({super.key});

  @override
  State<RegionScreen> createState() => _RegionScreenState();
}

class _RegionScreenState extends State<RegionScreen> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();

    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fillColor = _isFocused
        ? Colors.white.withValues(alpha: 0.6)
        : Colors.white;

    return BlocBuilder<RegionCubit, RegionState>(
      builder: (context, state) {
        final gradient = switch (state) {
          RegionAlertsLoaded() when state.hasAlertsInRegion => const [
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

        return Scaffold(
          extendBodyBehindAppBar: true,
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.white.withValues(alpha: 0.4),
            title: Text('Region Alerts', style: TextStyles.screenTitle),
            actions: [
              IconButton(
                onPressed: () {
                  if (state is RegionAlertsLoaded) {
                    context.read<RegionCubit>().getAlertByUid(state.regionUid);
                  }
                },
                icon: const Icon(Icons.restart_alt),
              ),
            ],
          ),
          body: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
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
                        maxWidth: 360,
                        maxHeight: 300,
                      ),
                      child: _buildCenterWidget(state),
                    ),
                  ),
                  Padding(
                    padding: AppPaddings.dropMenuPadding,
                    child: DropdownMenu(
                      focusNode: _focusNode,
                      onSelected: (value) {
                        if (value == null) return;
                        context.read<RegionCubit>().getAlertByUid(value.uid);
                      },
                      width: MediaQuery.of(context).size.width - 24,
                      hintText: 'Оберіть місто або регіон',
                      leadingIcon: const Icon(
                        Icons.search,
                        color: AppColors.searchIconColor,
                      ),
                      textStyle: TextStyles.searchHint,
                      inputDecorationTheme: InputDecorationTheme(
                        filled: true,
                        fillColor: fillColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: fillColor),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: fillColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: fillColor),
                        ),
                        hintStyle: TextStyles.searchHint,
                      ),
                      menuStyle: MenuStyle(
                        backgroundColor: const WidgetStatePropertyAll(
                          Colors.white,
                        ),
                        surfaceTintColor: const WidgetStatePropertyAll(
                          Colors.transparent,
                        ),
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        elevation: const WidgetStatePropertyAll(8),
                        maximumSize: const WidgetStatePropertyAll(
                          Size(double.infinity, 300),
                        ),
                      ),
                      dropdownMenuEntries: Region.values
                          .map(
                            (region) => DropdownMenuEntry<Region>(
                              value: region,
                              label: region.label,
                              labelWidget: Text(
                                region.label,
                                style: TextStyles.searchItemsHint,
                              ),
                              style: ButtonStyle(
                                visualDensity: const VisualDensity(
                                  vertical: -4,
                                ),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                padding: const WidgetStatePropertyAll(
                                  AppPaddings.horizontal12,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCenterWidget(RegionState state) {
    if (state is RegionAlertsLoading) {
      return SizedBox(
        width: 65,
        height: 64,
        child: CircularProgressIndicator(
          strokeWidth: 5,
          color: Colors.white,
          backgroundColor: Colors.white.withValues(alpha: 0.2),
        ),
      );
    }

    if (state is RegionAlertsLoaded) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            state.hasAlertsInRegion
                ? 'assets/illustrations/alarm.png'
                : 'assets/illustrations/done.png',
          ),
          const SizedBox(height: 24),
          Text(
            state.hasAlertsInRegion
                ? 'Повітряна тривога!\nБудь ласка, пройдіть до укриття'
                : 'Немає тривоги',
            textAlign: TextAlign.center,
            style: TextStyles.alertTitle,
          ),
        ],
      );
    }
    return Image.asset('assets/illustrations/city.png');
  }
}
