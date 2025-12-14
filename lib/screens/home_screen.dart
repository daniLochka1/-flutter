import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/sunrise_cubit.dart';
import '../cubit/sunrise_state.dart';
import '../models/sunrise_data.dart';
import '../models/history_record.dart';
import 'calc_screen.dart';
import 'profile_screen.dart';
import 'camera_screen.dart';
import '../cubit/history_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _latController = TextEditingController(text: '55.7558');
  final TextEditingController _lngController = TextEditingController(text: '37.6173');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Восход и закат'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.camera),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CameraScreen()),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _latController,
                    decoration: const InputDecoration(labelText: 'Широта'),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _lngController,
                    decoration: const InputDecoration(labelText: 'Долгота'),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final lat = double.tryParse(_latController.text) ?? 55.7558;
                final lng = double.tryParse(_lngController.text) ?? 37.6173;
                context.read<SunriseCubit>().fetchSunriseData(lat, lng);
              },
              child: const Text('Получить данные'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<SunriseCubit, SunriseState>(
                builder: (context, state) {
                  if (state is SunriseLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is SunriseLoaded) {
                    final data = state.data;
                    return _buildSunriseInfo(data, context);
                  } else if (state is SunriseError) {
                    return Center(child: Text('Ошибка: ${state.message}'));
                  }
                  return const Center(child: Text('Введите координаты'));
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CalcScreen()),
        ),
        child: const Icon(Icons.calculate),
      ),
    );
  }

  String _formatDuration(int? totalSeconds) {
  if (totalSeconds == null) return 'Нет данных';
  
  final duration = Duration(seconds: totalSeconds);
  final hours = duration.inHours;
  final minutes = duration.inMinutes.remainder(60);
  
  if (hours == 0) {
    return '$minutes минут';
  } else if (minutes == 0) {
    return '$hours часов';
  } else {
    return '$hours часов $minutes минут';
  }
}

  Widget _buildSunriseInfo(Sunrise data, BuildContext context) {
    return ListView(
      children: [
        ListTile(
          title: const Text('Восход (по Гринвичу)'),
          subtitle: Text(data.results?.sunrise ?? ''),
        ),
        ListTile(
          title: const Text('Закат (по Гринвичу)'),
          subtitle: Text(data.results?.sunset ?? ''),
        ),
        ListTile(
          title: const Text('Продолжительность дня'),
          subtitle: Text(_formatDuration(data.results?.dayLength)),
        ),
        ElevatedButton(
          onPressed: () {
            final record = HistoryRecord(
              date: DateTime.now(),
              latitude: double.tryParse(_latController.text) ?? 55.7558,
              longitude: double.tryParse(_lngController.text) ?? 37.6173,
              sunrise: data.results?.sunrise ?? '',
              sunset: data.results?.sunset ?? '',
              dayLength: data.results?.dayLength ?? 0,
            );
            context.read<HistoryCubit>().addRecord(record);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Данные сохранены в историю')),
            );
          },
          child: const Text('Сохранить в историю'),
        ),
      ],
    );
  }
}