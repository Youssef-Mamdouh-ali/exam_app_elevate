import 'package:equatable/equatable.dart';

class AttemptAnswerEntity extends Equatable {
  final String key;
  final String text;

  const AttemptAnswerEntity({required this.key, required this.text});

  @override
  List<Object?> get props => [key, text];
}
