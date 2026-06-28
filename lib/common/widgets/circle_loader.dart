import 'package:alera_ua/common/theme/app_sizes.dart';
import 'package:flutter/material.dart';

class CircleLoader extends StatelessWidget {
  const CircleLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSizes.loaderSize,
      height: AppSizes.loaderSize,
      child: CircularProgressIndicator(
        strokeWidth: 5,
        color: Colors.white,
        backgroundColor: Colors.white.withValues(alpha: 0.2),
      ),
    );
  }
}
