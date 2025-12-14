import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('О разработчике')),
      body: const Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Комогорцев Даниил Александрович',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('Группа: ИСТУ-22-1'),
            SizedBox(height: 10),
            Text('Email: daniil.com@outlook.com'),
            SizedBox(height: 10),
            Text('GitHub: github.com/daniLochka1'),
            SizedBox(height: 20),
            Text(
              'Описание проекта:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('Приложение для определения времени восхода и заката солнца с расчетом продолжительности дня. Всё время указано по UTC 0!'),
          ],
        ),
      ),
    );
  }
}