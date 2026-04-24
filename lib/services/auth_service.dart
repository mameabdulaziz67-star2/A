import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const _usersKey = 'registered_users';
  static const _loggedInKey = 'logged_in_phone';
  static const double _defaultBalance = 27648.47;

  static Future<bool> register({
    required String firstName,
    required String lastName,
    required String phone,
    required String dob,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final users = _getUsers(prefs);
    if (users.containsKey(phone)) return false;
    users[phone] = {
      'firstName': firstName,
      'lastName': lastName,
      'phone': phone,
      'dob': dob,
      'password': password,
      'balance': _defaultBalance,
      'endekise': 200.0,
      'reward': 50.0,
    };
    await prefs.setString(_usersKey, jsonEncode(users));
    return true;
  }

  static Future<bool> phoneExists(String phone) async {
    final prefs = await SharedPreferences.getInstance();
    return _getUsers(prefs).containsKey(phone);
  }

  static Future<Map<String, dynamic>?> getUserByPhone(String phone) async {
    final prefs = await SharedPreferences.getInstance();
    final users = _getUsers(prefs);
    return users[phone] != null
        ? Map<String, dynamic>.from(users[phone])
        : null;
  }

  static Future<Map<String, dynamic>?> login(
    String phone,
    String password,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final users = _getUsers(prefs);
    final user = users[phone];
    if (user != null && user['password'] == password) {
      // Ensure balance fields exist for older accounts
      if (user['balance'] == null) {
        users[phone]['balance'] = _defaultBalance;
        users[phone]['endekise'] = 200.0;
        users[phone]['reward'] = 50.0;
        await prefs.setString(_usersKey, jsonEncode(users));
      }
      await prefs.setString(_loggedInKey, phone);
      return Map<String, dynamic>.from(users[phone]);
    }
    return null;
  }

  static Future<Map<String, dynamic>?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final phone = prefs.getString(_loggedInKey);
    if (phone == null) return null;
    final users = _getUsers(prefs);
    return users[phone] != null
        ? Map<String, dynamic>.from(users[phone])
        : null;
  }

  static Future<double> getBalance() async {
    final user = await getCurrentUser();
    if (user == null) return 0.0;
    return (user['balance'] as num?)?.toDouble() ?? _defaultBalance;
  }

  // Transfer money: deduct from sender, add to receiver (if registered)
  // Returns: 'success', 'insufficient', 'error'
  static Future<String> transfer({
    required String senderPhone,
    required String receiverPhone,
    required double amount,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final users = _getUsers(prefs);

    final sender = users[senderPhone];
    if (sender == null) return 'error';

    final senderBalance =
        (sender['balance'] as num?)?.toDouble() ?? _defaultBalance;
    if (senderBalance < amount) return 'insufficient';

    // Deduct from sender
    users[senderPhone]['balance'] = senderBalance - amount;

    // Credit receiver if registered
    if (users.containsKey(receiverPhone)) {
      final receiverBalance =
          (users[receiverPhone]['balance'] as num?)?.toDouble() ??
          _defaultBalance;
      users[receiverPhone]['balance'] = receiverBalance + amount;
    }

    await prefs.setString(_usersKey, jsonEncode(users));
    return 'success';
  }

  static Future<String> updateUserPin({
    required String phone,
    required String newPin,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final users = _getUsers(prefs);

    if (!users.containsKey(phone)) return 'error';

    users[phone]['password'] = newPin;
    await prefs.setString(_usersKey, jsonEncode(users));
    return 'success';
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_loggedInKey);
  }

  static Map<String, dynamic> _getUsers(SharedPreferences prefs) {
    final raw = prefs.getString(_usersKey);
    if (raw == null) return {};
    return Map<String, dynamic>.from(jsonDecode(raw));
  }
}
