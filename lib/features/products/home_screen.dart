// import 'package:flutter/material.dart';
// import 'package:bhagvati_arts/features/auth/login_screen.dart'; //

// class HomeScreen extends StatefulWidget {
//   @override
//   _HomeScreenState createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {

//   final List<String> images = [
//     'assets/images/image1.jpg',
//     'assets/images/image22.jpg',
//     'assets/images/image33.jpg',
//   ];

//   late PageController _pageController;
//   int currentPage = 0;

//   @override
//   void initState() {
//     super.initState();

//     _pageController = PageController(initialPage: 0);

//     // Auto slide
//     Future.delayed(Duration(seconds: 3), autoSlide);
//   }

//   void autoSlide() {
//     if (!mounted) return;

//     currentPage = (currentPage + 1) % images.length;

//     _pageController.animateToPage(
//       currentPage,
//       duration: Duration(milliseconds: 500),
//       curve: Curves.easeInOut,
//     );

//     Future.delayed(Duration(seconds: 3), autoSlide);
//   }

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFF5F3F0),
//       body: SafeArea(
//         child: Column(
//           children: [

//             SizedBox(height: 20),

//             // 🔶 LOGO
//             Image.asset(
//               'assets/images/logo.jpeg',
//               height: 60,
//             ),

//             SizedBox(height: 20),

