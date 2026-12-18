import 'package:exam_app_elevate/core/constants/app_colors.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';

import 'package:flutter/material.dart';

import 'score_legend_item.dart';

class ScoreLegend extends StatelessWidget {
  final int correct;
  final int incorrect;

  const ScoreLegend({
    super.key,
    required this.correct,
    required this.incorrect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScoreLegendItem(
          label: AppStrings.correct,
          count: correct,
          color: AppColors.blueBase,
        ),
        const SizedBox(height: 8),
        ScoreLegendItem(
          label: AppStrings.incorrect,
          count: incorrect,
          color: AppColors.error,
        ),
      ],
    );
  }
}
