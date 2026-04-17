import 'package:flutter/material.dart';
import 'package:bhagvati_arts/shared/custom_bottom_nav_bar.dart';
import 'package:bhagvati_arts/features/checkout/order_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  static const _orange = Color(0xFFFF6A3D);
  static const _bgLight = Color(0xFFFFF5F2);

  int _selectedPayment = 0; // 0=UPI, 1=Card, 2=NetBanking, 3=COD

  // ── Cart items ─────────────────────────────────────────────────────────────
  final List<_CartItem> _items = [
    _CartItem(
      name: 'Elegant Floral Wall Poste - Gold Foil',
      sku: 'DM-WP-001',
      price: 1350,
      perUnit: 45,
      bonus: 4,
      image: 'assets/images/image1.jpg',
      qty: 1,
    ),
    _CartItem(
      name: 'LED Fairy Lights - Warm White (10m)',
      sku: 'DM-LT-042',
      price: 2000,
      perUnit: 50,
      bonus: 5,
      image: 'assets/images/AF.png',
      qty: 1,
    ),
  ];

  // ── Payment options ────────────────────────────────────────────────────────
  final List<_PaymentOption> _paymentOptions = const [
    _PaymentOption(
        icon: Icons.phone_android_rounded, label: 'UPI (Instant Settlement)'),
    _PaymentOption(
        icon: Icons.credit_card_rounded, label: 'Credit Card / Debit Card'),
    _PaymentOption(icon: Icons.language_rounded, label: 'Net Banking'),
    _PaymentOption(
        icon: Icons.language_rounded, label: 'COD ( Cash on Delivery )'),
  ];

  int get _subtotal => _items.fold(0, (s, i) => s + i.price * i.qty);
  int get _gst => (_subtotal * 0.18).round();
  int get _total => _subtotal + _gst;

  void _updateQty(int index, int delta) {
    setState(() {
      final newQty = _items[index].qty + delta;
      if (newQty >= 1) _items[index] = _items[index].copyWith(qty: newQty);
    });
  }

  void _removeItem(int index) {
    setState(() => _items.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3F0),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    _buildDeliveryAddress(),
                    const SizedBox(height: 12),
                    _buildItemsInOrder(),
                    const SizedBox(height: 12),
                    _buildWholesaleReward(),
                    const SizedBox(height: 12),
                    _buildBillingDetails(),
                    const SizedBox(height: 12),
                    _buildPaymentMethods(),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 2),
    );
  }

  // ── App Bar ────────────────────────────────────────────────────────────────
  Widget _buildAppBar(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              'assets/images/logo.jpeg',
              height: 32,
              width: 32,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: _orange.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child:
                    const Icon(Icons.store_rounded, color: _orange, size: 18),
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'Checkout',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: Colors.black87,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.close_rounded,
                  size: 18, color: Colors.grey.shade600),
            ),
          ),
        ],
      ),
    );
  }

  // ── Delivery Address ───────────────────────────────────────────────────────
  Widget _buildDeliveryAddress() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on_rounded, color: _orange, size: 18),
              const SizedBox(width: 6),
              const Text(
                'Delivery Address',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Colors.black87,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  'Change',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _orange,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _bgLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _orange.withOpacity(0.2)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.location_on_outlined, color: _orange, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'Creative Studio HQ',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'Work',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: Colors.orange.shade800,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '4th Floor, Apex Business Park, MG Road,\nBangalore, Karnataka - 560001',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      RichText(
                        text: TextSpan(
                          style: TextStyle(
                              fontSize: 12, color: Colors.grey.shade600),
                          children: const [
                            TextSpan(
                              text: 'Contact: ',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87),
                            ),
                            TextSpan(text: '+91 98765 43210'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.edit_outlined,
                    size: 16, color: Colors.grey.shade400),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Items In Order ─────────────────────────────────────────────────────────
  Widget _buildItemsInOrder() {
    return _card(
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.shopping_cart_outlined,
                  color: _orange, size: 18),
              const SizedBox(width: 6),
              const Text(
                'Items In Order',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Colors.black87,
                ),
              ),
              const Spacer(),
              Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: _orange,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${_items.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...List.generate(_items.length, (i) {
            if (i > 0) {
              return Column(
                children: [
                  Divider(height: 20, color: Colors.grey.shade100),
                  _buildCartItem(i),
                ],
              );
            }
            return _buildCartItem(i);
          }),
        ],
      ),
    );
  }

  Widget _buildCartItem(int i) {
    final item = _items[i];
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            item.image,
            width: 72,
            height: 72,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.image_outlined,
                  color: Colors.grey.shade400, size: 28),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                        height: 1.3,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  GestureDetector(
                    onTap: () => _removeItem(i),
                    child: Icon(Icons.delete_outline_rounded,
                        size: 18, color: Colors.grey.shade400),
                  ),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                'SKU: ${item.sku}',
                style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    '₹${item.price}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: _orange,
                    ),
                  ),
                  Text(
                    ' / ${item.perUnit} Units',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Bonus chip
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.card_giftcard_rounded,
                            size: 12, color: Colors.blue.shade600),
                        const SizedBox(width: 4),
                        Text(
                          '+${item.bonus} Bonus',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Qty controls
                  Row(
                    children: [
                      _qtyButton(
                        Icons.remove,
                        () => _updateQty(i, -1),
                      ),
                      Container(
                        width: 32,
                        alignment: Alignment.center,
                        child: Text(
                          '${item.qty}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      _qtyButton(
                        Icons.add,
                        () => _updateQty(i, 1),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: Colors.black87),
      ),
    );
  }

  // ── Wholesale Reward Banner ────────────────────────────────────────────────
  Widget _buildWholesaleReward() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.cyan.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.cyan.shade200),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.cyan.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.card_giftcard_rounded,
                color: Colors.cyan.shade700, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'WHOLESALE REWARD',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    color: Colors.cyan.shade700,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                    children: [
                      const TextSpan(text: 'You are unlocking '),
                      TextSpan(
                        text: '100 extra units',
                        style: TextStyle(
                          color: _orange,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const TextSpan(text: ' absolutely free!'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Billing Details ────────────────────────────────────────────────────────
  Widget _buildBillingDetails() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.receipt_long_outlined, color: _orange, size: 18),
              SizedBox(width: 6),
              Text(
                'Billing Details',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _billingRow('Items Subtotal', '₹$_subtotal'),
          const SizedBox(height: 8),
          _billingRow('GST (18%)', '₹$_gst', valueColor: _orange),
          const SizedBox(height: 8),
          Row(
            children: [
              Text('Shipping Fee',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
              const SizedBox(width: 4),
              Icon(Icons.local_shipping_outlined,
                  size: 14, color: Colors.grey.shade400),
              const Spacer(),
              const Text(
                'FREE DELIVERY',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          Divider(height: 24, color: Colors.grey.shade200),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'NET PAYABLE',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                      letterSpacing: 0.4,
                    ),
                  ),
                  Text(
                    'All taxes included',
                    style: TextStyle(fontSize: 10, color: Colors.grey.shade400),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                '₹$_total',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _billingRow(String label, String value, {Color? valueColor}) {
    return Row(
      children: [
        Text(label,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: valueColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }

  // ── Payment Methods ────────────────────────────────────────────────────────
  Widget _buildPaymentMethods() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.credit_card_rounded, color: _orange, size: 18),
              SizedBox(width: 6),
              Text(
                'Choose Payment Method',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...List.generate(
            _paymentOptions.length,
            (i) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _paymentTile(i),
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentTile(int i) {
    final opt = _paymentOptions[i];
    final selected = _selectedPayment == i;

    return GestureDetector(
      onTap: () => setState(() => _selectedPayment = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: selected ? _bgLight : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? _orange : Colors.grey.shade200,
            width: selected ? 1.8 : 1.2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color:
                    selected ? _orange.withOpacity(0.12) : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                opt.icon,
                size: 18,
                color: selected ? _orange : Colors.grey.shade500,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                opt.label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            // Radio
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? _orange : Colors.grey.shade300,
                  width: 2,
                ),
                color: selected ? _orange : Colors.transparent,
              ),
              child: selected
                  ? const Icon(Icons.circle, size: 8, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  // ── Bottom Bar ─────────────────────────────────────────────────────────────
  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'TOTAL ORDER',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade500,
                  letterSpacing: 0.4,
                ),
              ),
              Text(
                '₹$_total',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const OrderSuccessScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _orange,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                child: const Text(
                  'Confirm Order',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


  // ── Shared card wrapper ────────────────────────────────────────────────────
  Widget _card({required Widget child}) {
    return Container(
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
}

// ── Models ─────────────────────────────────────────────────────────────────
class _CartItem {
  final String name, sku, image;
  final int price, perUnit, bonus;
  int qty;

  _CartItem({
    required this.name,
    required this.sku,
    required this.image,
    required this.price,
    required this.perUnit,
    required this.bonus,
    required this.qty,
  });

  _CartItem copyWith({int? qty}) => _CartItem(
        name: name,
        sku: sku,
        image: image,
        price: price,
        perUnit: perUnit,
        bonus: bonus,
        qty: qty ?? this.qty,
      );
}

class _PaymentOption {
  final IconData icon;
  final String label;
  const _PaymentOption({required this.icon, required this.label});
}
