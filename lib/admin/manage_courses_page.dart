import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'course_form_page.dart'; // Import the new screen

class ManageCoursesPage extends StatefulWidget {
  @override
  _ManageCoursesPageState createState() => _ManageCoursesPageState();
}

class _ManageCoursesPageState extends State<ManageCoursesPage> {
  late Database _database;
  List<Map<String, dynamic>> _courses = [];

  @override
  void initState() {
    super.initState();
    _initDatabase();
  }

  Future<void> _initDatabase() async {
    _database = await openDatabase(
      join(await getDatabasesPath(), 'elearning.db'),
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE courses(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, description TEXT, teacher TEXT)',
        );
      },
      version: 1,
    );
    _loadCourses();
  }

  Future<void> _loadCourses() async {
    final List<Map<String, dynamic>> courses = await _database.query('courses');
    setState(() {
      _courses = courses;
    });
  }

  Future<void> _deleteCourse(int id) async {
    await _database.delete('courses', where: 'id = ?', whereArgs: [id]);
    _loadCourses();
  }

  Future<void> _navigateToCourseForm(
      {int? id, String? title, String? description, String? teacher}) async {
    final result = await Navigator.push(
      this.context,
      MaterialPageRoute(
        builder: (BuildContext context) => CourseFormPage(
          database: _database,
          id: id,
          title: title,
          description: description,
          teacher: teacher,
        ),
      ),
    );

    if (result == true) {
      _loadCourses();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Manage Courses')),
      body: _courses.isEmpty
          ? Center(child: Text('No courses available.'))
          : ListView.builder(
              itemCount: _courses.length,
              itemBuilder: (context, index) {
                final course = _courses[index];
                return Card(
                  margin: EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(course['title']),
                    subtitle: Text(course['description']),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _navigateToCourseForm(
                            id: course['id'],
                            title: course['title'],
                            description: course['description'],
                            teacher: course['teacher'],
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            _deleteCourse(course['id']);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToCourseForm(),
        child: Icon(Icons.add),
      ),
    );
  }
}