//             // 🔶 CARD
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: Container(
//                 height: 420,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(25),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black12,
//                       blurRadius: 10,
//                     )
//                   ],
//                 ),
//                 child: Column(
//                   children: [

//                     // 🔶 IMAGE SLIDER
//                     Stack(
//                       children: [

//                         ClipRRect(
//                           borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
//                           child: SizedBox(
//                             height: 250,
//                             child: PageView.builder(
//                               controller: _pageController,
//                               itemCount: images.length,
//                               onPageChanged: (index) {
//                                 setState(() {
//                                   currentPage = index;
//                                 });
//                               },
//                               itemBuilder: (context, index) {
//                                 return Image.asset(
//                                   images[index],
//                                   fit: BoxFit.cover,
//                                   width: double.infinity,
//                                 );
//                               },
//                             ),
//                           ),
//                         ),

//                         // 🔶 BADGE
//                         Positioned(
//                           top: 15,
//                           left: 15,
//                           child: Container(
//                             padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                             decoration: BoxDecoration(
//                               color: Colors.cyan,
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: Text(
//                               "WHOLESALE EXCLUSIVE",
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 10,
//                               ),
//                             ),
//                           ),
//                         ),

//                         // 🔶 TEXT OVER IMAGE
//                         Positioned(
//                           bottom: 15,
//                           left: 15,
//                           child: Text(
//                             "Wholesale Decor\nfor\nEvery Occasion",
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),

//                     // 🔶 DOT INDICATORS
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: List.generate(images.length, (index) {
//                         return Container(
//                           margin: EdgeInsets.symmetric(horizontal: 4, vertical: 10),
//                           width: currentPage == index ? 10 : 6,
//                           height: currentPage == index ? 10 : 6,
//                           decoration: BoxDecoration(
//                             color: currentPage == index ? Colors.orange : Colors.grey,
//                             shape: BoxShape.circle,
//                           ),
//                         );
//                       }),
//                     ),

//                     // 🔶 DESCRIPTION
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 15),
//                       child: Text(
//                         "Premium quality wall art, lighting, and party essentials for all buyers.",
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           color: Colors.grey[700],
//                           fontSize: 13,
//                         ),
//                       ),
//                     ),

//                     Spacer(),

//                     // 🔶 GET STARTED BUTTON
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 20),
//                       child: SizedBox(
//                         width: double.infinity,
//                         height: 45,
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Color(0xFFFF6A3D),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(25),
//                             ),
//                           ),
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(builder: (context) => LoginScreen()),
//                             );
//                           },
//                           child: Text(
//                             "Get Started",
//                             style: TextStyle(fontSize: 16),
//                           ),
//                         ),
//                       ),
//                     ),

//                     SizedBox(height: 10),

//                     // 🔶 GUEST LINK
//                     Text(
//                       "Explore as Guest",
//                       style: TextStyle(
//                         color: Colors.orange,
//                         fontSize: 13,
//                       ),
//                     ),

//                     SizedBox(height: 15),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:bhagvati_arts/features/onboarding/buyers_type_screen.dart';
import 'package:bhagvati_arts/features/profile/profile_screen.dart';
import 'package:bhagvati_arts/features/cart/cart.dart';
import 'package:bhagvati_arts/shared/custom_bottom_nav_bar.dart';
import 'package:bhagvati_arts/features/products/product.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentBanner = 0;
  late final PageController _bannerController;

  // ── Banner data ────────────────────────────────────────────────────────────
  final List<Map<String, String>> _banners = [
    {
      'badge': 'WHOLESALE EXCLUSIVE',
      'title': 'Buy 1000, Get 100 Extra!',
      'subtitle': 'Live bonus recalculation in cart',
      'image': 'assets/images/image22.jpg',
    },
    {
      'badge': 'NEW ARRIVALS',
      'title': 'Premium Wall Posters',
      'subtitle': '450+ designs at wholesale prices',
      'image': 'assets/images/image1.jpg',
    },
    {
      'badge': 'LIMITED OFFER',
      'title': 'Party Decor Bundles',
      'subtitle': 'Best prices for bulk orders',
      'image': 'assets/images/image33.jpg',
    },
  ];

  // ── Category data ──────────────────────────────────────────────────────────
  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Wall Posters',
      'count': '450+ DESIGNS',
      'icon': Icons.image_outlined,
      'image': 'assets/images/image1.jpg',
      'color': const Color(0xFF37474F),
    },
    {
      'name': 'Party Decor',
      'count': '200+ ITEMS',
      'icon': Icons.celebration_outlined,
      'image': 'assets/images/partyDecor.png',
      'color': const Color(0xFF7B1FA2),
    },
    {
      'name': 'Smart Lights',
      'count': '120+ MODELS',
      'icon': Icons.lightbulb_outline,
      'image': 'assets/images/smartLights.png',
      'color': const Color(0xFF4E342E),
    },
    {
      'name': 'Artificial Flowers',
      'count': '300+ VARIETIES',
      'icon': Icons.local_florist_outlined,
      'image': 'assets/images/AF.png',
      'color': const Color(0xFF2E7D32),
    },
  ];

  @override
  void initState() {
    super.initState();
    _bannerController = PageController();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      final next = (_currentBanner + 1) % _banners.length;
      _bannerController.animateToPage(
        next,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      _startAutoSlide();
    });
  }

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  // ── App Bar ────────────────────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0.5,
      shadowColor: Colors.black12,
      titleSpacing: 16,
      title: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              'assets/images/logo.jpeg',
              height: 34,
              width: 34,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 34,
                width: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6A3D).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.store_rounded,
                  color: Color(0xFFFF6A3D),
                  size: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'Bhagvati ARTS',
            style: TextStyle(
              color: Color(0xFFFF6A3D),
              fontWeight: FontWeight.w700,
              fontSize: 17,
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.shopping_cart_outlined,
                  color: Colors.black87,
                  size: 26,
                ),
                onPressed: () {},
              ),
              Positioned(
                right: 6,
                top: 8,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF6A3D),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      '2',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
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

  // ── Search Bar ─────────────────────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search posters, lights, flowers...',
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: Colors.grey.shade400,
            size: 20,
          ),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 13, horizontal: 4),
        ),
      ),
    );
  }

  // ── Banner Slider ──────────────────────────────────────────────────────────
  Widget _buildBannerSlider() {
    return Column(
      children: [
        SizedBox(
          height: 170,
          child: PageView.builder(
            controller: _bannerController,
            itemCount: _banners.length,
            onPageChanged: (i) => setState(() => _currentBanner = i),
            itemBuilder: (_, i) => _buildBannerCard(_banners[i]),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _banners.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _currentBanner == i ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: _currentBanner == i
                    ? const Color(0xFFFF6A3D)
                    : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBannerCard(Map<String, String> banner) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey.shade800,
        image: DecorationImage(
          image: AssetImage(banner['image']!),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.3),
            BlendMode.darken,
          ),
          onError: (_, __) {},
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.65),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.cyan,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    banner['badge']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  banner['title']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  banner['subtitle']!,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Explore Now',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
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

  // ── Google Ads Card ────────────────────────────────────────────────────────
  Widget _buildGoogleAdsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0EB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFFD5C8)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.ads_click_rounded,
                      color: Color(0xFF4285F4),
                      size: 22,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Google Ads',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Boost Your Sales with Google Ads',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Grow your business by promoting your products with targeted Google Ads',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade600,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6A3D),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            ),
            child: const Text(
              'Get Started',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  // ── Top Categories ─────────────────────────────────────────────────────────
  Widget _buildTopCategories() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
          child: Row(
            children: [
              Container(
                width: 3,
                height: 20,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6A3D),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Top Categories',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ProductScreen()),
                  );
                },
                child: Row(
                  children: [
                    Text(
                      'View All',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 18,
                      color: Colors.grey.shade600,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.25,
            ),
            itemBuilder: (_, i) => _buildCategoryCard(i),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(int i) {
    final cat = _categories[i];
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            cat['image'] as String,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                Container(color: cat['color'] as Color),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.65),
                ],
              ),
            ),
          ),
          Positioned(
            left: 10,
            bottom: 10,
            right: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(
                      cat['icon'] as IconData,
                      color: Colors.white,
                      size: 14,
                    ),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        cat['name'] as String,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  cat['count'] as String,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Business Partner Card ──────────────────────────────────────────────────
  Widget _buildBusinessPartnerCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  children: [
                    _chip('GST READY', const Color(0xFFFFF0EB),
                        const Color(0xFFFF6A3D)),
                    _chip('WHOLESALE PLUS', const Color(0xFFF0F4FF),
                        const Color(0xFF4285F4)),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Become a Business Partner',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Unlock bulk discounts and automatic bonus quantities on every order.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const BuyerTypeScreen()),
            ),
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: Color(0xFFFF6A3D),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, Color bg, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: textColor,
          letterSpacing: 0.3,
        ),
      ),
    );
  }



  // ── Build ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3F0),
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 2),
              child: Text(
                'Modern Decor',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: Colors.black87,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
              child: Text(
                'Premium items for home & events',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
              ),
            ),
            _buildSearchBar(),
            _buildBannerSlider(),
            const SizedBox(height: 4),
            _buildGoogleAdsCard(),
            _buildTopCategories(),
            _buildBusinessPartnerCard(),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 0),
    );
  }
}


