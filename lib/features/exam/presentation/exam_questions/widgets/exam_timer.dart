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
    return BlocSelector<ExamQuestionsCubit, ExamQuestionsStates, ({int seconds, bool timeOut})>(
      selector: (s) => (seconds: s.remainingSeconds, timeOut: s.isTimeOut),
      builder: (_, v) {
        final m = (v.seconds ~/ 60).toString().padLeft(2, '0');
        final s = (v.seconds % 60).toString().padLeft(2, '0');
        final started = v.seconds > 0 || v.timeOut;
        return ExamAppBar(
          time: started ? '$m:$s' : '--:--',
          isLow: started && v.seconds <= 180,
        );
      },
    );
  }
}