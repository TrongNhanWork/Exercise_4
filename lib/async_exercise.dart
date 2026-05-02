import 'package:flutter/material.dart';

class AsyncExercise extends StatefulWidget {
  const AsyncExercise({super.key});

  @override
  State<AsyncExercise> createState() => _AsyncExerciseState();
}

class _AsyncExerciseState extends State<AsyncExercise> {
  String _status = 'Idle';
  bool _isLoading = false;

  Future<void> _loadUser() async {
    setState(() {
      _status = 'Loading user...';
      _isLoading = true;
    });

    // Wait for 3 seconds
    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      _status = 'User loaded successfully!';
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Async Programming'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoading) const CircularProgressIndicator(),
            const SizedBox(height: 20),
            Text(
              _status, 
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _isLoading ? null : _loadUser, 
              child: const Text('Load User'),
            ),
          ],
        ),
      ),
    );
  }
}
