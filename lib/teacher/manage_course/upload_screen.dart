// import 'package:flutter/material.dart';
// import 'package:file_picker/file_picker.dart';
// import 'dart:io';
// import 'package:off/auth_database.dart';

// class UploadCourseScreen extends StatefulWidget {
//   final int teacherId;
//   final String teacherName;

//   const UploadCourseScreen({
//     required this.teacherId,
//     required this.teacherName,
//   });

//   @override
//   _UploadCourseScreenState createState() => _UploadCourseScreenState();
// }

// class _UploadCourseScreenState extends State<UploadCourseScreen> {
//   final _formKey = GlobalKey<FormState>();
  
//   // Correct controllers for each field
//   final TextEditingController _titleController = TextEditingController();
//   final TextEditingController _summaryController = TextEditingController();
//   final TextEditingController _descriptionController = TextEditingController();
//   final TextEditingController _categoryController = TextEditingController();
//   final TextEditingController _contactController = TextEditingController();

//   File? _thumbnail;
//   File? _selectedFile;
//   String? _selectedFileType;
//   bool _isSaving = false;

//   Future<void> _pickFile(String fileType) async {
//     FileType type;
//     switch (fileType) {
//       case 'pdf':
//         type = FileType.custom;
//         break;
//       case 'audio':
//         type = FileType.audio;
//         break;
//       case 'video':
//         type = FileType.video;
//         break;
//       default:
//         return;
//     }

//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: type,
//       allowedExtensions: fileType == 'pdf' ? ['pdf'] : null,
//     );

//     if (result != null) {
//       setState(() {
//         _selectedFile = File(result.files.single.path!);
//         _selectedFileType = fileType;
//       });
//     }
//   }

//   Future<void> _pickThumbnail() async {
//     FilePickerResult? result =
//         await FilePicker.platform.pickFiles(type: FileType.image);
//     if (result != null) {
//       setState(() {
//         _thumbnail = File(result.files.single.path!);
//       });
//     }
//   }

//   Future<void> _saveCourse() async {
//     if (!_formKey.currentState!.validate()) return;

//     if (_selectedFile == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Please upload a file.")),
//       );
//       return;
//     }

//     setState(() => _isSaving = true);

//     await AuthDatabase.instance.addCourse(
//       _titleController.text.trim(),
//       _summaryController.text.trim(),
//       _descriptionController.text.trim(),
//       widget.teacherId, // Ensuring correct teacherId type
//       widget.teacherName,
//       _contactController.text.trim(),
//       _selectedFile!.path,
//       _selectedFileType!,
//       _categoryController.text.trim(),
//       _thumbnail?.path ?? "",
//     );

//     setState(() => _isSaving = false);

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Course added successfully!")),
//     );
//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Upload Course")),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [
//               TextFormField(
//                 controller: _titleController,
//                 decoration: InputDecoration(labelText: "Course Title"),
//                 validator: (value) => value!.isEmpty ? "Enter a title" : null,
//               ),
//               TextFormField(
//                 controller: _summaryController,
//                 decoration: InputDecoration(labelText: "Course Summary"),
//                 validator: (value) => value!.isEmpty ? "Enter a summary" : null,
//               ),
//               TextFormField(
//                 controller: _descriptionController,
//                 decoration: InputDecoration(labelText: "Course Description"),
//                 validator: (value) => value!.isEmpty ? "Enter a description" : null,
//               ),
//               TextFormField(
//                 controller: _categoryController,
//                 decoration: InputDecoration(labelText: "Category (e.g., Arts, Science)"),
//                 validator: (value) => value!.isEmpty ? "Enter a category" : null,
//               ),
//               TextFormField(
//                 controller: _contactController,
//                 decoration: InputDecoration(labelText: "Teacher Contact"),
//                 validator: (value) => value!.isEmpty ? "Enter contact" : null,
//               ),
//               SizedBox(height: 10),
              
//               ElevatedButton(
//                 onPressed: _pickThumbnail, 
//                 child: Text("Pick Thumbnail"),
//               ),
//               _thumbnail != null
//                   ? Image.file(_thumbnail!, height: 100)
//                   : SizedBox(),
//               SizedBox(height: 10),

//               ElevatedButton(
//                 onPressed: () => _pickFile("pdf"), 
//                 child: Text("Pick PDF"),
//               ),
//               ElevatedButton(
//                 onPressed: () => _pickFile("audio"),
//                 child: Text("Pick Audio"),
//               ),
//               ElevatedButton(
//                 onPressed: () => _pickFile("video"),
//                 child: Text("Pick Video"),
//               ),
//               _selectedFile != null
//                   ? Text("Selected File: ${_selectedFile!.path.split('/').last}")
//                   : SizedBox(),
//               SizedBox(height: 20),

//               ElevatedButton(
//                 onPressed: _isSaving ? null : _saveCourse,
//                 child: _isSaving
//                     ? CircularProgressIndicator()
//                     : Text("Save Course"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
