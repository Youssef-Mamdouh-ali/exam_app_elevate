sealed class ExploreEvent {}

class GetSubjectsEvent extends ExploreEvent {}

class SearchSubjectsEvent extends ExploreEvent {
  final String query;
  SearchSubjectsEvent(this.query);
}
