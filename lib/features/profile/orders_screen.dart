import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy Orders list
    final orders = [
      {'id': '#DM-98242', 'status': 'Processing', 'date': 'Today', 'total': '₹4,500.00', 'color': Colors.orange, 'icon': Icons.access_time},
      {'id': '#DM-98241', 'status': 'Processing', 'date': 'Oct 24, 2023', 'total': '₹3,953.00', 'color': Colors.orange, 'icon': Icons.access_time},
      {'id': '#DM-97110', 'status': 'Shipped', 'date': 'Oct 18, 2023', 'total': '₹34,200.00', 'color': Colors.blue, 'icon': Icons.local_shipping},
      {'id': '#DM-96504', 'status': 'Delivered', 'date': 'Oct 05, 2023', 'total': '₹2,999.00', 'color': Colors.green, 'icon': Icons.check_circle_outline},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F3F0),
      appBar: AppBar(
        title: const Text('My Orders', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final o = orders[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(o['id'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: (o['color'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(o['icon'] as IconData, size: 14, color: (o['color'] as Color)),
                          const SizedBox(width: 4),
                          Text(
                            o['status'] as String,
                            style: TextStyle(color: (o['color'] as Color), fontWeight: FontWeight.w600, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Divider(height: 1, color: Colors.grey.shade100),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Order Date:', style: TextStyle(color: Colors.grey, fontSize: 13)),
                    Text(o['date'] as String, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total Amount:', style: TextStyle(color: Colors.grey, fontSize: 13)),
                    Text(o['total'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFFFF6A3D))),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
