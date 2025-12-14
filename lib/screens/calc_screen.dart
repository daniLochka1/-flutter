import 'package:flutter/material.dart';
import '../cubit/history_cubit.dart';
import '../cubit/history_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CalcScreen extends StatelessWidget {
  const CalcScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('История запросов')),
      body: BlocBuilder<HistoryCubit, HistoryState>(
        builder: (context, state) {
          if (state is HistoryLoaded) {
            final records = state.records.reversed.toList();
            if (records.isEmpty) {
              return const Center(child: Text('История пуста'));
            }
            return ListView.builder(
              itemCount: records.length,
              itemBuilder: (context, index) {
                final record = records[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text('${record.latitude}, ${record.longitude}'),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Восход: ${record.sunrise}'),
                        Text('Закат: ${record.sunset}'),
                        Text('Длина дня: ${record.dayLength} сек'),
                        Text('Дата: ${record.date.toString().substring(0, 16)}'),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                      },
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<HistoryCubit>().clearHistory(),
        child: const Icon(Icons.delete_forever),
      ),
    );
  }
}