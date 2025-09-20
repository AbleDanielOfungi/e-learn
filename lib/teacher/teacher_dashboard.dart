import 'package:flutter/material.dart';
import 'package:off/teacher/manage_course/ManageCoursesPage.dart';
import 'package:off/teacher/manage_course/upload_screen.dart';
import 'package:off/login_page.dart';

class TeacherDashboard extends StatelessWidget {
  final int teacherId;
  final String teacherName;
  final String teacherEmail;
  final String teacherContact;

  TeacherDashboard({
    required this.teacherId,
    required this.teacherName,
    required this.teacherEmail,
    required this.teacherContact,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Teacher Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              // Navigate to Login Page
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
            // Display Teacher Information
            Text(
              'Welcome, $teacherName',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('Email: $teacherEmail'),
            Text('Contact: $teacherContact'),
            Divider(thickness: 1, height: 30),

            // Manage Courses Button
            ElevatedButton.icon(
              onPressed: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => ManageCoursesPage(
                //       teacherId: teacherId,
                //       teacherName: teacherEmail,
                //       teacherContact: teacherContact,
                //     ),
                //   ),
                // );
              },
              icon: Icon(Icons.library_books),
              label: Text('Manage My Courses'),
            ),
            SizedBox(height: 10),

            // Upload Course Button
            ElevatedButton.icon(
              onPressed: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => UploadScreen(),
                //   ),
                // );
              },
              icon: Icon(Icons.upload),
              label: Text('Upload Course Content'),
            ),
          ],
        ),
      ),
    );
  }
}
