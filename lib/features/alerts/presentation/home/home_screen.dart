import 'package:alera_ua/common/router/router_paths.dart';
import 'package:alera_ua/common/theme/app_colors.dart';
import 'package:alera_ua/common/theme/app_elevations.dart';
import 'package:alera_ua/common/theme/app_paddings.dart';
import 'package:alera_ua/common/theme/app_radius.dart';
import 'package:alera_ua/common/theme/app_spacing.dart';
import 'package:alera_ua/common/theme/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.gradientHomeBackgroundTopColor,
              AppColors.gradientHomeBackgroundBottomColor,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: AppPaddings.horizontal16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpacing.lg,
            children: [
              HomeButton(
                labelText: 'Alerts Map',
                buttonIcon: Icon(Icons.map_outlined),
                onPressed: () => context.goNamed(RouterPaths.map),
              ),
              HomeButton(
                labelText: 'Region Alerts',
                buttonIcon: Icon(Icons.location_city),
                onPressed: () => context.goNamed(RouterPaths.region),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeButton extends StatelessWidget {
  const HomeButton({
    required this.onPressed,
    required this.buttonIcon,
    required this.labelText,
    super.key,
  });
  final String labelText;
  final Icon buttonIcon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.buttonHomeBackgroundColor,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.radiusSm),
        padding: AppPaddings.vertical16,
        elevation: AppElevations.md,
        iconColor: AppColors.buttonIconColor,
      ),
      icon: buttonIcon,
      label: Text(labelText, style: TextStyles.buttonLabel),
    );
  }
}
