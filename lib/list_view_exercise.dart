import 'package:flutter/material.dart';

class ListViewExercise extends StatelessWidget {
  const ListViewExercise({super.key});

  @override
  Widget build(BuildContext context) {
    // Generate a list of 20 contacts
    final List<String> contacts = List.generate(20, (index) => 'Contact ${index + 1}');

    return Scaffold(
      appBar: AppBar(
        title: const Text('List View Exercise'),
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.person),
            ),
            title: Text(contacts[index]),
          );
        },
      ),
    );
  }
}
