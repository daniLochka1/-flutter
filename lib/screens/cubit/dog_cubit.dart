import 'package:flutter_bloc/flutter_bloc.dart';
import 'dog_state.dart';
import '../../requests/dog_api.dart';
import '../../models/dog.dart';

class DogCubit extends Cubit<DogState> {
  DogCubit() : super(DogLoadingState()) {
    loadRandomDog();
  }

  Future<void> loadRandomDog() async {
    emit(DogLoadingState());
    try {
      Dog dog = await DogApi.fetchRandomDog();
      emit(DogLoadedState(dog: dog));
    } catch (e) {
      emit(DogErrorState(errorMessage: e.toString()));
    }
  }
}