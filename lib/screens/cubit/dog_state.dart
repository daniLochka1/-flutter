import '../../models/dog.dart';

abstract class DogState {}

class DogLoadingState extends DogState {}

class DogLoadedState extends DogState {
  final Dog dog;
  DogLoadedState({required this.dog});
}

class DogErrorState extends DogState {
  final String errorMessage;
  DogErrorState({required this.errorMessage});
}