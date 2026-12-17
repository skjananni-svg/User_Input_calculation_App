import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Age Calculator',
      home: const Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String name = '';
  String dob = '';
  String result = '';

  String calculateAge() {
    if (name.trim().isEmpty) return 'Enter your name';

    final parts = dob.trim().split('/');
    if (parts.length != 3) return 'Enter DOB as DD/MM/YYYY';

    final day = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final year = int.tryParse(parts[2]);
    if (day == null || month == null || year == null) {
      return 'Use numbers only';
    }

    final today = DateTime.now();
    final birth = DateTime(year, month, day);

    // DateTime turns 31/02 into a March date, so check nothing changed
    if (year < 1900 ||
        birth.day != day ||
        birth.month != month ||
        birth.isAfter(today)) {
      return 'Enter a valid date';
    }

    // Subtract 1 if the birthday has not come yet this year
    int age = today.year - year;
    if (today.month < month || (today.month == month && today.day < day)) {
      age--;
    }

    // dart:math: max() keeps the age from going below 0
    age = max(0, age);

    return 'Name: ${name.trim()}\nDOB: ${dob.trim()}\nAge: $age years';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Age Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Name'),
              onChanged: (value) => name = value,
            ),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Date of Birth',
                hintText: 'DD/MM/YYYY',
              ),
              keyboardType: TextInputType.datetime,
              onChanged: (value) => dob = value,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => setState(() => result = calculateAge()),
              child: const Text('Calculate Age'),
            ),
            const SizedBox(height: 16),
            Text(result, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}