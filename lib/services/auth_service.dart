import 'package:shared_preferences/shared_preferences.dart';
import 'database_helper.dart';
import '../models/user.dart';

class AuthService {
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyUserId = 'user_id';
  static const String _keyUserEmail = 'user_email';
  static final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  // Check if user is logged in
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  // Register a new user
  static Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      // Check if email already exists
      final emailExists = await _dbHelper.emailExists(email);
      if (emailExists) {
        return {
          'success': false,
          'message': 'Email already registered',
        };
      }

      // Create new user
      final user = User(
        email: email,
        password: password,
        name: name,
        createdAt: DateTime.now(),
      );

      final userId = await _dbHelper.insertUser(user);

      if (userId > 0) {
        return {
          'success': true,
          'message': 'Registration successful',
          'user': user.copyWith(id: userId),
        };
      } else {
        return {
          'success': false,
          'message': 'Registration failed',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Error: ${e.toString()}',
      };
    }
  }

  /// Log in without database check (e.g. for a fixed admin/demo account).
  static Future<void> setLoggedInDirect(String email, bool rememberMe) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, true);
    await prefs.setInt(_keyUserId, 0);
    if (rememberMe) {
      await prefs.setString(_keyUserEmail, email);
    } else {
      await prefs.remove(_keyUserEmail);
    }
  }

  // Login user
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
    bool rememberMe,
  ) async {
    try {
      final user = await _dbHelper.login(email, password);

      if (user != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(_keyIsLoggedIn, true);
        await prefs.setInt(_keyUserId, user.id!);
        await prefs.setString(_keyUserEmail, user.email);

        if (!rememberMe) {
          // Clear saved credentials if remember me is unchecked
          await prefs.remove(_keyUserEmail);
        }

        return {
          'success': true,
          'message': 'Login successful',
          'user': user,
        };
      } else {
        return {
          'success': false,
          'message': 'Invalid email or password',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Error: ${e.toString()}',
      };
    }
  }

  // Get saved email (for remember me)
  static Future<String?> getSavedEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserEmail);
  }

  // Get current user ID
  static Future<int?> getCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyUserId);
  }

  // Logout - clear saved data
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, false);
    await prefs.remove(_keyUserId);
    // Keep email for remember me functionality
  }
}

// Extension to add copyWith method to User
extension UserExtension on User {
  User copyWith({
    int? id,
    String? email,
    String? password,
    String? name,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
