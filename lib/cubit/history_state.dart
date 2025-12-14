import '../models/history_record.dart';

abstract class HistoryState {}

class HistoryInitial extends HistoryState {}

class HistoryLoaded extends HistoryState {
  final List<HistoryRecord> records;
  HistoryLoaded(this.records);
}