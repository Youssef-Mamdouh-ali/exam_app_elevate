import 'package:exam_app_elevate/configure/di/di.dart';
import 'package:exam_app_elevate/core/constants/app_colors.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/router/app_routes.dart';
import 'package:exam_app_elevate/features/exam/presentation/explore/cubit/explore_cubit.dart';
import 'package:exam_app_elevate/features/exam/presentation/explore/cubit/explore_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/explore/cubit/explore_states.dart';
import 'package:exam_app_elevate/features/exam/presentation/explore/widgets/subject_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ExploreView extends StatelessWidget {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ExploreCubit>()..doEvent(GetSubjectsEvent()),
      child: const _ExploreBody(),
    );
  }
}

class _ExploreBody extends StatelessWidget {
  const _ExploreBody();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.survey,
                style: textTheme.titleLarge?.copyWith(
                  color: AppColors.blueBase,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                onChanged: (value) => context.read<ExploreCubit>().doEvent(
                  SearchSubjectsEvent(value),
                ),
                decoration: InputDecoration(
                  hintText: AppStrings.search,
                  prefixIcon: const Icon(Icons.search),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(color: AppColors.black40),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(color: AppColors.blueBase),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(AppStrings.browseBySubject, style: textTheme.titleLarge),
              const SizedBox(height: 16),
              Expanded(
                child: BlocBuilder<ExploreCubit, ExploreState>(
                  builder: (context, state) {
                    final subjects = state.subjectsState;

                    if (subjects.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (subjects.errMsg != null) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(subjects.errMsg!),
                            TextButton(
                              onPressed: () => context
                                  .read<ExploreCubit>()
                                  .doEvent(GetSubjectsEvent()),
                              child: const Text(AppStrings.retry),
                            ),
                          ],
                        ),
                      );
                    }

                    final filtered = state.filteredSubjects;
                    if (filtered.isEmpty) {
                      return const Center(
                        child: Text(AppStrings.noSubjectsFound),
                      );
                    }

                    return ListView.separated(
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) => SubjectCard(
                        subject: filtered[index],
                        onTap: () => context.push(
                          AppRoutes.subjectExams,
                          extra: filtered[index],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
