// import 'package:flutter/material.dart';
// import 'package:bhagvati_arts/features/cart/cart.dart';
// import 'package:bhagvati_arts/shared/custom_bottom_nav_bar.dart';
// import 'package:bhagvati_arts/features/profile/settings_screen.dart';

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});

//   static const _orange = Color(0xFFFF6A3D);
//   static const _bgLight = Color(0xFFFFF5F2);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F3F0),
//       body: SafeArea(
//         child: Column(
//           children: [
//             _buildAppBar(context),
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     _buildProfileHero(),
//                     const SizedBox(height: 12),
//                     _buildAccountSettings(),
//                     const SizedBox(height: 12),
//                     _buildDeliveryAddresses(),
//                     const SizedBox(height: 12),
//                     _buildRecentOrders(),
//                     const SizedBox(height: 12),
//                     _buildSignOut(context),
//                     const SizedBox(height: 12),
//                     _buildFooter(),
//                     const SizedBox(height: 16),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: const CustomBottomNavBar(currentIndex: 3),
//     );
//   }

//   // ── App Bar ────────────────────────────────────────────────────────────────
//   Widget _buildAppBar(BuildContext context) {
//     return Container(
//       color: Colors.white,
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Row(
//         children: [
//           const Text(
//             'My Profile',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w800,
//               color: Colors.black87,
//             ),
//           ),
//           const Spacer(),
//           Stack(
//             clipBehavior: Clip.none,
//             children: [
//               IconButton(
//                 icon: const Icon(
//                   Icons.shopping_cart_outlined,
//                   color: Colors.black87,
//                   size: 24,
//                 ),
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => const CheckoutScreen()),
//                   );
//                 },
//               ),
//               Positioned(
//                 right: 6,
//                 top: 6,
//                 child: Container(
//                   width: 16,
//                   height: 16,
//                   decoration: const BoxDecoration(
//                     color: _orange,
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Center(
//                     child: Text(
//                       '2',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 9,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           IconButton(
//             icon: const Icon(
//               Icons.settings_outlined,
//               color: Colors.black87,
//               size: 24,
//             ),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => const SettingsScreen()),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   // ── Profile Hero ───────────────────────────────────────────────────────────
//   Widget _buildProfileHero() {
//     return Container(
//       width: double.infinity,
//       color: Colors.white,
//       padding: const EdgeInsets.symmetric(vertical: 28),
//       child: Column(
//         children: [
//           // Avatar
//           Stack(
//             children: [
//               Container(
//                 width: 84,
//                 height: 84,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   border: Border.all(color: Colors.white, width: 3),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.12),
//                       blurRadius: 12,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                   color: Colors.grey.shade200,
//                 ),
//                 child: ClipOval(
//                   child: Image.asset(
//                     'assets/avatar.jpg',
//                     fit: BoxFit.cover,
//                     errorBuilder: (_, __, ___) => Container(
//                       color: const Color(0xFFFFE0D6),
//                       child: const Icon(
//                         Icons.person_rounded,
//                         size: 44,
//                         color: _orange,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               // Online dot
//               Positioned(
//                 bottom: 4,
//                 right: 4,
//                 child: Container(
//                   width: 14,
//                   height: 14,
//                   decoration: BoxDecoration(
//                     color: Colors.green,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: Colors.white, width: 2),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),

//           // Name
//           const Text(
//             'Arjun Sharma',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w800,
//               color: Colors.black87,
//             ),
//           ),
//           const SizedBox(height: 4),

//           // Email
//           Text(
//             'arjun.sharma@wholesale.com',
//             style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
//           ),
//           const SizedBox(height: 12),

//           // Badge
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
//             decoration: BoxDecoration(
//               color: _orange,
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: const Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(Icons.verified_rounded, color: Colors.white, size: 14),
//                 SizedBox(width: 6),
//                 Text(
//                   'Wholesale Partner',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 12,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           const SizedBox(height: 20),

//           // Stats
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               _statItem('24', 'TOTAL ORDERS'),
//               Container(
//                 width: 1,
//                 height: 36,
//                 color: Colors.grey.shade200,
//                 margin: const EdgeInsets.symmetric(horizontal: 32),
//               ),
//               _statItem('1,240', 'BONUS UNITS'),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _statItem(String value, String label) {
//     return Column(
//       children: [
//         Text(
//           value,
//           style: const TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.w800,
//             color: _orange,
//           ),
//         ),
//         const SizedBox(height: 2),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 10,
//             fontWeight: FontWeight.w600,
//             color: Colors.grey.shade500,
//             letterSpacing: 0.4,
//           ),
//         ),
//       ],
//     );
//   }

//   // ── Account Settings ───────────────────────────────────────────────────────
//   Widget _buildAccountSettings() {
//     final items = [
//       _SettingItem(
//         icon: Icons.person_outline_rounded,
//         title: 'Profile Information',
//         subtitle: 'Update your name, email and GST',
//       ),
//       _SettingItem(
//         icon: Icons.lock_outline_rounded,
//         title: 'Password & Security',
//         subtitle: 'Manage your access and 2FA',
//       ),
//       _SettingItem(
//         icon: Icons.notifications_none_rounded,
//         title: 'Notification Settings',
//         subtitle: 'Orders, Promos and Wholesale alerts',
//       ),
//     ];

//     return _sectionCard(
//       child: Column(
//         children: [
//           _sectionHeader('Account Settings', 'Edit All'),
//           const SizedBox(height: 4),
//           ...items.map((item) => _settingRow(item)),
//         ],
//       ),
//     );
//   }

//   Widget _settingRow(_SettingItem item) {
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 10),
//           child: Row(
//             children: [
//               Container(
//                 width: 38,
//                 height: 38,
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade100,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Icon(item.icon, size: 20, color: Colors.grey.shade600),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       item.title,
//                       style: const TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       item.subtitle,
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.grey.shade500,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Icon(
//                 Icons.chevron_right_rounded,
//                 size: 20,
//                 color: Colors.grey.shade400,
//               ),
//             ],
//           ),
//         ),
//         if (item != _dummyLast) Divider(height: 1, color: Colors.grey.shade100),
//       ],
//     );
//   }

//   // ── Delivery Addresses ─────────────────────────────────────────────────────
//   Widget _buildDeliveryAddresses() {
//     return _sectionCard(
//       child: Column(
//         children: [
//           _sectionHeader(
//             'Delivery Addresses',
//             null,
//             trailing: _outlineButton('+ Add New', () {}),
//           ),
//           const SizedBox(height: 12),

//           // Main Warehouse
//           _addressCard(
//             icon: Icons.home_outlined,
//             title: 'Main Warehouse',
//             address:
//                 'Plot 42, Sector 18, Industrial Area,\nGurgaon, Haryana - 122001',
//             isDefault: true,
//             showRemove: true,
//           ),

//           const SizedBox(height: 10),

//           // Branch Office
//           _addressCard(
//             icon: Icons.location_on_outlined,
//             title: 'Branch Office',
//             address: 'Unit 7, Apex Mall, LBS Marg, Kurla West, Mumbai - 400070',
//             isDefault: false,
//             showRemove: false,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _addressCard({
//     required IconData icon,
//     required String title,
//     required String address,
//     required bool isDefault,
//     required bool showRemove,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: isDefault ? _bgLight : Colors.grey.shade50,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: isDefault ? _orange.withOpacity(0.25) : Colors.grey.shade200,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(
//                 icon,
//                 size: 18,
//                 color: isDefault ? _orange : Colors.grey.shade600,
//               ),
//               const SizedBox(width: 8),
//               Expanded(
//                 child: Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w700,
//                     color: Colors.black87,
//                   ),
//                 ),
//               ),
//               if (isDefault)
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 8,
//                     vertical: 3,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.green.shade50,
//                     borderRadius: BorderRadius.circular(8),
//                     border: Border.all(color: Colors.green.shade200),
//                   ),
//                   child: Text(
//                     'Default',
//                     style: TextStyle(
//                       fontSize: 10,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.green.shade700,
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           Text(
//             address,
//             style: TextStyle(
//               fontSize: 12,
//               color: Colors.grey.shade600,
//               height: 1.5,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Row(
//             children: [
//               _textIconButton(
//                 Icons.edit_outlined,
//                 'Edit',
//                 Colors.grey.shade600,
//               ),
//               if (showRemove) ...[
//                 const SizedBox(width: 16),
//                 _textIconButton(
//                   Icons.delete_outline_rounded,
//                   'Remove',
//                   Colors.red,
//                 ),
//               ],
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _textIconButton(IconData icon, String label, Color color) {
//     return GestureDetector(
//       onTap: () {},
//       child: Row(
//         children: [
//           Icon(icon, size: 14, color: color),
//           const SizedBox(width: 4),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 12,
//               color: color,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── Recent Orders ──────────────────────────────────────────────────────────
//   Widget _buildRecentOrders() {
//     final orders = [
//       _Order(
//         id: '#DM-98241',
//         status: 'Processing',
//         statusIcon: Icons.access_time_rounded,
//         statusColor: Colors.orange,
//         date: 'Oct 24, 2023',
//         items: 95,
//         total: '₹3,953.00',
//         bonus: '+9 Units Extra',
//       ),
//       _Order(
//         id: '#DM-97110',
//         status: 'Shipped',
//         statusIcon: Icons.local_shipping_outlined,
//         statusColor: Colors.blue,
//         date: 'Oct 18, 2023',
//         items: 1200,
//         total: '₹34,200.00',
//         bonus: '+150 Units Extra',
//       ),
//       _Order(
//         id: '#DM-96504',
//         status: 'Delivered',
//         statusIcon: Icons.check_circle_outline_rounded,
//         statusColor: Colors.green,
//         date: 'Oct 05, 2023',
//         items: 100,
//         total: '₹2,999.00',
//         bonus: '+10 Units Extra',
//       ),
//     ];

//     return _sectionCard(
//       child: Column(
//         children: [
//           _sectionHeader('Recent Orders', 'View All'),
//           const SizedBox(height: 8),
//           ...orders
//               .map(
//                 (o) => Padding(
//                   padding: const EdgeInsets.only(bottom: 10),
//                   child: _orderCard(o),
//                 ),
//               )
//               .toList(),
//         ],
//       ),
//     );
//   }

//   Widget _orderCard(_Order order) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // ORDER ID + Status
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'ORDER ID',
//                     style: TextStyle(
//                       fontSize: 9,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.grey.shade400,
//                       letterSpacing: 0.5,
//                     ),
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     order.id,
//                     style: const TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w800,
//                       color: Colors.black87,
//                     ),
//                   ),
//                 ],
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 10,
//                   vertical: 5,
//                 ),
//                 decoration: BoxDecoration(
//                   color: order.statusColor.withOpacity(0.10),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(order.statusIcon, size: 12, color: order.statusColor),
//                     const SizedBox(width: 5),
//                     Text(
//                       order.status,
//                       style: TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.w600,
//                         color: order.statusColor,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 10),
//           Divider(height: 1, color: Colors.grey.shade100),
//           const SizedBox(height: 10),

//           // Date + Items
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Placed on ${order.date}',
//                 style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
//               ),
//               Text(
//                 '${order.items} Items',
//                 style: const TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 8),

//           // Total + Bonus
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Total Paid',
//                     style: TextStyle(fontSize: 10, color: Colors.grey.shade400),
//                   ),
//                   Text(
//                     order.total,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w800,
//                       color: Colors.black87,
//                     ),
//                   ),
//                 ],
//               ),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Text(
//                     'WHOLESALE BONUS',
//                     style: TextStyle(
//                       fontSize: 9,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.grey.shade400,
//                       letterSpacing: 0.4,
//                     ),
//                   ),
//                   Text(
//                     order.bonus,
//                     style: const TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w700,
//                       color: _orange,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),

//           const SizedBox(height: 10),
//           Divider(height: 1, color: Colors.grey.shade100),
//           const SizedBox(height: 10),

//           // Download Invoice
//           GestureDetector(
//             onTap: () {},
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.download_rounded, size: 16, color: _orange),
//                 const SizedBox(width: 6),
//                 const Text(
//                   'Download PDF Invoice',
//                   style: TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w600,
//                     color: _orange,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── Sign Out ───────────────────────────────────────────────────────────────
//   Widget _buildSignOut(BuildContext context) {
//     return _sectionCard(
//       child: GestureDetector(
//         onTap: () {},
//         child: const Padding(
//           padding: EdgeInsets.symmetric(vertical: 4),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.logout_rounded, size: 18, color: Colors.black54),
//               SizedBox(width: 8),
//               Text(
//                 'Sign Out',
//                 style: TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black54,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ── Footer ─────────────────────────────────────────────────────────────────
//   Widget _buildFooter() {
//     return Text(
//       'DecorMart v2.4.0  •  Logged in from Gurgaon, IN',
//       style: TextStyle(fontSize: 11, color: Colors.grey.shade400),
//     );
//   }

//   // ── Bottom Nav ─────────────────────────────────────────────────────────────

//   // ── Shared helpers ─────────────────────────────────────────────────────────
//   Widget _sectionCard({required Widget child}) {
//     return Container(
//       width: double.infinity,
//       margin: const EdgeInsets.symmetric(horizontal: 16),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.04),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: child,
//     );
//   }

//   Widget _sectionHeader(String title, String? linkText, {Widget? trailing}) {
//     return Row(
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w800,
//             color: Colors.black87,
//           ),
//         ),
//         const Spacer(),
//         if (trailing != null) trailing,
//         if (linkText != null)
//           GestureDetector(
//             onTap: () {},
//             child: Text(
//               linkText,
//               style: const TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w600,
//                 color: _orange,
//               ),
//             ),
//           ),
//       ],
//     );
//   }

//   Widget _outlineButton(String label, VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         decoration: BoxDecoration(
//           border: Border.all(color: _orange),
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Text(
//           label,
//           style: const TextStyle(
//             fontSize: 12,
//             fontWeight: FontWeight.w600,
//             color: _orange,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ── Models ─────────────────────────────────────────────────────────────────
// // Dummy sentinel for divider logic
// final _dummyLast = _SettingItem(
//   icon: Icons.notifications_none_rounded,
//   title: 'Notification Settings',
//   subtitle: 'Orders, Promos and Wholesale alerts',
// );

// class _SettingItem {
//   final IconData icon;
//   final String title;
//   final String subtitle;
//   const _SettingItem({
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//   });
// }

// class _Order {
//   final String id, status, date, total, bonus;
//   final int items;
//   final IconData statusIcon;
//   final Color statusColor;
//   const _Order({
//     required this.id,
//     required this.status,
//     required this.statusIcon,
//     required this.statusColor,
//     required this.date,
//     required this.items,
//     required this.total,
//     required this.bonus,
//   });
// }

import 'package:flutter/material.dart';
import 'package:bhagvati_arts/features/cart/cart.dart';
import 'package:bhagvati_arts/shared/custom_bottom_nav_bar.dart';
import 'package:bhagvati_arts/features/profile/settings_screen.dart';
import 'package:bhagvati_arts/features/profile/orders_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _orange = Color(0xFFFF6A3D);
  static const _bgLight = Color(0xFFFFF5F2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3F0),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildProfileHero(),
                    const SizedBox(height: 12),
                    _buildAccountSettings(),
                    const SizedBox(height: 12),
                    _buildDeliveryAddresses(),
                    const SizedBox(height: 12),
                    _buildRecentOrders(),
                    const SizedBox(height: 12),
                    _buildSignOut(),
                    const SizedBox(height: 12),
                    _buildFooter(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 3),
    );
  }

  // ── App Bar ────────────────────────────────────────────────────────────────
  Widget _buildAppBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Text(
            'My Profile',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Colors.black87,
            ),
          ),
          const Spacer(),
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.shopping_cart_outlined,
                  color: Colors.black87,
                  size: 24,
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CheckoutScreen()),
                ),
              ),
              Positioned(
                right: 6,
                top: 6,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(
                    color: _orange,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    '2',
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
          IconButton(
            icon: const Icon(
              Icons.settings_outlined,
              color: Colors.black87,
              size: 24,
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
    );
  }

  // ── Profile Hero ───────────────────────────────────────────────────────────
  Widget _buildProfileHero() {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                  color: Colors.grey.shade200,
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/avatar.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFFFFE0D6),
                      child: const Icon(
                        Icons.person_rounded,
                        size: 44,
                        color: _orange,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 4,
                right: 4,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Arjun Sharma',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'arjun.sharma@wholesale.com',
            style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: _orange,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.verified_rounded, color: Colors.white, size: 14),
                SizedBox(width: 6),
                Text(
                  'Wholesale Partner',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _statItem('24', 'TOTAL ORDERS'),
              Container(
                width: 1,
                height: 36,
                color: Colors.grey.shade200,
                margin: const EdgeInsets.symmetric(horizontal: 32),
              ),
              _statItem('1,240', 'BONUS UNITS'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: _orange,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade500,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }

  // ── Account Settings ───────────────────────────────────────────────────────
  Widget _buildAccountSettings() {
    final items = [
      _SettingItem(
        icon: Icons.person_outline_rounded,
        title: 'Profile Information',
        subtitle: 'Update your name, email and GST',
      ),
      _SettingItem(
        icon: Icons.lock_outline_rounded,
        title: 'Password & Security',
        subtitle: 'Manage your access and 2FA',
      ),
      _SettingItem(
        icon: Icons.notifications_none_rounded,
        title: 'Notification Settings',
        subtitle: 'Orders, Promos and Wholesale alerts',
      ),
    ];

    return _sectionCard(
      child: Column(
        children: [
          _sectionHeader(
            'Account Settings',
            linkText: 'Edit All',
            onLinkTap: () {},
          ),
          const SizedBox(height: 4),
          ...List.generate(items.length, (i) {
            final item = items[i];
            final isLast = i == items.length - 1;
            return Column(
              children: [
                _settingRow(item),
                if (!isLast) Divider(height: 1, color: Colors.grey.shade100),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _settingRow(_SettingItem item) {
    return GestureDetector(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(item.icon, size: 20, color: Colors.grey.shade600),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }

  // ── Delivery Addresses ─────────────────────────────────────────────────────
  Widget _buildDeliveryAddresses() {
    return _sectionCard(
      child: Column(
        children: [
          _sectionHeader(
            'Delivery Addresses',
            trailing: _outlineButton('+ Add New', () {}),
          ),
          const SizedBox(height: 12),
          _addressCard(
            icon: Icons.home_outlined,
            title: 'Main Warehouse',
            address:
                'Plot 42, Sector 18, Industrial Area,\nGurgaon, Haryana - 122001',
            isDefault: true,
            showRemove: true,
          ),
          const SizedBox(height: 10),
          _addressCard(
            icon: Icons.location_on_outlined,
            title: 'Branch Office',
            address: 'Unit 7, Apex Mall, LBS Marg, Kurla West, Mumbai - 400070',
            isDefault: false,
            showRemove: false,
          ),
        ],
      ),
    );
  }

  Widget _addressCard({
    required IconData icon,
    required String title,
    required String address,
    required bool isDefault,
    required bool showRemove,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDefault ? _bgLight : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDefault ? _orange.withOpacity(0.25) : Colors.grey.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 18,
                color: isDefault ? _orange : Colors.grey.shade600,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ),
              if (isDefault)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green.shade200),
                  ),
                  child: Text(
                    'Default',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Colors.green.shade700,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            address,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _textIconButton(
                Icons.edit_outlined,
                'Edit',
                Colors.grey.shade600,
              ),
              if (showRemove) ...[
                const SizedBox(width: 16),
                _textIconButton(
                  Icons.delete_outline_rounded,
                  'Remove',
                  Colors.red,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _textIconButton(IconData icon, String label, Color color) {
    return GestureDetector(
      onTap: () {},
      child: Row(
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ── Recent Orders ──────────────────────────────────────────────────────────
  Widget _buildRecentOrders() {
    final orders = [
      _Order(
        id: '#DM-98241',
        status: 'Processing',
        statusIcon: Icons.access_time_rounded,
        statusColor: Colors.orange,
        date: 'Oct 24, 2023',
        items: 95,
        total: '₹3,953.00',
        bonus: '+9 Units Extra',
      ),
      _Order(
        id: '#DM-97110',
        status: 'Shipped',
        statusIcon: Icons.local_shipping_outlined,
        statusColor: Colors.blue,
        date: 'Oct 18, 2023',
        items: 1200,
        total: '₹34,200.00',
        bonus: '+150 Units Extra',
      ),
      _Order(
        id: '#DM-96504',
        status: 'Delivered',
        statusIcon: Icons.check_circle_outline_rounded,
        statusColor: Colors.green,
        date: 'Oct 05, 2023',
        items: 100,
        total: '₹2,999.00',
        bonus: '+10 Units Extra',
      ),
    ];

    return _sectionCard(
      child: Column(
        children: [
          _sectionHeader(
            'Recent Orders',
            linkText: 'View All',
            // ✅ Navigates to OrdersScreen and replaces the current route
            onLinkTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const OrdersScreen()),
            ),
          ),
          const SizedBox(height: 8),
          ...orders.map(
            (o) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _orderCard(o),
            ),
          ),
        ],
      ),
    );
  }

  Widget _orderCard(_Order order) {
    return Container(
      padding: const EdgeInsets.all(14),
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ORDER ID',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade400,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    order.id,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: order.statusColor.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(order.statusIcon, size: 12, color: order.statusColor),
                    const SizedBox(width: 5),
                    Text(
                      order.status,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: order.statusColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Divider(height: 1, color: Colors.grey.shade100),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Placed on ${order.date}',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
              ),
              Text(
                '${order.items} Items',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Paid',
                    style: TextStyle(fontSize: 10, color: Colors.grey.shade400),
                  ),
                  Text(
                    order.total,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'WHOLESALE BONUS',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade400,
                      letterSpacing: 0.4,
                    ),
                  ),
                  Text(
                    order.bonus,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: _orange,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Divider(height: 1, color: Colors.grey.shade100),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.download_rounded, size: 16, color: _orange),
                const SizedBox(width: 6),
                const Text(
                  'Download PDF Invoice',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _orange,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Sign Out ───────────────────────────────────────────────────────────────
  Widget _buildSignOut() {
    return _sectionCard(
      child: GestureDetector(
        onTap: () => _confirmSignOut(),
        child: const Padding(
          padding: EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout_rounded, size: 18, color: Colors.black54),
              SizedBox(width: 8),
              Text(
                'Sign Out',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmSignOut() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Sign Out',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: clear auth state & navigate to login
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _orange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Sign Out',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  // ── Footer ─────────────────────────────────────────────────────────────────
  Widget _buildFooter() {
    return Text(
      'DecorMart v2.4.0  •  Logged in from Gurgaon, IN',
      style: TextStyle(fontSize: 11, color: Colors.grey.shade400),
    );
  }

  // ── Shared Helpers ─────────────────────────────────────────────────────────
  Widget _sectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  // ✅ Refactored: no more sentinel object hack — uses a clean callback
  Widget _sectionHeader(
    String title, {
    String? linkText,
    VoidCallback? onLinkTap,
    Widget? trailing,
  }) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: Colors.black87,
          ),
        ),
        const Spacer(),
        if (trailing != null) trailing,
        if (linkText != null)
          GestureDetector(
            onTap: onLinkTap,
            child: Text(
              linkText,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: _orange,
              ),
            ),
          ),
      ],
    );
  }

  Widget _outlineButton(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(color: _orange),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: _orange,
          ),
        ),
      ),
    );
  }
}

// ── Models ─────────────────────────────────────────────────────────────────
class _SettingItem {
  final IconData icon;
  final String title;
  final String subtitle;
  const _SettingItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}

class _Order {
  final String id, status, date, total, bonus;
  final int items;
  final IconData statusIcon;
  final Color statusColor;
  const _Order({
    required this.id,
    required this.status,
    required this.statusIcon,
    required this.statusColor,
    required this.date,
    required this.items,
    required this.total,
    required this.bonus,
  });
}
