import 'package:flutter/material.dart';
import 'screens/dog_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Комогорцев Даниил Александрович',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const DogProvider(),
      debugShowCheckedModeBanner: false,
    );
  }
}