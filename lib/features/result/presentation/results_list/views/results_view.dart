import 'package:exam_app_elevate/configure/di/di.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/router/app_routes.dart';
import 'package:exam_app_elevate/features/result/presentation/results_list/cubit/results_cubit.dart';
import 'package:exam_app_elevate/features/result/presentation/results_list/cubit/results_events.dart';
import 'package:exam_app_elevate/features/result/presentation/results_list/cubit/results_state.dart';
import 'package:exam_app_elevate/features/result/presentation/results_list/widgets/result_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ResultsView extends StatelessWidget {
  const ResultsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ResultsCubit>()..doEvent(LoadResultsEvent()),
      child: const _ResultsBody(),
    );
  }
}

class _ResultsBody extends StatelessWidget {
  const _ResultsBody();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.results)),
      body: SafeArea(
        child: BlocBuilder<ResultsCubit, ResultsState>(
          builder: (context, state) {
            final attempts = state.attemptsState;

            if (attempts.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (attempts.errMsg != null) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(attempts.errMsg!),
                    TextButton(
                      onPressed: () => context.read<ResultsCubit>().doEvent(
                        LoadResultsEvent(),
                      ),
                      child: const Text(AppStrings.retry),
                    ),
                  ],
                ),
              );
            }

            final groups = state.groupedBySubject;
            if (groups.isEmpty) {
              return const Center(child: Text(AppStrings.noResultsYet));
            }

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final entry in groups.entries) ...[
                  Text(entry.key, style: textTheme.titleLarge),
                  const SizedBox(height: 12),
                  for (final attempt in entry.value) ...[
                    ResultCard(
                      attempt: attempt,
                      onTap: () => context.push(
                        AppRoutes.answers,
                        extra: attempt.examId,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  const SizedBox(height: 16),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
