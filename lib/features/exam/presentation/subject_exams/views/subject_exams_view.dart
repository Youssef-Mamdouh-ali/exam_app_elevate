import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/router/app_routes.dart';
import 'package:exam_app_elevate/features/exam/data/models/start_exam_args.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/presentation/subject_exams/cubit/subject_exams_states.dart';
import 'package:exam_app_elevate/features/exam/presentation/subject_exams/widgets/exam_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../configure/di/di.dart';
import '../cubit/subject_exams_cubit.dart';
import '../cubit/subject_exams_events.dart';

class SubjectExamsView extends StatelessWidget {
  final SubjectEntity subject;

  const SubjectExamsView({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<SubjectExamsCubit>()..doEvent(GetExamsEvent(subject.id)),
      child: _SubjectExamsBody(subject: subject),
    );
  }
}

class _SubjectExamsBody extends StatelessWidget {
  final SubjectEntity subject;

  const _SubjectExamsBody({required this.subject});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back_ios, size: 20),
        ),
        title: Text(subject.name),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: BlocBuilder<SubjectExamsCubit, SubjectExamsState>(
            builder: (context, state) {
              final exams = state.examsState;

              if (exams.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (exams.errMsg != null) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(exams.errMsg!),
                      TextButton(
                        onPressed: () => context
                            .read<SubjectExamsCubit>()
                            .doEvent(GetExamsEvent(subject.id)),
                        child: const Text(AppStrings.retry),
                      ),
                    ],
                  ),
                );
              }

              final list = exams.data ?? [];
              if (list.isEmpty) {
                return const Center(child: Text(AppStrings.noExamsAvailable));
              }

              return ListView.separated(
                itemCount: list.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) => ExamCard(
                  exam: list[index],
                  onTap: () => context.push(
                    AppRoutes.startExam,
                    extra: StartExamArgs(exam: list[index], subjectName: subject.name),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
