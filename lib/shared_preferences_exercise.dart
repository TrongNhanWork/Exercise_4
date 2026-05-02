import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesExercise extends StatefulWidget {
  const SharedPreferencesExercise({super.key});

  @override
  State<SharedPreferencesExercise> createState() => _SharedPreferencesExerciseState();
}

class _SharedPreferencesExerciseState extends State<SharedPreferencesExercise> {
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _emailController = TextEditingController();

  String _savedName = '';
  String _savedAge = '';
  String _savedEmail = '';
  String _savedTimestamp = '';

  @override
  void initState() {
    super.initState();
    // Initially load data when screen is opened
    _loadData();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Store values
    await prefs.setString('name', _nameController.text);
    await prefs.setString('age', _ageController.text);
    await prefs.setString('email', _emailController.text);
    
    // Save current timestamp
    final timestamp = DateTime.now().toString();
    await prefs.setString('timestamp', timestamp);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Data Saved!')));
      // Clear fields after saving
      _nameController.clear();
      _ageController.clear();
      _emailController.clear();
      _loadData(); // Update displayed data
    }
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedName = prefs.getString('name') ?? 'No name available';
      _savedAge = prefs.getString('age') ?? 'No age available';
      _savedEmail = prefs.getString('email') ?? 'No email available';
      _savedTimestamp = prefs.getString('timestamp') ?? 'No timestamp available';
    });
  }

  Future<void> _clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    setState(() {
      _savedName = 'No name available';
      _savedAge = 'No age available';
      _savedEmail = 'No email available';
      _savedTimestamp = 'No timestamp available';
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Data Cleared!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shared Preferences'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameController, 
              decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _ageController, 
              decoration: const InputDecoration(labelText: 'Age', border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _emailController, 
              decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _saveData, child: const Text('Save Data')),
                ElevatedButton(onPressed: _loadData, child: const Text('Show Data')),
                ElevatedButton(onPressed: _clearData, child: const Text('Clear Data')),
              ],
            ),
            const SizedBox(height: 30),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Saved Information', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const Divider(),
                    Text('Name: $_savedName', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 5),
                    Text('Age: $_savedAge', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 5),
                    Text('Email: $_savedEmail', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 5),
                    Text('Last Saved: $_savedTimestamp', style: const TextStyle(fontSize: 14, color: Colors.grey)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
