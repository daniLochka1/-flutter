import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dog_screen.dart';
import './cubit/dog_cubit.dart';

class DogProvider extends StatelessWidget {
  const DogProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DogCubit(),
      child: const DogScreen(),
    );
  }
}