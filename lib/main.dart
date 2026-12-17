import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: Home()));

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String name = '';
  String dob = '';
  String result = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Input')),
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
            ElevatedButton(
              onPressed: () {
                setState(() => result = 'Name: $name, DOB: $dob');
              },
              child: const Text('Show'),
            ),
            Text(result),
          ],
        ),
      ),
    );
  }
}