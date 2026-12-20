import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';

class ExamQuestionsArgs {
  final ExamEntity exam;
  final String subjectName;

  const ExamQuestionsArgs({required this.exam, required this.subjectName});
}