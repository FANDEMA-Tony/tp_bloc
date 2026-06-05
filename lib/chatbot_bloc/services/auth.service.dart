import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _keyUsername = 'username';
  static const String _keyLoggedIn = 'is_logged_in';

  static const Map<String, String> _validUsers = {
    'admin': 'admin123',
    'enset': 'enset2026',
    'etudiant': 'password',
  };

  Future<bool> login(String username, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final validPassword = _validUsers[username.toLowerCase()];
    if (validPassword != null && validPassword == password) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyUsername, username);
      await prefs.setBool(_keyLoggedIn, true);
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyLoggedIn);
    await prefs.remove(_keyUsername);
  }

  Future<String> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUsername) ?? 'Utilisateur';
  }
}
