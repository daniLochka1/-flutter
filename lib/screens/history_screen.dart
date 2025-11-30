import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'history_cubit/history_cubit.dart';
import 'history_cubit/history_state.dart';

class HistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('История расчетов'),
        backgroundColor: Colors.blue,
      ),
      body: BlocBuilder<HistoryCubit, HistoryState>(
        builder: (context, state) {
          if (state is HistoryLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is HistoryLoaded) {
            final calculations = state.calculations;
            return ListView.builder(
              itemCount: calculations.length,
              itemBuilder: (context, index) {
                final calc = calculations[index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    title: Text('Масса: ${calc['mass']} кг'),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Радиус: ${calc['radius']} м'),
                        Text('Гравитация: ${calc['gravity']?.toStringAsFixed(10)} м/с²'),
                        Text('Дата: ${_formatDate(calc['date'])}'),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (state is HistoryError) {
            return Center(child: Text('Ошибка загрузки: ${state.message}'));
          } else {
            return Center(child: Text('Нет данных'));
          }
        },
      ),
    );
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return 'Неизвестно';
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}.${date.month}.${date.year}';
    } catch (e) {
      return dateString;
    }
  }
}