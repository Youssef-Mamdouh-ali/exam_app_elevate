import 'package:exam_app_elevate/core/constants/app_strings/app_keys.dart';
import 'package:exam_app_elevate/features/result/data/models/exam_attempt_model.dart';
import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';

@module
abstract class HiveModule {
  @lazySingleton
  Box<ExamAttemptModel> get attemptsBox =>
      Hive.box<ExamAttemptModel>(AppKeys.attemptsBox);
}
