import 'package:flutter/material.dart';
import 'package:bhagvati_arts/features/products/home_screen.dart';

class BuyerTypeScreen extends StatefulWidget {
  const BuyerTypeScreen({super.key});

  @override
  State<BuyerTypeScreen> createState() => _BuyerTypeScreenState();
}

class _BuyerTypeScreenState extends State<BuyerTypeScreen> {
  int _selectedIndex = 0; // Wholesale Buyer selected by default

  // ── Buyer types data ───────────────────────────────────────────────────────
  final List<_BuyerType> _buyerTypes = const [
    _BuyerType(
      icon: Icons.inventory_2_outlined,
      label: 'Wholesale Buyer',
      subtitle: 'Bulk orders with GST benefits and slabs.',
      isRecommended: true,
    ),
    _BuyerType(
      icon: Icons.storefront_outlined,
      label: 'Retailer',
      subtitle: 'Frequent small-batch orders for shops.',
      isRecommended: false,
    ),
    _BuyerType(
      icon: Icons.local_shipping_outlined,
      label: 'Distributor',
      subtitle: 'Regional logistics & supply chain access.',
      isRecommended: false,
    ),
    _BuyerType(
      icon: Icons.trending_up_rounded,
      label: 'High-Volume Buyer',
      subtitle: 'Project-based quotes and custom MOQ.',
      isRecommended: false,
    ),
  ];

  void _continue() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ── App Bar ──────────────────────────────────────────────────────
            _buildAppBar(),

            // ── Scrollable content ───────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),

                    // Step indicator
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF0EB),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'STEP 2 OF 2',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFFF6A3D),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Title
                    const Text(
                      'Choose your buyer type',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: Colors.black87,
                        letterSpacing: -0.3,
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Subtitle
                    Text(
                      'This helps us show you the best prices and wholesale bonus slabs applicable to your business.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Buyer type cards
                    ...List.generate(
                      _buyerTypes.length,
                      (i) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildBuyerCard(i),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Info note
                    _buildInfoNote(),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // ── Bottom button ─────────────────────────────────────────────────
            _buildBottomButton(),
          ],
        ),
      ),
    );
  }

  // ── App Bar ────────────────────────────────────────────────────────────────
  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Color(0xFFF0F0F0)),
        ),
      ),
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
                height: 32,
                width: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6A3D).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.store_rounded,
                  color: Color(0xFFFF6A3D),
                  size: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'Account Setup',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Color(0xFFFF6A3D),
            ),
          ),
        ],
      ),
    );
  }

  // ── Buyer card ─────────────────────────────────────────────────────────────
  Widget _buildBuyerCard(int i) {
    final buyer = _buyerTypes[i];
    final isSelected = _selectedIndex == i;

    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color:
                isSelected ? const Color(0xFFFF6A3D) : const Color(0xFFE8E8E8),
            width: isSelected ? 2 : 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFFFF6A3D).withOpacity(0.10),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Row(
          children: [
            // Icon box
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFFF6A3D).withOpacity(0.12)
                    : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                buyer.icon,
                size: 22,
                color:
                    isSelected ? const Color(0xFFFF6A3D) : Colors.grey.shade600,
              ),
            ),

            const SizedBox(width: 14),

            // Label + subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        buyer.label,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: isSelected ? Colors.black87 : Colors.black87,
                        ),
                      ),
                      if (buyer.isRecommended) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF0EB),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: const Color(0xFFFF6A3D).withOpacity(0.3),
                            ),
                          ),
                          child: const Text(
                            'Recommended',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFFF6A3D),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    buyer.subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 10),

            // Radio circle
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFFFF6A3D)
                      : Colors.grey.shade300,
                  width: 2,
                ),
                color:
                    isSelected ? const Color(0xFFFF6A3D) : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check_rounded,
                      size: 14,
                      color: Colors.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  // ── Info note ──────────────────────────────────────────────────────────────
  Widget _buildInfoNote() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 16,
            color: Colors.grey.shade500,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                  height: 1.5,
                ),
                children: const [
                  TextSpan(
                    text:
                        "Don't worry! You can always update your buyer preferences later from your ",
                  ),
                  TextSpan(
                    text: 'Profile & Settings',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                  TextSpan(text: ' section.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Bottom Button ──────────────────────────────────────────────────────────
  Widget _buildBottomButton() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: _continue,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF6A3D),
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Continue to Marketplace',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward_rounded, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Data model ─────────────────────────────────────────────────────────────
class _BuyerType {
  final IconData icon;
  final String label;
  final String subtitle;
  final bool isRecommended;

  const _BuyerType({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.isRecommended,
  });
}
