import 'package:flutter/material.dart';
import 'list_view_exercise.dart';
import 'grid_view_exercise.dart';
import 'shared_preferences_exercise.dart';
import 'async_exercise.dart';
import 'isolate_challenge1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Exercises',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Exercises'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ListViewExercise())),
            child: const Text('1. List View Exercise'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GridViewExercise())),
            child: const Text('2. Grid View Exercise'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SharedPreferencesExercise())),
            child: const Text('3. Shared Preferences Exercise'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AsyncExercise())),
            child: const Text('4. Asynchronous Programming Exercise'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const IsolateChallenge1())),
            child: const Text('5. Isolate Exercise (Challenge 1)'),
          ),
          const SizedBox(height: 20),
          const Text('Note: Isolate Challenge 2 is a console app located at bin/isolate_challenge2.dart',
            style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)),
        ],
      ),
    );
  }
}
