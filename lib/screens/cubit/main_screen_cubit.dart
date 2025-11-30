import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'main_screen_state.dart';
import '../../database/db_provider.dart';

class MainScreenCubit extends Cubit<MainScreenState> {
  MainScreenCubit() : super(MainScreenInputState(isAgreed: false)) {
    _loadFromSharedPreferences();
  }

  double? mass;
  double? radius;
  bool isAgreed = false;

  final DBProvider _dbProvider = DBProvider.db;

  void _loadFromSharedPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final savedMass = prefs.getDouble('mass');
    final savedRadius = prefs.getDouble('radius');
    final savedAgreed = prefs.getBool('isAgreed') ?? false;

    mass = savedMass;
    radius = savedRadius;
    isAgreed = savedAgreed;

    emit(MainScreenInputState(
      mass: mass,
      radius: radius,
      isAgreed: isAgreed,
    ));
  }

  void _saveToSharedPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    if (mass != null) {
      await prefs.setDouble('mass', mass!);
    }
    if (radius != null) {
      await prefs.setDouble('radius', radius!);
    }
    await prefs.setBool('isAgreed', isAgreed);
  }

  void updateMass(String value) {
    mass = double.tryParse(value);
    _saveToSharedPreferences();
    emit(MainScreenInputState(mass: mass, radius: radius, isAgreed: isAgreed));
  }

  void updateRadius(String value) {
    radius = double.tryParse(value);
    _saveToSharedPreferences();
    emit(MainScreenInputState(mass: mass, radius: radius, isAgreed: isAgreed));
  }

  void updateAgreement(bool value) {
    isAgreed = value;
    _saveToSharedPreferences();
    emit(MainScreenInputState(mass: mass, radius: radius, isAgreed: isAgreed));
  }

  void calculateGravity() {
    if (mass == null || radius == null || !isAgreed) return;

    const G = 6.67430e-11;
    final gravity = G * mass! / (radius! * radius!);
    
    _saveCalculationToDatabase(mass!, radius!, gravity);
    emit(MainScreenResultState(gravity));
  }

  void _saveCalculationToDatabase(double mass, double radius, double gravity) async {
    final now = DateTime.now().toIso8601String();
    await _dbProvider.addCalculation({
      'mass': mass,
      'radius': radius,
      'gravity': gravity,
      'date': now,
    });
  }

  void returnToInput() {
    emit(MainScreenInputState(mass: mass, radius: radius, isAgreed: isAgreed));
  }
}