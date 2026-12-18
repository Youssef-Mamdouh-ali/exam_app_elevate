import 'package:exam_app_elevate/core/constants/app_colors.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';

import 'package:flutter/material.dart';

class ScoreActions extends StatelessWidget {
  final VoidCallback onShowResults;
  final VoidCallback onStartAgain;

  const ScoreActions({
    super.key,
    required this.onShowResults,
    required this.onStartAgain,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 48,
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.blueBase,
              shape: const StadiumBorder(),
            ),
            onPressed: onShowResults,
            child: const Text(AppStrings.showResults),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.blueBase,
              side: const BorderSide(color: AppColors.blueBase),
              shape: const StadiumBorder(),
            ),
            onPressed: onStartAgain,
            child: const Text(AppStrings.startAgain),
          ),
        ),
      ],
    );
  }
}
