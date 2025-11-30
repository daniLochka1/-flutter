abstract class HistoryState {}

class HistoryLoading extends HistoryState {}

class HistoryLoaded extends HistoryState {
  final List<Map<String, dynamic>> calculations;

  HistoryLoaded(this.calculations);
}

class HistoryError extends HistoryState {
  final String message;

  HistoryError(this.message);
}