// import 'package:flutter/material.dart';
// import 'package:off/auth_database.dart';

// class EditCoursePage extends StatefulWidget {
//   final int courseId;
//   final String title;
//   final String description;
//   final String filePath;
//   final String fileType;
//   final String teacherContact;

//   EditCoursePage({
//     required this.courseId,
//     required this.title,
//     required this.description,
//     required this.filePath,
//     required this.fileType,
//     required this.teacherContact,
//     required Map<String, dynamic> course,
//   });

//   @override
//   _EditCoursePageState createState() => _EditCoursePageState();
// }

// class _EditCoursePageState extends State<EditCoursePage> {
//   late TextEditingController _titleController;
//   late TextEditingController _descriptionController;
//   late TextEditingController _contactController;

//   @override
//   void initState() {
//     super.initState();
//     _titleController = TextEditingController(text: widget.title);
//     _descriptionController = TextEditingController(text: widget.description);
//     _contactController = TextEditingController(text: widget.teacherContact);
//   }

//   @override
//   void dispose() {
//     _titleController.dispose();
//     _descriptionController.dispose();
//     _contactController.dispose();
//     super.dispose();
//   }

//   Future<void> _updateCourse() async {
//     await AuthDatabase.instance.updateCourse(
//       widget.courseId,
//       _titleController.text,
//       _descriptionController.text,
//       widget.filePath, // File path remains the same
//       widget.fileType,
//       _contactController.text,
//     );

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Course updated successfully!')),
//     );

//     Navigator.pop(context, true); // Return to previous page and refresh list
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Edit Course')),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: _titleController,
//               decoration: InputDecoration(labelText: 'Course Title'),
//             ),
//             TextField(
//               controller: _descriptionController,
//               decoration: InputDecoration(labelText: 'Course Description'),
//             ),
//             TextField(
//               controller: _contactController,
//               decoration: InputDecoration(labelText: 'Teacher Contact'),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _updateCourse,
//               child: Text('Update Course'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:off/auth_database.dart';
import 'package:url_launcher/url_launcher.dart';
// Import database helper

class EditCoursePage extends StatefulWidget {
  final Map<String, dynamic> course;

  EditCoursePage(
      {required this.course,
      required title,
      required description,
      required filePath,
      required fileType,
      required teacherContact,
      required courseId});

  @override
  _EditCoursePageState createState() => _EditCoursePageState();
}

class _EditCoursePageState extends State<EditCoursePage> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  String? _selectedFilePath;
  String? _selectedFileType;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.course['title']);
    _descriptionController =
        TextEditingController(text: widget.course['description']);
    _selectedFilePath = widget.course['file_path'];
    _selectedFileType = widget.course['file_type'];
  }

  // 📌 Pick a new file (PDF, audio, or video)
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.any, // Allow any file type
    );

    if (result != null) {
      setState(() {
        _selectedFilePath = result.files.single.path;
        _selectedFileType = result.files.single.extension; // Get file extension
      });
    }
  }

  // 📌 Update course details
  Future<void> _updateCourse() async {
    if (_titleController.text.isEmpty || _descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Please fill in all details')));
      return;
    }

    await AuthDatabase.instance.updateCourse(
        widget.course['id'],
        _titleController.text,
        _descriptionController.text,
        _selectedFilePath ??
            widget.course['file_path'], // Keep old file if not changed
        _selectedFileType ?? widget.course['file_type'],
        widget.course['contact']);

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Course updated successfully!')));

    Navigator.pop(context, true); // Return to previous page
  }

  // 📌 Call the teacher
  _callTeacher() async {
    final Uri callUri = Uri.parse('tel:${widget.course['contact']}');
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not make the call')));
    }
  }

  // 📌 Email the teacher
  _emailTeacher() async {
    final Uri emailUri = Uri.parse('mailto:${widget.course['email']}');
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not open email')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Course')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(labelText: 'Course Title'),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _descriptionController,
              decoration: InputDecoration(labelText: 'Course Description'),
            ),
            SizedBox(height: 20),

            // 📌 Display selected file name
            Text(_selectedFilePath != null
                ? 'Selected File: ${_selectedFilePath!.split('/').last}'
                : 'No file selected'),

            ElevatedButton(
              onPressed: _pickFile,
              child: Text('Change Course File'),
            ),
            SizedBox(height: 20),

            // 📌 Call and Email Icons
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.call, color: Colors.green),
                  onPressed: _callTeacher,
                ),
                SizedBox(width: 10),
                IconButton(
                  icon: Icon(Icons.email, color: Colors.blue),
                  onPressed: _emailTeacher,
                ),
              ],
            ),

            Spacer(),

            // 📌 Save Button
            ElevatedButton(
              onPressed: _updateCourse,
              child: Text('Save Changes'),
            ),
          ],
        ),
      ),
    );
  }
}




//let the user be able to edit the course video,audio  or pdf  content too in the edit screen, add a call icon and an email icon too such that when a user taps on the call, he can call the teacher by invoiking the phone app and the email icon allows him to open gmail to compose to the creater of the course