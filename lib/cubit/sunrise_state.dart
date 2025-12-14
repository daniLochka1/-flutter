import '../models/sunrise_data.dart';

abstract class SunriseState {}

class SunriseInitial extends SunriseState {}

class SunriseLoading extends SunriseState {}

class SunriseLoaded extends SunriseState {
  final Sunrise data;
  SunriseLoaded(this.data);
}

class SunriseError extends SunriseState {
  final String message;
  SunriseError(this.message);
}