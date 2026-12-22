import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/router/app_routes.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_score/models/exam_score_args.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/score_actions.dart';
import '../widgets/score_chart.dart';
import '../widgets/score_legend.dart';

class ExamScoreView extends StatelessWidget {
  final ExamScoreArgs args;

  const ExamScoreView({super.key, required this.args});

  void _onShowResults(BuildContext context) {
    context.push(AppRoutes.answers, extra: args.examArgs.exam.id);
  }

  void _onStartAgain(BuildContext context) {
    context.pushReplacement(AppRoutes.exam, extra: args.examArgs);
  }

  @override
  Widget build(BuildContext context) {
    final score = args.score;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.examScore),
        centerTitle: false,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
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
                onShowResults: () => _onShowResults(context),
                onStartAgain: () => _onStartAgain(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
