import 'package:flutter/material.dart';

class AppsScreen extends StatelessWidget {
  const AppsScreen({super.key});

  static const _apps = [
    _AppItem('tele-forum', Icons.forum, Color(0xFF4CAF50)),
    _AppItem('Harambee', Icons.groups, Color(0xFFFFAA00)),
    _AppItem('Familysooq', Icons.storefront, Color(0xFF1A7DC4)),
    _AppItem('iChereta', Icons.info, Color(0xFF7B1FA2)),
    _AppItem('Brana Pay', Icons.payment, Color(0xFF1A5276)),
    _AppItem('SEWASEW CRBT', Icons.music_note, Color(0xFF795548)),
    _AppItem('Flintstone Homes', Icons.home_work, Color(0xFFE53935)),
    _AppItem('Online Employment', Icons.work, Color(0xFF00897B)),
    _AppItem('Marden Honey', Icons.hive, Color(0xFFFFAA00)),
    _AppItem('Abol Jobs', Icons.business_center, Color(0xFF1A5276)),
    _AppItem('ACT Academy', Icons.school, Color(0xFF757575)),
    _AppItem('Fetan Gift', Icons.card_giftcard, Color(0xFFE53935)),
    _AppItem('Mekina', Icons.directions_car, Color(0xFFE53935)),
    _AppItem('teledrive', Icons.cloud, Color(0xFF4CAF50)),
    _AppItem('helaz beauty', Icons.spa, Color(0xFFAD1457)),
    _AppItem('TeleTv', Icons.tv, Color(0xFF1A7DC4)),
    _AppItem('Yene Guzo', Icons.directions_bus, Color(0xFFFFAA00)),
    _AppItem('eQUB', Icons.savings, Color(0xFF1A5276)),
    _AppItem('Lemengede', Icons.business, Color(0xFF1A7DC4)),
    _AppItem('Elff Plus', Icons.eco, Color(0xFF4CAF50)),
    _AppItem('telewin', Icons.videogame_asset, Color(0xFF4CAF50)),
    _AppItem('hahuzon', Icons.circle, Color(0xFF1A5276)),
    _AppItem('Deje Shop', Icons.shopping_bag, Color(0xFF1A7DC4)),
    _AppItem('Ethio Legal Shield Law Firm', Icons.gavel, Color(0xFF1A7DC4)),
    _AppItem('Dire Dawa Digital ID', Icons.badge, Color(0xFF757575)),
    _AppItem('Semayline', Icons.apartment, Color(0xFF1A5276)),
    _AppItem('HUWAA', Icons.layers, Color(0xFF4CAF50)),
    _AppItem('Hello Beg', Icons.local_offer, Color(0xFFFFAA00)),
    _AppItem('Get Rest', Icons.hotel, Color(0xFF4CAF50)),
    _AppItem(
      'Shaggar City Transport Office',
      Icons.directions_transit,
      Color(0xFF795548),
    ),
    _AppItem('Meri Spare Parts', Icons.build, Color(0xFFE53935)),
    _AppItem('Ethio Lottery', Icons.casino, Color(0xFF1A5276)),
    _AppItem('CommercePal', Icons.store, Color(0xFF4CAF50)),
    _AppItem('Virtual Equb', Icons.account_balance_wallet, Color(0xFF1A5276)),
    _AppItem('Seregela', Icons.pets, Color(0xFFFFAA00)),
    _AppItem('etdemy Learning Platform', Icons.menu_book, Color(0xFF1A7DC4)),
    _AppItem('Awud', Icons.apps, Color(0xFF4CAF50)),
    _AppItem('ABC CAR RENTAL', Icons.car_rental, Color(0xFF757575)),
    _AppItem('Menged', Icons.map, Color(0xFF1A5276)),
    _AppItem('Zmall', Icons.shopping_cart, Color(0xFFE53935)),
    _AppItem('Lekfel', Icons.local_taxi, Color(0xFFFFAA00)),
    _AppItem('Suqe Store', Icons.storefront, Color(0xFFE53935)),
    _AppItem('E-Services', Icons.star, Color(0xFF1A5276)),
    _AppItem('RIDE', Icons.directions_car, Color(0xFFFFAA00)),
    _AppItem('Public Transport', Icons.directions_bus, Color(0xFF757575)),
    _AppItem('Hulu beje', Icons.local_offer, Color(0xFFE53935)),
    _AppItem('WebSprix', Icons.web, Color(0xFF1A5276)),
    _AppItem('Zmall', Icons.shopping_cart, Color(0xFFE53935)),
    _AppItem('Digital Equb', Icons.savings, Color(0xFF4CAF50)),
    _AppItem('Ashewa', Icons.eco, Color(0xFF4CAF50)),
    _AppItem('Guzo Go', Icons.directions, Color(0xFF1A5276)),
    _AppItem('ACT American', Icons.school, Color(0xFF757575)),
    _AppItem('AfroRead', Icons.menu_book, Color(0xFF795548)),
    _AppItem('SHOFER', Icons.local_shipping, Color(0xFF4CAF50)),
    _AppItem('EDR Ticket Booking', Icons.train, Color(0xFF757575)),
    _AppItem('teledrive', Icons.cloud, Color(0xFF4CAF50)),
    _AppItem(
      'Zemen GEBEYA Dispatcher',
      Icons.local_shipping,
      Color(0xFF1A5276),
    ),
    _AppItem('Qetero', Icons.circle, Color(0xFFE91E8C)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4CAF50),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Apps',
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
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.9,
              ),
              itemCount: _apps.length,
              itemBuilder: (context, index) {
                final app = _apps[index];
                return _AppCard(app: app);
              },
            ),
          ),
          // Anniversary banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFF9C4), Color(0xFFE8F5E9)],
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'telebirr 5th year Anniversary',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Color(0xFF4CAF50),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Play the Game and Win Big Reward',
                        style: TextStyle(fontSize: 11, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFFFAA00),
                  ),
                  child: const Center(
                    child: Text(
                      '5th',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AppCard extends StatelessWidget {
  final _AppItem app;
  const _AppCard({required this.app});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: app.color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(app.icon, color: app.color, size: 28),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text(
                app.name,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, color: Colors.black87),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppItem {
  final String name;
  final IconData icon;
  final Color color;
  const _AppItem(this.name, this.icon, this.color);
}
