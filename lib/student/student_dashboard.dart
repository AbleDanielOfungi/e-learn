import 'package:flutter/material.dart';
import 'package:off/login_page.dart';

class StudentDashboard extends StatelessWidget {
  final Map<String, dynamic> student;

  StudentDashboard({required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Student Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => LoginPage()));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Text('Welcome, ${student['name']}!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          //ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ViewCoursesPage())), child: Text('View Courses')),
        ],
      ),
    );
  }
}
