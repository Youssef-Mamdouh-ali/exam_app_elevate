import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';
import 'package:flutter/material.dart';

import '../widgets/score_actions.dart';
import '../widgets/score_chart.dart';
import '../widgets/score_legend.dart';

class ExamScoreView extends StatelessWidget {
  final ExamResult score;
  final VoidCallback onShowResults;
  final VoidCallback onStartAgain;

  const ExamScoreView({
    super.key,
    required this.score,
    required this.onShowResults,
    required this.onStartAgain,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.examScore),
        centerTitle: false,
        leading:IconButton(
            onPressed: ()=>Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new_rounded)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.yourScore,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  ScoreChart(correct: score.correct, total: score.total),
                  const SizedBox(width: 32),
                  Expanded(
                    child: ScoreLegend(
                      correct: score.correct,
                      incorrect: score.wrong,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 48),
              ScoreActions(
                onShowResults: onShowResults,
                onStartAgain: onStartAgain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}