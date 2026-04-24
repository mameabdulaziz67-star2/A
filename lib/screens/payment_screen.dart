import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final Set<int> _expanded = {0}; // Utility expanded by default

  static const _categories = [
    _Category(
      title: 'Utility',
      items: [
        _ServiceItem(
          'Pay Ethio telecom Bill',
          Icons.phone_android,
          Color(0xFF4CAF50),
        ),
        _ServiceItem(
          'Electric Utility',
          Icons.electric_bolt,
          Color(0xFF4CAF50),
        ),
        _ServiceItem(
          'Addis Ababa Water utility',
          Icons.water_drop,
          Color(0xFF1A7DC4),
        ),
        _ServiceItem('Water Utility by Derash', Icons.water, Color(0xFF1A7DC4)),
        _ServiceItem(
          'Water Utility by webirr',
          Icons.water_drop,
          Color(0xFF1A7DC4),
        ),
        _ServiceItem('Internet Service', Icons.wifi, Color(0xFF4CAF50)),
        _ServiceItem('W M GENERAL TRADING PLC', Icons.store, Color(0xFF4CAF50)),
        _ServiceItem(
          'Water utility by UniCash',
          Icons.water,
          Color(0xFF00897B),
        ),
        _ServiceItem(
          'Ethiopian Electric Utility',
          Icons.electric_bolt,
          Color(0xFF4CAF50),
        ),
      ],
    ),
    _Category(title: 'Tax and Goverment Service', items: []),
    _Category(title: 'Transport Service', items: []),
    _Category(title: 'Entertainment Service', items: []),
    _Category(title: 'E-commerce', items: []),
    _Category(title: 'Event and Ticketing', items: []),
    _Category(title: 'Education fee', items: []),
    _Category(title: 'New Education fee', items: []),
    _Category(title: 'Fundraising', items: []),
    _Category(title: 'Traffic Penalty', items: []),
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
          'Payment',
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
        padding: const EdgeInsets.all(12),
        children: [
          ...List.generate(_categories.length, (i) {
            final cat = _categories[i];
            final isExpanded = _expanded.contains(i);
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  // Header row
                  InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => setState(() {
                      if (isExpanded) {
                        _expanded.remove(i);
                      } else {
                        _expanded.add(i);
                      }
                    }),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: isExpanded
                            ? const Color(0xFF1A7DC4)
                            : Colors.white,
                        borderRadius: isExpanded && cat.items.isNotEmpty
                            ? const BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12),
                              )
                            : BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            cat.title,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: isExpanded ? Colors.white : Colors.black87,
                            ),
                          ),
                          Icon(
                            isExpanded
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            color: isExpanded ? Colors.white : Colors.black54,
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Grid of items when expanded
                  if (isExpanded && cat.items.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 12,
                              childAspectRatio: 0.75,
                            ),
                        itemCount: cat.items.length,
                        itemBuilder: (context, idx) {
                          final item = cat.items[idx];
                          return GestureDetector(
                            onTap: () {},
                            child: Column(
                              children: [
                                Container(
                                  width: 52,
                                  height: 52,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: item.color.withOpacity(0.12),
                                    border: Border.all(
                                      color: item.color.withOpacity(0.3),
                                    ),
                                  ),
                                  child: Icon(
                                    item.icon,
                                    color: item.color,
                                    size: 26,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.name,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            );
          }),

          // Anniversary banner
          Container(
            height: 110,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: const LinearGradient(
                colors: [Color(0xFFF9F3C0), Color(0xFFD4EDDA)],
              ),
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'telebirr 5th year Anniversary',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Color(0xFF4CAF50),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4CAF50),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'Play the Game and Win Big Reward',
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Campaign time: February 10 - May 10, 2026',
                        style: TextStyle(color: Colors.black45, fontSize: 9),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: 16,
                  top: 10,
                  child: Container(
                    width: 70,
                    height: 70,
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
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Banner dots
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              5,
              (i) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == 0 ? 10 : 8,
                height: i == 0 ? 10 : 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i == 0
                      ? const Color(0xFF4CAF50)
                      : Colors.grey.shade300,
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

class _Category {
  final String title;
  final List<_ServiceItem> items;
  const _Category({required this.title, required this.items});
}

class _ServiceItem {
  final String name;
  final IconData icon;
  final Color color;
  const _ServiceItem(this.name, this.icon, this.color);
}
