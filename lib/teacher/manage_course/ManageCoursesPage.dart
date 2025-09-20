// import 'package:flutter/material.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:off/auth_database.dart';

// class ManageCoursesPage extends StatefulWidget {
//   final int teacherId;
//   final String teacherName;
//   final String teacherContact;

//   ManageCoursesPage({
//     required this.teacherId,
//     required this.teacherName,
//     required this.teacherContact,
//   });

//   @override
//   _ManageCoursesPageState createState() => _ManageCoursesPageState();
// }

// class _ManageCoursesPageState extends State<ManageCoursesPage> {
//   final _formKey = GlobalKey<FormState>();
//   String title = '';
//   String description = '';
//   String category = 'Arts'; // Default category
//   String filePath = '';
//   String fileType = '';

//   // Function to pick files (PDF, audio, video)
//   Future<void> pickFile() async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['pdf', 'mp3', 'mp4'],
//     );

//     if (result != null) {
//       setState(() {
//         filePath = result.files.single.path!;
//         fileType = result.files.single.extension!;
//       });
//     }
//   }

//   // Submit course data
//   Future<void> submitCourse() async {
//     if (_formKey.currentState!.validate()) {
//       _formKey.currentState!.save();
//       await AuthDatabase.instance.addCourse(
//         title,
//         description,
//         category,
//         widget.teacherId,
//         widget.teacherName,
//         widget.teacherContact,
//         filePath,
//         fileType,
//       );
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Course added successfully')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Manage Your Courses')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 decoration: InputDecoration(labelText: 'Course Title'),
//                 validator: (value) =>
//                     value!.isEmpty ? 'Title is required' : null,
//                 onSaved: (value) => title = value!,
//               ),
//               TextFormField(
//                 decoration: InputDecoration(labelText: 'Course Description'),
//                 validator: (value) =>
//                     value!.isEmpty ? 'Description is required' : null,
//                 onSaved: (value) => description = value!,
//               ),
//               DropdownButtonFormField<String>(
//                 value: category,
//                 onChanged: (String? newCategory) {
//                   setState(() {
//                     category = newCategory!;
//                   });
//                 },
//                 items: ['Arts', 'Sciences']
//                     .map((category) => DropdownMenuItem(
//                           child: Text(category),
//                           value: category,
//                         ))
//                     .toList(),
//                 decoration: InputDecoration(labelText: 'Category'),
//               ),
//               ElevatedButton(
//                 onPressed: pickFile,
//                 child: Text('Pick Course File (PDF, Audio, Video)'),
//               ),
//               filePath.isNotEmpty
//                   ? Text('File Selected: $filePath')
//                   : Container(),
//               ElevatedButton(
//                 onPressed: submitCourse,
//                 child: Text('Submit Course'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
