sealed class AnswersEvent {}

class LoadAnswersEvent extends AnswersEvent {
  final String attemptId;
  LoadAnswersEvent(this.attemptId);
}