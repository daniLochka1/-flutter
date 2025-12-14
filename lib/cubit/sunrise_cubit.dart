import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/sunrise_api.dart';
import 'sunrise_state.dart';

class SunriseCubit extends Cubit<SunriseState> {
  SunriseCubit() : super(SunriseInitial());

  Future<void> fetchSunriseData(double lat, double lng) async {
    emit(SunriseLoading());
    try {
      final data = await SunriseApi.getSunriseData(
        latitude: lat,
        longitude: lng,
      );
      emit(SunriseLoaded(data));
    } catch (e) {
      emit(SunriseError(e.toString()));
    }
  }
}