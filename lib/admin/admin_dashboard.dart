import 'package:flutter/material.dart';
import 'package:off/auth_database.dart';
import 'package:off/admin/edit_user_page.dart';
import 'package:off/admin/add_user_page.dart';

class AdminDashboard extends StatefulWidget {
  final Map<String, dynamic> admin;

  AdminDashboard({required this.admin});

  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  List<Map<String, dynamic>> users = [];

  @override
  void initState() {
    super.initState();
    _fetchUsers();
  }

  // Fetch all users from the database
  Future<void> _fetchUsers() async {
    final fetchedUsers = await AuthDatabase.instance.getAllUsers();
    setState(() {
      users = fetchedUsers;
    });
  }

  // Delete user
  Future<void> _deleteUser(int id) async {
    await AuthDatabase.instance.deleteUser(id);
    _fetchUsers(); // Refresh the list
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddUserPage()),
              );
              _fetchUsers(); // Refresh list after adding user
            },
          ),
        ],
      ),
      body: users.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return ListTile(
                  title: Text(user['name']),
                  subtitle: Text('${user['role']} - ${user['email']}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.blue),
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditUserPage(user: user),
                            ),
                          );
                          _fetchUsers();
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          _deleteUser(user['id']);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
