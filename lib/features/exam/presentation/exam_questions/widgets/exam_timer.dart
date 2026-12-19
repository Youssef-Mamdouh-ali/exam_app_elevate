import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_cubit.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_states.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/exam_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExamTimerAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ExamTimerAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return const ExamAppBar(timer: ExamTimerText());
  }
}

class ExamTimerText extends StatelessWidget {
  const ExamTimerText({super.key});

  static const _lowTimeSeconds = 180;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
      ExamQuestionsCubit,
      ExamQuestionsStates,
      ({int seconds, bool timeOut})
    >(
      selector: (s) => (seconds: s.remainingSeconds, timeOut: s.isTimeOut),
      builder: (context, v) {
        final minutes = (v.seconds ~/ 60).toString().padLeft(2, '0');
        final seconds = (v.seconds % 60).toString().padLeft(2, '0');
        final started = v.seconds > 0 || v.timeOut;
        final isLow = started && v.seconds <= _lowTimeSeconds;

        return Text(
          started ? '$minutes:$seconds' : '--:--',
          style: TextStyle(
            color: isLow ? Colors.red : null,
            fontWeight: FontWeight.w600,
          ),
        );
      },
    );
  }
}
