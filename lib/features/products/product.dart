// import 'package:flutter/material.dart';
// import 'package:bhagvati_arts/shared/custom_bottom_nav_bar.dart';
// import 'package:bhagvati_arts/features/cart/cart.dart'; // For pushing to checkout

// class ProductScreen extends StatelessWidget {
//   const ProductScreen({super.key});

//   static const Color _orange = Color(0xFFFF6A3D);

//   @override
//   Widget build(BuildContext context) {
//     // Dummy products
//     final List<Map<String, dynamic>> products = [
//       {'name': 'Elegant Floral Poster', 'price': '₹450', 'image': 'assets/images/image1.jpg'},
//       {'name': 'Party Decor Bundle', 'price': '₹1,200', 'image': 'assets/images/partyDecor.png'},
//       {'name': 'LED Fairy Lights', 'price': '₹250', 'image': 'assets/images/smartLights.png'},
//       {'name': 'Artificial Orchids', 'price': '₹550', 'image': 'assets/images/AF.png'},
//       {'name': 'Classic Wall Art', 'price': '₹700', 'image': 'assets/images/image22.jpg'},
//       {'name': 'Festival Gifts', 'price': '₹900', 'image': 'assets/images/image33.jpg'},
//     ];

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F3F0),
//       appBar: AppBar(
//         iconTheme: const IconThemeData(color: Colors.black87),
//         backgroundColor: Colors.white,
//         elevation: 0.5,
//         title: const Text(
//           'Products',
//           style: TextStyle(
//             color: Colors.black87,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.search, color: Colors.black87),
//             onPressed: () {},
//           ),
//           Stack(
//             alignment: Alignment.center,
//             children: [
//               IconButton(
//                 icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black87),
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => const CheckoutScreen()),
//                   );
//                 },
//               ),
//               Positioned(
//                 right: 6,
//                 top: 8,
//                 child: Container(
//                   padding: const EdgeInsets.all(4),
//                   decoration: const BoxDecoration(
//                     color: _orange,
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Text('2', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//       body: GridView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: products.length,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           childAspectRatio: 0.75,
//           crossAxisSpacing: 12,
//           mainAxisSpacing: 12,
//         ),
//         itemBuilder: (context, index) {
//           final product = products[index];
//           return Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.04),
//                   blurRadius: 8,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: ClipRRect(
//                     borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//                     child: Image.asset(
//                       product['image'],
//                       width: double.infinity,
//                       fit: BoxFit.cover,
//                       errorBuilder: (_, __, ___) => Container(
//                         color: Colors.grey.shade200,
//                         child: const Icon(Icons.image_outlined, color: Colors.grey),
//                       ),
//                     ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         product['name'],
//                         style: const TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black87,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         product['price'],
//                         style: const TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w800,
//                           color: _orange,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//       bottomNavigationBar: const CustomBottomNavBar(currentIndex: 1),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:bhagvati_arts/features/products/product_details.dart';
import 'package:bhagvati_arts/shared/custom_bottom_nav_bar.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen>
    with SingleTickerProviderStateMixin {
  // ─── Theme ────────────────────────────────────────────────────────────────
  static const Color _orange = Color(0xFFFF6A3D);
  static const Color _cyan = Color(0xFF00E5FF);
  static const Color _bg = Color(0xFFF5F5F5);

  // ─── State ────────────────────────────────────────────────────────────────
  int _selectedFilter = 1;
  bool _isLoadingMore = false;
  bool _showSearch = false;
  bool _showScrollTop = false;
  String _searchQuery = '';
  final Set<int> _wishlist = {};
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late final AnimationController _fabAnimController;

  // ─── Data ─────────────────────────────────────────────────────────────────
  final List<Map<String, dynamic>> _allProducts = [
    {
      'name': 'Modern Geometric Wall Poster Set',
      'price': 450,
      'oldPrice': 899,
      'moq': 50,
      'inStock': true,
      'bonus': '+10% Extra Qty',
      'image': 'assets/images/image1.jpg',
    },
    {
      'name': 'Elegant LED Fairy String Lights',
      'price': 120,
      'oldPrice': 250,
      'moq': 100,
      'inStock': true,
      'bonus': '+5% Extra Qty',
      'image': 'assets/images/image22.jpg',
    },
    {
      'name': 'Artisan Ceramic Flower Vase',
      'price': 850,
      'oldPrice': 1500,
      'moq': 20,
      'inStock': true,
      'bonus': '+15% Extra Qty',
      'image': 'assets/images/AF.png',
    },
    {
      'name': 'Premium Velvet Throw Pillow',
      'price': 320,
      'oldPrice': 550,
      'moq': 40,
      'inStock': false,
      'bonus': '+10% Extra Qty',
      'image': 'assets/images/smartLights.png',
    },
  ];

  static const List<Map<String, dynamic>> _filterDefs = [
    {'label': 'Sort', 'icon': Icons.swap_vert},
    {'label': 'Price', 'icon': Icons.expand_more},
    {'label': 'MOQ', 'icon': Icons.expand_more},
    {'label': 'Bonus Deals', 'icon': Icons.local_offer_outlined},
  ];

  // ─── Computed ─────────────────────────────────────────────────────────────
  List<Map<String, dynamic>> get _filteredProducts {
    if (_searchQuery.trim().isEmpty) return _allProducts;
    final q = _searchQuery.toLowerCase();
    return _allProducts
        .where((p) => (p['name'] as String).toLowerCase().contains(q))
        .toList();
  }

  // ─── Lifecycle ────────────────────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    _fabAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final show = _scrollController.offset > 300;
    if (show != _showScrollTop) {
      setState(() => _showScrollTop = show);
      show ? _fabAnimController.forward() : _fabAnimController.reverse();
    }
    // Hide FAB when scrolling down
    if (_scrollController.position.userScrollDirection ==
        ScrollDirection.reverse) {
      if (_showScrollTop) _fabAnimController.reverse();
    } else if (_scrollController.position.userScrollDirection ==
        ScrollDirection.forward) {
      if (_showScrollTop) _fabAnimController.forward();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    _fabAnimController.dispose();
    super.dispose();
  }

  Future<void> _handleLoadMore() async {
    setState(() => _isLoadingMore = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _isLoadingMore = false);
  }

  void _toggleWishlist(int index) {
    setState(() {
      _wishlist.contains(index)
          ? _wishlist.remove(index)
          : _wishlist.add(index);
    });
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  // ─── Build ────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final filtered = _filteredProducts;

    return Scaffold(
      backgroundColor: _bg,
      appBar: _buildAppBar(),
      floatingActionButton: _buildScrollTopFab(),
      body: Column(
        children: [
          // Search Bar (animated)
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            child: _showSearch ? _buildSearchBar() : const SizedBox.shrink(),
          ),
          _buildFilterRow(),
          _buildResultsHeader(filtered.length),
          Expanded(
            child: filtered.isEmpty
                ? _buildEmptyState()
                : _buildProductGrid(filtered),
          ),
          _buildLoadMoreButton(),
        ],
      ),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 1),
    );
  }

  // ─── AppBar ───────────────────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new,
          size: 20,
          color: Colors.black87,
        ),
        onPressed: () => Navigator.maybePop(context),
      ),
      title: const Text(
        'Wall Decor',
        style: TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.w700,
          fontSize: 18,
        ),
      ),
      actions: [
        // Search toggle
        IconButton(
          icon: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Icon(
              _showSearch ? Icons.search_off : Icons.search,
              key: ValueKey(_showSearch),
              color: _showSearch ? _orange : Colors.black54,
            ),
          ),
          onPressed: () {
            setState(() {
              _showSearch = !_showSearch;
              if (!_showSearch) {
                _searchQuery = '';
                _searchController.clear();
              }
            });
          },
        ),
        // Wishlist count
        if (_wishlist.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.favorite_border,
                    color: Colors.black54,
                  ),
                  onPressed: () {},
                ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: Colors.redAccent,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${_wishlist.length}',
                      style: const TextStyle(
                        fontSize: 9,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        // Cart badge
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.shopping_cart_outlined,
                  color: Colors.black54,
                ),
                onPressed: () {},
              ),
              Positioned(
                top: 6,
                right: 6,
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
                      fontSize: 9,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ─── Search Bar ───────────────────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: TextField(
        controller: _searchController,
        autofocus: true,
        onChanged: (v) => setState(() => _searchQuery = v),
        decoration: InputDecoration(
          hintText: 'Search wall decor...',
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: Colors.grey, size: 20),
          suffixIcon: _searchQuery.isNotEmpty
              ? GestureDetector(
                  onTap: () => setState(() {
                    _searchQuery = '';
                    _searchController.clear();
                  }),
                  child: const Icon(Icons.close, color: Colors.grey, size: 18),
                )
              : null,
          filled: true,
          fillColor: const Color(0xFFF5F5F5),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // ─── Filter Row ───────────────────────────────────────────────────────────
  Widget _buildFilterRow() {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: List.generate(_filterDefs.length, (i) {
            final bool selected = _selectedFilter == i;
            final def = _filterDefs[i];
            return GestureDetector(
              onTap: () => setState(() => _selectedFilter = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: selected ? _orange : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: selected ? _orange : Colors.grey.shade300,
                  ),
                  boxShadow: selected
                      ? [
                          BoxShadow(
                            color: _orange.withOpacity(0.28),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      def['label'] as String,
                      style: TextStyle(
                        color: selected ? Colors.white : Colors.black87,
                        fontSize: 13,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                    if (def['icon'] != null) ...[
                      const SizedBox(width: 3),
                      Icon(
                        def['icon'] as IconData,
                        size: 15,
                        color: selected ? Colors.white : Colors.grey,
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // ─── Results Header ───────────────────────────────────────────────────────
  Widget _buildResultsHeader(int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: TextSpan(
              text: 'Products ',
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
              children: [
                TextSpan(
                  text: '($count items found)',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.normal,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => _showFilterSheet(context),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: _orange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(
                    Icons.tune_rounded,
                    color: _orange,
                    size: 15,
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'Filters',
                  style: TextStyle(
                    color: _orange,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── Product Grid ─────────────────────────────────────────────────────────
  Widget _buildProductGrid(List<Map<String, dynamic>> items) {
    return GridView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.56,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
      ),
      itemBuilder: (context, index) {
        final globalIndex = _allProducts.indexOf(items[index]);
        return _buildProductCard(items[index], index: globalIndex);
      },
    );
  }

  // ─── Product Card ─────────────────────────────────────────────────────────
  Widget _buildProductCard(Map<String, dynamic> p, {required int index}) {
    final bool inStock = p['inStock'] as bool;
    final int discount = (((p['oldPrice'] - p['price']) / p['oldPrice']) * 100)
        .round();
    final bool wishlisted = _wishlist.contains(index);

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: p)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCardImage(p, inStock, discount, index, wishlisted),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    p['name'] as String,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),

                  // Price
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '₹${p['price']}',
                        style: const TextStyle(
                          color: _orange,
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 1),
                        child: Text(
                          '₹${p['oldPrice']}',
                          style: const TextStyle(
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),

                  // MOQ + Stock
                  Row(
                    children: [
                      const Icon(
                        Icons.layers_outlined,
                        size: 12,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        'MOQ: ${p['moq']}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.black54,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: inStock
                              ? Colors.green.shade50
                              : Colors.red.shade50,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          inStock ? 'In Stock' : 'No Stock',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: inStock
                                ? Colors.green.shade700
                                : Colors.red.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Bonus tag
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFFFFF3E0),
                          const Color(0xFFFFE0B2).withOpacity(0.5),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: const Color(0xFFFFCC80),
                        width: 0.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.redeem_rounded,
                          size: 12,
                          color: _orange,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'BONUS OFFER',
                                style: TextStyle(
                                  fontSize: 7.5,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              Text(
                                p['bonus'] as String,
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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

  // ─── Card Image ───────────────────────────────────────────────────────────
  Widget _buildCardImage(
    Map<String, dynamic> p,
    bool inStock,
    int discount,
    int index,
    bool wishlisted,
  ) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
          child: Image.asset(
            p['image'] as String,
            height: 155,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              height: 155,
              color: Colors.grey.shade100,
              child: const Icon(
                Icons.image_outlined,
                color: Colors.grey,
                size: 36,
              ),
            ),
          ),
        ),

        // Gradient fade at bottom of image
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.white.withOpacity(0.6), Colors.transparent],
              ),
            ),
          ),
        ),

        // Wholesale badge
        Positioned(
          top: 8,
          left: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
            decoration: BoxDecoration(
              color: _cyan,
              borderRadius: BorderRadius.circular(5),
            ),
            child: const Text(
              'Wholesale',
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
          ),
        ),

        // Discount badge
        Positioned(
          top: 8,
          right: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: _orange,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(
              '-$discount%',
              style: const TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),

        // Wishlist button
        Positioned(
          bottom: 6,
          right: 8,
          child: GestureDetector(
            onTap: () => _toggleWishlist(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: wishlisted
                    ? Colors.red.shade50
                    : Colors.white.withOpacity(0.9),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Icon(
                wishlisted ? Icons.favorite : Icons.favorite_border,
                size: 14,
                color: wishlisted ? Colors.red : Colors.grey,
              ),
            ),
          ),
        ),

        // Out of Stock overlay
        if (!inStock)
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            child: Container(
              height: 155,
              color: Colors.black.withOpacity(0.45),
              alignment: Alignment.center,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFD32F2F),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'OUT OF STOCK',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 9.5,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  // ─── Empty State ──────────────────────────────────────────────────────────
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.search_off_rounded,
              size: 48,
              color: Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No products found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Try a different search term\nor clear your filters',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade500,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () => setState(() {
              _searchQuery = '';
              _searchController.clear();
              _showSearch = false;
            }),
            icon: const Icon(Icons.refresh, size: 16),
            label: const Text('Clear search'),
            style: OutlinedButton.styleFrom(
              foregroundColor: _orange,
              side: const BorderSide(color: _orange),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Scroll to Top FAB ────────────────────────────────────────────────────
  Widget _buildScrollTopFab() {
    return ScaleTransition(
      scale: CurvedAnimation(
        parent: _fabAnimController,
        curve: Curves.easeOutBack,
      ),
      child: FloatingActionButton.small(
        onPressed: _scrollToTop,
        backgroundColor: Colors.white,
        elevation: 4,
        tooltip: 'Scroll to top',
        child: const Icon(
          Icons.keyboard_arrow_up_rounded,
          color: Colors.black87,
        ),
      ),
    );
  }

  // ─── Load More ────────────────────────────────────────────────────────────
  Widget _buildLoadMoreButton() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      child: OutlinedButton(
        onPressed: _isLoadingMore ? null : _handleLoadMore,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, 46),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          side: BorderSide(color: Colors.grey.shade300),
          foregroundColor: Colors.black54,
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: _isLoadingMore
              ? const SizedBox(
                  key: ValueKey('loading'),
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.black38,
                  ),
                )
              : const Row(
                  key: ValueKey('idle'),
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.expand_more_rounded, size: 18),
                    SizedBox(width: 6),
                    Text('Load more decor', style: TextStyle(fontSize: 13)),
                  ],
                ),
        ),
      ),
    );
  }

  // ─── Filter Bottom Sheet ──────────────────────────────────────────────────
  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Filter & Sort',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              _filterSheetSection('Availability', [
                'All Products',
                'In Stock Only',
                'Out of Stock',
              ]),
              const SizedBox(height: 12),
              _filterSheetSection('Sort By', [
                'Price: Low to High',
                'Price: High to Low',
                'MOQ: Low to High',
                'Bonus Offers First',
              ]),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _orange,
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Apply Filters',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _filterSheetSection(String title, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((opt) {
            final bool sel = opt == options.first;
            return GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: sel ? _orange.withOpacity(0.1) : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: sel ? _orange : Colors.grey.shade200,
                  ),
                ),
                child: Text(
                  opt,
                  style: TextStyle(
                    fontSize: 12,
                    color: sel ? _orange : Colors.black54,
                    fontWeight: sel ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
