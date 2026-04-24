import 'package:flutter/material.dart';
import '../services/biometric_service.dart';
import '../services/auth_service.dart';

class BiometricSettingsScreen extends StatefulWidget {
  const BiometricSettingsScreen({super.key});

  @override
  State<BiometricSettingsScreen> createState() =>
      _BiometricSettingsScreenState();
}

class _BiometricSettingsScreenState extends State<BiometricSettingsScreen> {
  bool _biometricEnabled = false;
  bool _loading = false;
  String? _error;
  String? _success;
  bool _canUseBiometrics = false;
  List<String> _availableBiometrics = [];

  @override
  void initState() {
    super.initState();
    _initializeBiometric();
  }

  Future<void> _initializeBiometric() async {
    final canUse = await BiometricService.canUseBiometrics();
    final biometrics = await BiometricService.getAvailableBiometrics();
    final user = await AuthService.getCurrentUser();

    if (user != null) {
      final enabled = await BiometricService.isBiometricEnabled(user['phone']);
      setState(() {
        _canUseBiometrics = canUse;
        _biometricEnabled = enabled;
        _availableBiometrics = biometrics.map((b) => b.name).toList();
      });
    }
  }

  Future<void> _toggleBiometric() async {
    if (!_canUseBiometrics) {
      setState(
        () =>
            _error = 'Biometric authentication is not available on this device',
      );
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
      _success = null;
    });

    try {
      final user = await AuthService.getCurrentUser();
      if (user == null) {
        setState(() {
          _loading = false;
          _error = 'User not found';
        });
        return;
      }

      if (_biometricEnabled) {
        // Disable biometric
        await BiometricService.disableBiometric(user['phone']);
        setState(() {
          _loading = false;
          _biometricEnabled = false;
          _success = 'Biometric authentication disabled';
        });
      } else {
        // Enable biometric
        final result = await BiometricService.enableBiometric(user['phone']);
        setState(() => _loading = false);

        if (result) {
          setState(() {
            _biometricEnabled = true;
            _success = 'Biometric authentication enabled successfully';
          });
        } else {
          setState(() => _error = 'Failed to enable biometric authentication');
        }
      }
    } catch (e) {
      setState(() {
        _loading = false;
        _error = 'An error occurred: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Biometric Authentication',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Biometric Login',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Use your fingerprint or face to quickly access telebirr',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 32),
            if (!_canUseBiometrics)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orange[200]!),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Colors.orange[600],
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Biometric authentication is not available on this device',
                        style: TextStyle(
                          color: Colors.orange[600],
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green[200]!),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      color: Colors.green[600],
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Biometric Available',
                            style: TextStyle(
                              color: Colors.green[600],
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Available: ${_availableBiometrics.join(", ")}',
                            style: TextStyle(
                              color: Colors.green[600],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Enable Biometric Login',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _biometricEnabled
                              ? 'Enabled'
                              : 'Tap to enable biometric login',
                          style: TextStyle(
                            fontSize: 12,
                            color: _biometricEnabled
                                ? Colors.green[600]
                                : Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    Switch(
                      value: _biometricEnabled,
                      onChanged: _loading ? null : (_) => _toggleBiometric(),
                      activeColor: const Color(0xFF4CAF50),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            if (_error != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red[200]!),
                ),
                child: Row(
                  children: [
                    Icon(Icons.error_outline, color: Colors.red[600], size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _error!,
                        style: TextStyle(color: Colors.red[600], fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
            if (_success != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green[200]!),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      color: Colors.green[600],
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _success!,
                        style: TextStyle(
                          color: Colors.green[600],
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Security Information',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• Your biometric data is stored securely on your device\n'
                    '• Biometric authentication is encrypted and cannot be accessed by telebirr\n'
                    '• You can disable biometric login at any time\n'
                    '• Your PIN remains your primary authentication method',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[700],
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
