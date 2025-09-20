import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

class CourseFormPage extends StatefulWidget {
  final Database database;
  final int? id;
  final String? title;
  final String? description;
  final String? teacher;

  CourseFormPage(
      {required this.database,
      this.id,
      this.title,
      this.description,
      this.teacher});

  @override
  _CourseFormPageState createState() => _CourseFormPageState();
}

class _CourseFormPageState extends State<CourseFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _teacherController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.title ?? '');
    _descriptionController =
        TextEditingController(text: widget.description ?? '');
    _teacherController = TextEditingController(text: widget.teacher ?? '');
  }

  Future<void> _saveCourse() async {
    if (_formKey.currentState!.validate()) {
      if (widget.id == null) {
        // Add new course
        await widget.database.insert(
          'courses',
          {
            'title': _titleController.text,
            'description': _descriptionController.text,
            'teacher': _teacherController.text,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      } else {
        // Update existing course
        await widget.database.update(
          'courses',
          {
            'title': _titleController.text,
            'description': _descriptionController.text,
            'teacher': _teacherController.text,
          },
          where: 'id = ?',
          whereArgs: [widget.id],
        );
      }

      Navigator.pop(context, true); // Return true to indicate success
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: Text(widget.id == null ? 'Add Course' : 'Edit Course')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(labelText: 'Course Title'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a course title' : null,
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(labelText: 'Description'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a description' : null,
              ),
              TextFormField(
                controller: _teacherController,
                decoration: InputDecoration(labelText: 'Teacher Name'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a teacher name' : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveCourse,
                child: Text(widget.id == null ? 'Add Course' : 'Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
