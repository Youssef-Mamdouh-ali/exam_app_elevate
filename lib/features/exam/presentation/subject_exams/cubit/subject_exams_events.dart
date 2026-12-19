sealed class SubjectExamsEvent {}

class GetExamsEvent extends SubjectExamsEvent {
  final String subjectId;
  GetExamsEvent(this.subjectId);
}
