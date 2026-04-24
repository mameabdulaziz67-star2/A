import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/language_service.dart';
import 'send_money_screen.dart';
import 'transfer_to_bank_screen.dart';
import 'notification_screen.dart';
import 'qr_scanner_screen.dart';
import 'airtime_package_screen.dart';
import 'package:marquee/marquee.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  String _firstName = 'User';
  double _balance = 0;
  double _endekise = 200.0;
  double _reward = 50.0;
  bool _balanceVisible = false;
  bool _endekiseVisible = false;
  bool _rewardVisible = false;

  @override
  bool get wantKeepAlive => false;

  @override
  void dispose() {
    LanguageService.instance.removeListener(_onLanguageChange);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _loadUser();
    LanguageService.instance.addListener(_onLanguageChange);
  }

  void _onLanguageChange() {
    if (mounted) setState(() {});
  }

  Future<void> _loadUser() async {
    final user = await AuthService.getCurrentUser();
    if (user != null && mounted) {
      setState(() {
        _firstName = user['firstName'] ?? 'User';
        _balance = (user['balance'] as num?)?.toDouble() ?? 27648.47;
        _endekise = (user['endekise'] as num?)?.toDouble() ?? 200.0;
        _reward = (user['reward'] as num?)?.toDouble() ?? 50.0;
      });
    }
  }

  String _fmt(double v) => v.toStringAsFixed(2);

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: Column(
        children: [
          _buildGreenHeader(),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildServiceGrid(context),
                const SizedBox(height: 12),
                _buildPromoBanner(),
                const SizedBox(height: 16),
                _buildScanQR(),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGreenHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4CAF50), Color(0xFF66BB6A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned.fill(child: CustomPaint(painter: _GreenWavePainter())),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [Color(0xFF7CB342), Color(0xFF9CCC65)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            child: const Icon(
                              Icons.language,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'ethio telecom',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                'ኢትዮ ቴሌኮም',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 8,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'tele',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            TextSpan(
                              text: 'birr',
                              style: TextStyle(
                                color: Color(0xFFFFAA00),
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.person, color: Colors.white, size: 28),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Selam, $_firstName',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const Icon(Icons.search, color: Colors.white, size: 22),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const NotificationScreen(),
                            ),
                          );
                        },
                        child: const Icon(
                          Icons.notifications_none,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Row(
                        children: const [
                          Text(
                            'glis',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                          Icon(
                            Icons.arrow_drop_down,
                            color: Colors.white,
                            size: 18,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _balanceVisible = !_balanceVisible),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            LanguageService.instance.t('balance'),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            _balanceVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.white70,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Center(
                    child: Text(
                      _balanceVisible ? _fmt(_balance) : '* * * * * *',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () => setState(
                                () => _endekiseVisible = !_endekiseVisible,
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    LanguageService.instance.t('endekise'),
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(
                                    _endekiseVisible
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                    color: Colors.white70,
                                    size: 14,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _endekiseVisible
                                  ? _fmt(_endekise)
                                  : '* * * * * *',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () => setState(
                                () => _rewardVisible = !_rewardVisible,
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    LanguageService.instance.t('reward'),
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(
                                    _rewardVisible
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                    color: Colors.white70,
                                    size: 14,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _rewardVisible ? _fmt(_reward) : '* * * * * *',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceGrid(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
      child: Column(
        children: [
          // Banner with Transaction Details link
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFAA00),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Marquee(
                    text: 'ONE APP FOR ALL YOUR NEEDS!  ',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    scrollAxis: Axis.horizontal,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    blankSpace: 20.0,
                    velocity: 50.0,
                    pauseAfterRound: const Duration(seconds: 1),
                    startPadding: 10.0,
                    accelerationDuration: const Duration(seconds: 1),
                    accelerationCurve: Curves.linear,
                    decelerationDuration: const Duration(milliseconds: 500),
                    decelerationCurve: Curves.easeOut,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    // Navigate to transaction details
                  },
                  child: const Row(
                    children: [
                      Text(
                        'Transaction Details',
                        style: TextStyle(
                          color: Color(0xFF1A7DC4),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.chevron_right,
                        color: Color(0xFF1A7DC4),
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Row 1
          Row(
            children: [
              _serviceItem(
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SendMoneyScreen()),
                  );
                  if (result == true) _loadUser();
                },
                child: _iconBox(
                  Icons.account_balance_wallet_outlined,
                  const Color(0xFF4CAF50),
                ),
                label: LanguageService.instance.t('send_money'),
              ),
              _serviceItem(
                onTap: () {},
                child: _iconBox(Icons.swap_horiz, const Color(0xFF4CAF50)),
                label: LanguageService.instance.t('cash_in_out'),
              ),
              _serviceItem(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AirtimePackageScreen(),
                    ),
                  );
                },
                badge: 'Up to 25%',
                child: _iconBox(
                  Icons.celebration_outlined,
                  const Color(0xFF4CAF50),
                ),
                label: 'Airtime/Buy Package',
              ),
              _serviceItem(
                onTap: () {},
                child: _zemenGebeyaIcon(),
                label: 'Zemen GEBEYA',
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Row 2
          Row(
            children: [
              _serviceItem(
                onTap: () {},
                child: _dashenIcon(),
                label: 'Financial Service With Dashen',
              ),
              _serviceItem(
                onTap: () {},
                child: _cbeIcon(),
                label: 'Financial Service With CBE',
              ),
              _serviceItem(
                onTap: () {},
                child: _slinqeeIcon(),
                label: 'Financial Service with Slinqee',
              ),
              _serviceItem(
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const TransferToBankScreen(),
                    ),
                  );
                  if (result == true) _loadUser();
                },
                child: _iconBox(
                  Icons.account_balance_outlined,
                  const Color(0xFF4CAF50),
                ),
                label: LanguageService.instance.t('transfer_bank'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Row 3 - Additional services
          Row(
            children: [
              _serviceItem(
                onTap: () {},
                child: _customServiceIcon('5Y', const Color(0xFF7CB342)),
                label: 'telebirr 5th year anniversary',
              ),
              _serviceItem(
                onTap: () {},
                child: _customServiceIcon('FA', const Color(0xFFFF9800)),
                label: 'Financial Service with Awash',
              ),
              _serviceItem(
                onTap: () {},
                child: _customServiceIcon('PM', const Color(0xFF4CAF50)),
                label: 'Pay for Merchant',
              ),
              _serviceItem(
                onTap: () {},
                child: _customServiceIcon('EV', const Color(0xFF00BCD4)),
                label: 'teleEV Charging',
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Row 4 - More services
          Row(
            children: [
              _serviceItem(
                onTap: () {},
                child: _customServiceIcon('TP', const Color(0xFF2196F3)),
                label: 'TOLO Payment',
              ),
              _serviceItem(
                onTap: () {},
                child: _customServiceIcon('AT', const Color(0xFF1A7DC4)),
                label: 'AA Traffic Penalty',
              ),
              _serviceItem(
                onTap: () {},
                child: _customServiceIcon('AP', const Color(0xFF9C27B0)),
                label: 'AATMA Parking',
              ),
              _serviceItem(
                onTap: () {},
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.add,
                    color: Color(0xFF4CAF50),
                    size: 24,
                  ),
                ),
                label: 'More',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _serviceItem({
    required VoidCallback onTap,
    required Widget child,
    required String label,
    String? badge,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: child,
                ),
                if (badge != null)
                  Positioned(
                    top: -10,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFAA00),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          badge,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10,
                color: Colors.black87,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconBox(IconData icon, Color color) {
    return Center(child: Icon(icon, color: color, size: 28));
  }

  Widget _customServiceIcon(String text, Color color) {
    return Center(
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // Zemen GEBEYA  dark circle with "HR" text
  Widget _zemenGebeyaIcon() {
    return Center(
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFF1A2E1A),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(
          child: Text(
            'ZG',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // Dashen Bank  blue "A" style logo
  Widget _dashenIcon() {
    return Center(
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFF1A3A6B),
          borderRadius: BorderRadius.circular(6),
        ),
        child: const Center(
          child: Text(
            'DB',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // CBE  golden coin style
  Widget _cbeIcon() {
    return Center(
      child: Container(
        width: 38,
        height: 38,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFFB8860B),
        ),
        child: const Center(
          child: Text(
            'CBE',
            style: TextStyle(
              color: Colors.white,
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // Slinqee  teal text logo
  Widget _slinqeeIcon() {
    return Center(
      child: Container(
        width: 42,
        height: 24,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF00897B), width: 1.5),
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Center(
          child: Text(
            'Slinqee',
            style: TextStyle(
              color: Color(0xFF00897B),
              fontSize: 8,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      height: 110,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [Color(0xFF1A5276), Color(0xFF2E7D32)],
        ),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFE53935),
                      ),
                      child: const Center(
                        child: Text(
                          'S',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      'We will see\nFootball on\nSuperSport',
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Text(
                      'Up to ',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFAA00),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        '35%',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    const Text(
                      ' OFF',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            right: 12,
            top: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A7DC4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'DStv',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Monthly\nmobile data\nwith DStv!',
                  textAlign: TextAlign.right,
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanQR() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const QRScannerScreen()),
            );
          },
          icon: const Icon(Icons.qr_code_scanner, size: 22),
          label: const Text(
            'Scan QR',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1A7DC4),
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    );
  }
}

class _GreenWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    for (int i = 0; i < 8; i++) {
      final path = Path();
      double startY = size.height * 0.1 + i * 30.0;
      path.moveTo(0, startY);
      path.cubicTo(
        size.width * 0.3,
        startY - 20,
        size.width * 0.7,
        startY + 20,
        size.width,
        startY,
      );
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
