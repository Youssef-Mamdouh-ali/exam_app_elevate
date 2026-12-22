import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';

class StartExamArgs {
  final ExamEntity exam;
  final String subjectName;

  const StartExamArgs({required this.exam, required this.subjectName});
}