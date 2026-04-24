import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';
import 'change_pin_screen.dart';
import 'biometric_settings_screen.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});
  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  String _firstName = '';
  String _phone = '';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final user = await AuthService.getCurrentUser();
    if (user != null && mounted) {
      String phone = user['phone'] ?? '';
      // Remove leading 0 if present
      if (phone.startsWith('0')) {
        phone = phone.substring(1);
      }
      setState(() {
        _firstName = user['firstName'] ?? '';
        _phone = '+251 $phone';
      });
    }
  }

  Future<void> _logout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await AuthService.logout();
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (_) => false,
      );
    }
  }

  static const _menuItems = [
    _MenuItem(
      icon: Icons.verified_user,
      label: 'Verify/Upgrade with Fayda (NID)',
    ),
    _MenuItem(icon: Icons.lock_outline, label: 'Change PIN'),
    _MenuItem(
      icon: Icons.translate,
      label: 'Change Language',
      trailing: 'English',
    ),
    _MenuItem(icon: Icons.help_outline, label: 'Security Question'),
    _MenuItem(icon: Icons.fingerprint, label: 'Biometric Authentication'),
    _MenuItem(icon: Icons.person_add_outlined, label: 'Invite Friends'),
    _MenuItem(icon: Icons.quiz_outlined, label: 'FAQ'),
    _MenuItem(icon: Icons.feedback_outlined, label: 'Feedback'),
    _MenuItem(icon: Icons.support_agent, label: 'Contact Us'),
    _MenuItem(icon: Icons.info_outline, label: 'About'),
    _MenuItem(icon: Icons.share_outlined, label: 'Share'),
    _MenuItem(icon: Icons.local_offer_outlined, label: 'My Coupon'),
    _MenuItem(icon: Icons.receipt_long_outlined, label: 'Bill Share History'),
    _MenuItem(icon: Icons.verified_outlined, label: 'Verify Payment'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4CAF50),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Account',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.search, color: Colors.white, size: 26),
          ),
        ],
      ),
      body: ListView(
        children: [
          // Profile card
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Stack(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF4CAF50),
                      ),
                      child: const Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFAA00),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'Level',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _firstName.isNotEmpty ? _firstName : 'User',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _phone.isNotEmpty ? _phone : '+251 9XX XXX XXX',
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.qr_code_2,
                      color: Color(0xFF4CAF50),
                      size: 32,
                    ),
                    const SizedBox(width: 4),
                    Icon(Icons.chevron_right, color: Colors.grey[400]),
                  ],
                ),
              ],
            ),
          ),

          // Menu list
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: List.generate(_menuItems.length, (i) {
                final item = _menuItems[i];
                return Column(
                  children: [
                    ListTile(
                      leading: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F5E9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          item.icon,
                          color: const Color(0xFF4CAF50),
                          size: 20,
                        ),
                      ),
                      title: Text(
                        item.label,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (item.trailing != null)
                            Text(
                              item.trailing!,
                              style: TextStyle(
                                color: Colors.grey[500],
                                fontSize: 13,
                              ),
                            ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.chevron_right,
                            color: Colors.grey[400],
                            size: 20,
                          ),
                        ],
                      ),
                      onTap: () {
                        if (item.label == 'Change PIN') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ChangePinScreen(),
                            ),
                          );
                        } else if (item.label == 'Biometric Authentication') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const BiometricSettingsScreen(),
                            ),
                          );
                        }
                      },
                    ),
                    if (i < _menuItems.length - 1)
                      Divider(
                        height: 1,
                        indent: 60,
                        endIndent: 16,
                        color: Colors.grey[200],
                      ),
                  ],
                );
              }),
            ),
          ),
          const SizedBox(height: 16),

          // Logout button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _logout,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A7DC4),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Logout',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  final String? trailing;
  const _MenuItem({required this.icon, required this.label, this.trailing});
}
