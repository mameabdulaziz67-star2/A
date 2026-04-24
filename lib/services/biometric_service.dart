import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BiometricService {
  static final _localAuth = LocalAuthentication();
  static const _biometricEnabledKey = 'biometric_enabled_';
  static const _biometricPhoneKey = 'biometric_phone_';

  // Check if device supports biometrics
  static Future<bool> canUseBiometrics() async {
    try {
      return await _localAuth.canCheckBiometrics;
    } catch (e) {
      return false;
    }
  }

  // Get available biometric types
  static Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _localAuth.getAvailableBiometrics();
    } catch (e) {
      return [];
    }
  }

  // Enable biometric for a phone number
  static Future<bool> enableBiometric(String phone) async {
    try {
      final authenticated = await _localAuth.authenticate(
        localizedReason: 'Enable biometric authentication for telebirr',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );

      if (authenticated) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('$_biometricEnabledKey$phone', true);
        await prefs.setString(_biometricPhoneKey, phone);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Disable biometric for a phone number
  static Future<void> disableBiometric(String phone) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('$_biometricEnabledKey$phone', false);
  }

  // Check if biometric is enabled for a phone number
  static Future<bool> isBiometricEnabled(String phone) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('$_biometricEnabledKey$phone') ?? false;
  }

  // Authenticate with biometric
  static Future<bool> authenticateWithBiometric() async {
    try {
      return await _localAuth.authenticate(
        localizedReason: 'Authenticate to access telebirr',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
    } catch (e) {
      return false;
    }
  }

  // Get the phone number associated with biometric
  static Future<String?> getBiometricPhone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_biometricPhoneKey);
  }
}
