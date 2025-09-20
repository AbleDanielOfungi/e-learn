//auth_database.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AuthDatabase {
  static final AuthDatabase instance = AuthDatabase._init();
  static Database? _database;

  AuthDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('elearning_auth.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2, // Incremented version to apply schema changes
      onCreate: _createDB,
      onUpgrade: _onUpgrade, // Handle schema upgrade
    );
  }

  // Database schema creation
  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        email TEXT UNIQUE,
        password TEXT,
        role TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE courses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        description TEXT,
        teacher_id INTEGER,
        teacher_name TEXT,
        contact TEXT,
        file_path TEXT,
        file_type TEXT
      )
    ''');
  }

  // Update user password
  Future<int> updateUserPassword(int id, String newPassword) async {
    final db = await instance.database;
    return await db.update(
      'users',
      {'password': newPassword}, // Update password field
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Handle database upgrades (adding new tables or altering schema)
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE courses (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          description TEXT,
          teacher_id INTEGER,
          teacher_name TEXT,
          contact TEXT,
          file_path TEXT,
          file_type TEXT
        )
      ''');
    }
  }

  // Register a new user (Admin, Teacher, Student)
  Future<int> registerUser(
      String name, String email, String password, String role) async {
    final db = await instance.database;
    return await db.insert('users', {
      'name': name,
      'email': email,
      'password': password, // In production, hash this
      'role': role
    });
  }

  // Login user
  Future<Map<String, dynamic>?> loginUser(String email, String password) async {
    final db = await instance.database;
    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (result.isNotEmpty) return result.first;
    return null;
  }

  // Fetch all users
  Future<List<Map<String, dynamic>>> getAllUsers() async {
    final db = await instance.database;
    return await db.query('users', orderBy: 'id DESC');
  }

  // Update user details (Admin can update any user)
  Future<int> updateUser(int id, String name, String email, String role) async {
    final db = await instance.database;
    return await db.update(
      'users',
      {'name': name, 'email': email, 'role': role},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Delete a user (Admin functionality)
  Future<int> deleteUser(int id) async {
    final db = await instance.database;
    return await db.delete(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Fix: Remove extra parameter 's' from addCourse()
  Future<int> addCourse(
      String title,
      String description,
      int teacherId, // Ensure this is int
      String teacherName,
      String contact,
      String filePath,
      String fileType,
      String s) async {
    // Removed extra parameter 's'

    final db = await instance.database;
    return await db.insert('courses', {
      'title': title,
      'description': description,
      'teacher_id': teacherId,
      'teacher_name': teacherName,
      'contact': contact,
      'file_path': filePath,
      'file_type': fileType,
    });
  }

  // Get all courses
  Future<List<Map<String, dynamic>>> getAllCourses() async {
    final db = await instance.database;
    return await db.query(
      'courses',
    );
  }

  // Update course details
  Future<int> updateCourse(int id, String title, String description,
      String filePath, String fileType, String contact) async {
    final db = await instance.database;
    return await db.update(
      'courses',
      {
        'title': title,
        'description': description,
        'file_path': filePath,
        'file_type': fileType,
        'contact': contact
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Fetch courses created by a specific teacher
  Future<List<Map<String, dynamic>>> getTeacherCourses(int teacherId) async {
    final db = await instance.database;
    return await db.query(
      'courses',
      where: 'teacher_id = ?',
      whereArgs: [teacherId],
    );
  }

  // Delete a course
  Future<int> deleteCourse(int id) async {
    final db = await instance.database;
    return await db.delete('courses', where: 'id = ?', whereArgs: [id]);
  }
}
//notes
//reminders
//learning journey r=or progress
