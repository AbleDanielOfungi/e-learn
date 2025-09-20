import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:open_filex/open_filex.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:off/auth_database.dart';
import 'edit_course_page.dart';

class PDFViewerScreen extends StatelessWidget {
  final String filePath;

  PDFViewerScreen({required this.filePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("PDF Viewer")),
      body: PDFView(filePath: filePath),
    );
  }
}

class ViewCoursesPage extends StatefulWidget {
  @override
  _ViewCoursesPageState createState() => _ViewCoursesPageState();
}

class _ViewCoursesPageState extends State<ViewCoursesPage> {
  List<Map<String, dynamic>> _courses = [];
  // final Map<String, dynamic> teacher;

  @override
  void initState() {
    super.initState();
    _loadCourses();
  }

  Future<void> _deleteCourse(int courseId) async {
    await AuthDatabase.instance.deleteCourse(courseId);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Course Deleted Successfully!')),
    );
    _loadCourses();
  }

  void _viewFile(BuildContext context, String filePath, String fileType) {
    print("Opening File: $filePath | Type: $fileType");

    if (fileType == 'pdf' || filePath.endsWith('.pdf')) {
      _openPDF(context, filePath);
    } else if (fileType == 'audio' ||
        filePath.endsWith('.mp3') ||
        filePath.endsWith('.wav') ||
        filePath.endsWith('.m4a')) {
      _openWithDefaultApp(filePath);
    } else if (fileType == 'video' ||
        filePath.endsWith('.mp4') ||
        filePath.endsWith('.avi') ||
        filePath.endsWith('.mov') ||
        filePath.endsWith('.mkv')) {
      _openWithDefaultApp(filePath);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unsupported file format: $fileType')),
      );
    }
  }

  void _openPDF(BuildContext context, String filePath) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PDFViewerScreen(filePath: filePath),
      ),
    );
  }

  void _openWithDefaultApp(String filePath) {
    OpenFilex.open(filePath);
  }

  // 📌 Load courses from database
  Future<void> _loadCourses() async {
    final courses = await AuthDatabase.instance.getAllCourses();
    setState(() {
      _courses = courses;
    });
  }

  // 📌 Call Teacher
  _callTeacher(String contact) async {
    final Uri callUri = Uri.parse('tel:$contact');
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not make the call')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('View Courses')),
      body: _courses.isEmpty
          ? Center(child: Text('No courses available'))
          : ListView.builder(
              itemCount: _courses.length,
              itemBuilder: (context, index) {
                final course = _courses[index];

                return Card(
                  margin: EdgeInsets.all(10),
                  elevation: 4,
                  child: ListTile(
                    title: Text(course['title'],
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(course['description']),
                    leading: Text(course['file_type']),

                    // 📌 Call and Email Icons
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.call, color: Colors.green),
                          onPressed: () => _callTeacher(course['contact']),
                        ),
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EditCoursePage(
                                  course: course,
                                  courseId: course['id'],
                                  title: course['title'],
                                  description: course['description'],
                                  filePath: course['file_path'],
                                  fileType: course['file_type'],
                                  teacherContact: course['contact'],
                                ),
                              ),
                            ).then((updated) {
                              if (updated == true) {
                                _loadCourses(); // Refresh courses after edit
                              }
                            });
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteCourse(course['id']),
                        ),
                      ],
                    ),

                    // 📌 Tap to Edit Course
                    onTap: () {
                      _viewFile(
                          context, course['file_path'], course['file_type']);
                    },
                  ),
                );
              },
            ),
    );
  }
}
