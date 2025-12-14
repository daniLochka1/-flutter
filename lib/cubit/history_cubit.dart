import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/hive_service.dart';
import 'history_state.dart';
import '../models/history_record.dart';

class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit() : super(HistoryInitial()) {
    loadHistory();
  }

  void loadHistory() {
    final records = HiveService.getAllRecords();
    emit(HistoryLoaded(records));
  }

  void addRecord(HistoryRecord record) {
    HiveService.addRecord(record);
    loadHistory();
  }

  void clearHistory() {
    HiveService.clearHistory();
    emit(HistoryLoaded([]));
  }
}