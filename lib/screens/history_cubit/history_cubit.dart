import 'package:flutter_bloc/flutter_bloc.dart';
import 'history_state.dart';
import '../../database/db_provider.dart';

class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit() : super(HistoryLoading()) {
    loadHistory();
  }

  final DBProvider _dbProvider = DBProvider.db;

  void loadHistory() async {
    try {
      emit(HistoryLoading());
      final calculations = await _dbProvider.getAllCalculations();
      emit(HistoryLoaded(calculations.reversed.toList()));
    } catch (e) {
      emit(HistoryError(e.toString()));
    }
  }
}