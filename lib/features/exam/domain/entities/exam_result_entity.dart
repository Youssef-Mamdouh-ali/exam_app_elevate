import 'package:equatable/equatable.dart';

class ExamResult extends Equatable {
  final int correct;
  final int wrong;
  final int total;

  const ExamResult({
    required this.correct,
    required this.wrong,
    required this.total,
  });

  int get percentage => total == 0 ? 0 : (correct * 100 / total).round();

  @override
  List<Object?> get props => [correct, wrong, total];
}
