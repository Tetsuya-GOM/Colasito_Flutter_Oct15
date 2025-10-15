import 'package:flutter/material.dart';

void main() {
  runApp(StudentApp());
}

class StudentApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student List',
      home: StudentListScreen(),
    );
  }
}

class StudentListScreen extends StatelessWidget {
  final List<Map<String, dynamic>> students = [
    {'name': 'Liam Cruz', 'grade': 'Grade 10'},
    {'name': 'Ava Reyes', 'grade': 'Grade 11'},
    {'name': 'Noah Santos', 'grade': 'Grade 12'},
    {'name': 'Emma Dela Cruz', 'grade': 'Grade 10'},
  ];

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Student List')),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          final name = student['name'];
          final grade = student['grade'];

          return ListTile(
            leading: Icon(Icons.person),
            title: GestureDetector(
              onTap: () {
                _showSnackBar(context, '$name is in $grade.');
              },
              child: Text(name),
            ),
            subtitle: Text(grade),
            trailing: TextButton(
              child: Text('Message'),
              onPressed: () {
                _showSnackBar(context, 'Message sent to $name.');
              },
            ),
          );
        },
      ),
    );
  }
}
