import 'package:flutter/material.dart';
import 'package:off/admin/admin_dashboard.dart';
import 'package:off/student/student_dashboard.dart';

import 'package:off/teacher/teacher_dashboard.dart'; // Import Teacher Dashboard
import 'login_page.dart';

class HomePage extends StatelessWidget {
  final Map<String, dynamic> user;

  HomePage({required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome, ${user['name']}'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, ${user['name']}',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            // Admin Button
            if (user['role'] == 'Admin')
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AdminDashboard(admin: user),
                    ),
                  );
                },
                child: Text('Manage All Courses & Users as admin'),
              ),

            // Teacher Button
            // Teacher Button
            if (user['role'] == 'Teacher')
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TeacherDashboard(
                        teacherId: user['id'] ?? "", // Ensure it is a String
                        teacherName:
                            user['name'] ?? "Unknown", // Provide default value
                        teacherEmail:
                            user['email'] ?? "No Email", // Handle null email
                        teacherContact:
                            user['contact'] ?? "No Contact", // Prevent null
                      ),
                    ),
                  );
                },
                child: Text('Manage My Courses as teacher'),
              ),

            // Student Button
            if (user['role'] == 'Student')
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StudentDashboard(student: user),
                    ),
                  );
                },
                child: Text('View Available Courses as student'),
              ),
          ],
        ),
      ),
    );
  }
}
