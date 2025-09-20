// import 'package:flutter/material.dart';
// import 'package:off/auth_database.dart';

// class EditUserPage extends StatefulWidget {
//   final Map<String, dynamic> user;

//   EditUserPage({required this.user});

//   @override
//   _EditUserPageState createState() => _EditUserPageState();
// }

// class _EditUserPageState extends State<EditUserPage> {
//   final _formKey = GlobalKey<FormState>();
//   late String name;
//   late String email;
//   late String role;

//   @override
//   void initState() {
//     super.initState();
//     name = widget.user['name'];
//     email = widget.user['email'];
//     role = widget.user['role'];
//   }

//   Future<void> _updateUser() async {
//     if (_formKey.currentState!.validate()) {
//       _formKey.currentState!.save();
//       await AuthDatabase.instance
//           .updateUser(widget.user['id'], name, email, role);
//       Navigator.pop(context); // Go back after updating
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Edit User')),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 initialValue: name,
//                 decoration: InputDecoration(labelText: 'Name'),
//                 validator: (value) => value!.isEmpty ? 'Enter name' : null,
//                 onSaved: (value) => name = value!,
//               ),
//               TextFormField(
//                 initialValue: email,
//                 decoration: InputDecoration(labelText: 'Email'),
//                 validator: (value) => value!.isEmpty ? 'Enter email' : null,
//                 onSaved: (value) => email = value!,
//               ),
//               DropdownButtonFormField(
//                 value: role,
//                 items: ['Admin', 'Teacher', 'Student']
//                     .map((role) =>
//                         DropdownMenuItem(value: role, child: Text(role)))
//                     .toList(),
//                 onChanged: (value) => setState(() => role = value as String),
//                 decoration: InputDecoration(labelText: 'Role'),
//               ),
//               SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: _updateUser,
//                 child: Text('Update User'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:off/auth_database.dart';

// class EditUserPage extends StatefulWidget {
//   final Map<String, dynamic> user;

//   EditUserPage({required this.user});

//   @override
//   _EditUserPageState createState() => _EditUserPageState();
// }

// class _EditUserPageState extends State<EditUserPage> {
//   final _formKey = GlobalKey<FormState>();
//   late String name;
//   late String email;
//   late String role;
//   late TextEditingController _passwordController;

//   @override
//   void initState() {
//     super.initState();
//     name = widget.user['name'];
//     email = widget.user['email'];
//     role = widget.user['role'];
//     _passwordController = TextEditingController(); // Initialize here
//   }

//   Future<void> _updateUser() async {
//     if (_formKey.currentState!.validate()) {
//       _formKey.currentState!.save();
//       if (_passwordController.text.isNotEmpty) {
//         // Update password if it's changed
//         await AuthDatabase.instance
//             .updateUserPassword(widget.user['id'], _passwordController.text);
//       }
//       await AuthDatabase.instance
//           .updateUser(widget.user['id'], name, email, role);
//       Navigator.pop(context); // Go back after updating
//     }
//   }

//   @override
//   void dispose() {
//     _passwordController.dispose(); // Dispose of the controller
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Edit User')),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 initialValue: name,
//                 decoration: InputDecoration(labelText: 'Name'),
//                 validator: (value) => value!.isEmpty ? 'Enter name' : null,
//                 onSaved: (value) => name = value!,
//               ),
//               TextFormField(
//                 initialValue: email,
//                 decoration: InputDecoration(labelText: 'Email'),
//                 validator: (value) => value!.isEmpty ? 'Enter email' : null,
//                 onSaved: (value) => email = value!,
//               ),
//               DropdownButtonFormField(
//                 value: role,
//                 items: ['Admin', 'Teacher', 'Student']
//                     .map((role) =>
//                         DropdownMenuItem(value: role, child: Text(role)))
//                     .toList(),
//                 onChanged: (value) => setState(() => role = value as String),
//                 decoration: InputDecoration(labelText: 'Role'),
//               ),
//               TextFormField(
//                 controller: _passwordController,
//                 decoration: InputDecoration(labelText: 'New Password'),
//                 obscureText: true,
//                 validator: (value) {
//                   if (value != null && value.isNotEmpty && value.length < 6) {
//                     return 'Password must be at least 6 characters';
//                   }
//                   return null;
//                 },
//               ),
//               SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: _updateUser,
//                 child: Text('Update User'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:off/auth_database.dart';

class EditUserPage extends StatefulWidget {
  final Map<String, dynamic> user;

  EditUserPage({required this.user});

  @override
  _EditUserPageState createState() => _EditUserPageState();
}

class _EditUserPageState extends State<EditUserPage> {
  final _formKey = GlobalKey<FormState>();
  late String name;
  late String email;
  late String role;
  late TextEditingController _passwordController;
  late TextEditingController _currentPasswordController;
  bool _isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    // Initialize fields with user data
    name = widget.user['name'];
    email = widget.user['email'];
    role = widget.user['role'];

    // Initialize the controllers
    _passwordController = TextEditingController();
    _currentPasswordController = TextEditingController(
        text: widget.user['password']); // Set initial password
  }

  Future<void> _updateUser() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      if (_passwordController.text.isNotEmpty) {
        // Update password if it's changed
        await AuthDatabase.instance
            .updateUserPassword(widget.user['id'], _passwordController.text);
      }
      await AuthDatabase.instance
          .updateUser(widget.user['id'], name, email, role);
      Navigator.pop(context); // Go back after updating
    }
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _currentPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit User')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: name,
                decoration: InputDecoration(labelText: 'Name'),
                validator: (value) => value!.isEmpty ? 'Enter name' : null,
                onSaved: (value) => name = value!,
              ),
              TextFormField(
                initialValue: email,
                decoration: InputDecoration(labelText: 'Email'),
                validator: (value) => value!.isEmpty ? 'Enter email' : null,
                onSaved: (value) => email = value!,
              ),
              DropdownButtonFormField(
                value: role,
                items: ['Admin', 'Teacher', 'Student']
                    .map((role) =>
                        DropdownMenuItem(value: role, child: Text(role)))
                    .toList(),
                onChanged: (value) => setState(() => role = value as String),
                decoration: InputDecoration(labelText: 'Role'),
              ),
              TextFormField(
                controller: _currentPasswordController,
                decoration: InputDecoration(
                  labelText: 'Current Password',
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ),
                obscureText: !_isPasswordVisible,
                readOnly:
                    true, // Make it readonly as this is the current password
              ),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'New Password',
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ),
                obscureText: !_isPasswordVisible,
                validator: (value) {
                  if (value != null && value.isNotEmpty && value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _updateUser,
                child: Text('Update User'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
