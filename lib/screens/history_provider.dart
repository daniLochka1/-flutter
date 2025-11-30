import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'history_screen.dart';
import 'history_cubit/history_cubit.dart';

class HistoryProvider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider<HistoryCubit>(
      create: (context) => HistoryCubit(),
      child: HistoryScreen(),
    );
  }
}