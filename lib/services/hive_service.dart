import 'package:hive_flutter/hive_flutter.dart';
import '../models/history_record.dart';

class HiveService {
  static late Box<HistoryRecord> _historyBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(HistoryRecordAdapter());
    _historyBox = await Hive.openBox<HistoryRecord>('history_box');
  }

  static void addRecord(HistoryRecord record) {
    _historyBox.add(record);
  }

  static List<HistoryRecord> getAllRecords() {
    return _historyBox.values.toList();
  }

  static void clearHistory() {
    _historyBox.clear();
  }
}