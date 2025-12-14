import 'package:hive/hive.dart';

part 'history_record.g.dart';

@HiveType(typeId: 0)
class HistoryRecord {
  @HiveField(0)
  final DateTime date;

  @HiveField(1)
  final double latitude;

  @HiveField(2)
  final double longitude;

  @HiveField(3)
  final String sunrise;

  @HiveField(4)
  final String sunset;

  @HiveField(5)
  final int dayLength;

  HistoryRecord({
    required this.date,
    required this.latitude,
    required this.longitude,
    required this.sunrise,
    required this.sunset,
    required this.dayLength,
  });
}