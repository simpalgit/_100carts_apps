import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carts_app/Models/category_model.dart';
import 'package:carts_app/Screens/MainHomeScreen/main_home_screen_controller.dart';
import 'package:carts_app/Utils/appcolors.dart';
import 'package:carts_app/Utils/route_names.dart';
import 'package:carts_app/Widgets/custom_image.dart';

class _CategoryTheme {
  final Color primary;
  final List<Color> gradient;
  final IconData icon;

  const _CategoryTheme({
    required this.primary,
    required this.gradient,
    required this.icon,
  });
}

_CategoryTheme _getCategoryTheme(String name, int index) {
  final val = name.toLowerCase().trim();

  // 1. Bags & Luggage
  if (val.contains('bag') ||
      val.contains('luggage') ||
      val.contains('travel') ||
      val.contains('backpack') ||
      val.contains('suitcase')) {
    return const _CategoryTheme(
      primary: Color(0xFFFF6F00),
      gradient: [Color(0xFFFF7A00), Color(0xFFE65100)],
      icon: Icons.luggage_rounded,
    );
  }

  // 2. Jewellery & Watches
  if (val.contains('jewel') ||
      val.contains('gold') ||
      val.contains('silver') ||
      val.contains('necklace') ||
      val.contains('ring')) {
    return const _CategoryTheme(
      primary: Color(0xFF00B074),
      gradient: [Color(0xFF00C985), Color(0xFF007A50)],
      icon: Icons.diamond_rounded,
    );
  }
  if (val.contains('watch')) {
    return const _CategoryTheme(
      primary: Color(0xFF0284C7),
      gradient: [Color(0xFF0EA5E9), Color(0xFF0369A1)],
      icon: Icons.watch_rounded,
    );
  }

  // 3. Men's / Fashion & Apparel
  if (val.contains("men's") || val.contains('mens') || val.contains('men')) {
    return const _CategoryTheme(
      primary: Color(0xFF0072FF),
      gradient: [Color(0xFF0084FF), Color(0xFF0052D4)],
      icon: Icons.checkroom_rounded,
    );
  }
  if (val.contains("women's") ||
      val.contains('womens') ||
      val.contains('women') ||
      val.contains('saree') ||
      val.contains('dress') ||
      val.contains('kurti')) {
    return const _CategoryTheme(
      primary: Color(0xFFFF2D78),
      gradient: [Color(0xFFFF4081), Color(0xFFC2185B)],
      icon: Icons.woman_rounded,
    );
  }
  if (val.contains('fashion') ||
      val.contains('cloth') ||
      val.contains('wear') ||
      val.contains('apparel')) {
    return const _CategoryTheme(
      primary: Color(0xFFFF5722),
      gradient: [Color(0xFFFF6E40), Color(0xFFD84315)],
      icon: Icons.checkroom_rounded,
    );
  }

  // 4. Footwear / Shoes
  if (val.contains('footwear') ||
      val.contains('shoe') ||
      val.contains('sneaker') ||
      val.contains('sandal')) {
    return const _CategoryTheme(
      primary: Color(0xFF06B6D4),
      gradient: [Color(0xFF22D3EE), Color(0xFF0891B2)],
      icon: Icons.snowshoeing_rounded,
    );
  }

  // 5. Mobiles & Accessories
  if (val.contains('mobile') ||
      val.contains('phone') ||
      val.contains('accessories')) {
    return const _CategoryTheme(
      primary: Color(0xFF7C3AED),
      gradient: [Color(0xFF8B5CF6), Color(0xFF5B21B6)],
      icon: Icons.phone_iphone_rounded,
    );
  }

  // 6. Laptops & Computers
  if (val.contains('laptop') ||
      val.contains('computer') ||
      val.contains('pc')) {
    return const _CategoryTheme(
      primary: Color(0xFF0284C7),
      gradient: [Color(0xFF38BDF8), Color(0xFF0369A1)],
      icon: Icons.laptop_mac_rounded,
    );
  }

  // 7. Electronics & Gadgets
  if (val.contains('electronic') ||
      val.contains('gadget') ||
      val.contains('headphone') ||
      val.contains('audio')) {
    return const _CategoryTheme(
      primary: Color(0xFF6366F1),
      gradient: [Color(0xFF818CF8), Color(0xFF4338CA)],
      icon: Icons.headphones_rounded,
    );
  }

  // 8. Home Appliances / Electricals
  if (val.contains('appliance') || val.contains('electric')) {
    return const _CategoryTheme(
      primary: Color(0xFFF59E0B),
      gradient: [Color(0xFFFBBF24), Color(0xFFD97706)],
      icon: Icons.kitchen_rounded,
    );
  }

  // 9. Home & Kitchen
  if (val.contains('kitchen') ||
      val.contains('home') ||
      val.contains('cookware')) {
    return const _CategoryTheme(
      primary: Color(0xFFEF4444),
      gradient: [Color(0xFFF87171), Color(0xFFB91C1C)],
      icon: Icons.soup_kitchen_rounded,
    );
  }

  // 10. Deals & Offers
  if (val.contains('deal') || val.contains('offer') || val.contains('sale')) {
    return const _CategoryTheme(
      primary: Color(0xFFEC4899),
      gradient: [Color(0xFFF472B6), Color(0xFFBE185D)],
      icon: Icons.local_offer_rounded,
    );
  }

  // 11. Toys & Kids
  if (val.contains('toy') ||
      val.contains('kid') ||
      val.contains('game') ||
      val.contains('baby')) {
    return const _CategoryTheme(
      primary: Color(0xFFF97316),
      gradient: [Color(0xFFFB923C), Color(0xFFC2410C)],
      icon: Icons.toys_rounded,
    );
  }

  // 12. Beauty & Personal Care
  if (val.contains('beauty') ||
      val.contains('care') ||
      val.contains('cosmetic')) {
    return const _CategoryTheme(
      primary: Color(0xFFE11D48),
      gradient: [Color(0xFFFB7185), Color(0xFF9F1239)],
      icon: Icons.spa_rounded,
    );
  }

  // Fallback cycled palettes
  final fallbackThemes = [
    const _CategoryTheme(
      primary: Color(0xFFFF6F00),
      gradient: [Color(0xFFFF7A00), Color(0xFFE65100)],
      icon: Icons.luggage_rounded,
    ),
    const _CategoryTheme(
      primary: Color(0xFF00B074),
      gradient: [Color(0xFF00C985), Color(0xFF007A50)],
      icon: Icons.diamond_rounded,
    ),
    const _CategoryTheme(
      primary: Color(0xFF0072FF),
      gradient: [Color(0xFF0084FF), Color(0xFF0052D4)],
      icon: Icons.checkroom_rounded,
    ),
    const _CategoryTheme(
      primary: Color(0xFFFF2D78),
      gradient: [Color(0xFFFF4081), Color(0xFFC2185B)],
      icon: Icons.woman_rounded,
    ),
    const _CategoryTheme(
      primary: Color(0xFF7C3AED),
      gradient: [Color(0xFF8B5CF6), Color(0xFF5B21B6)],
      icon: Icons.category_rounded,
    ),
    const _CategoryTheme(
      primary: Color(0xFFEF4444),
      gradient: [Color(0xFFF87171), Color(0xFFB91C1C)],
      icon: Icons.home_rounded,
    ),
  ];
  return fallbackThemes[index % fallbackThemes.length];
}

/// Golden curved swoosh painter (matching Image 2)
class _CategorySwooshPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFFFFF59D),
          Color(0xFFFFCA28),
          Color(0xFFFFA000),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(size.width * 0.08, size.height * 0.9);
    path.quadraticBezierTo(
      size.width * 0.5,
      -size.height * 0.6,
      size.width * 0.92,
      size.height * 0.9,
    );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class FeaturedCategoryImages extends StatefulWidget {
  const FeaturedCategoryImages({super.key});

  @override
  State<FeaturedCategoryImages> createState() => _FeaturedCategoryImagesState();
}

class _FeaturedCategoryImagesState extends State<FeaturedCategoryImages>
    with SingleTickerProviderStateMixin {
  static const double _cardWidth = 138;
  static const double _gap = 12;
  double _loopWidth = 0;

  final ScrollController _scrollController = ScrollController();
  late final AnimationController _ticker;
  bool _paused = false;

  @override
  void initState() {
    super.initState();
    _ticker = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )
      ..addListener(_moveCategories)
      ..repeat();
  }

  void _moveCategories() {
    if (_paused || !_scrollController.hasClients) return;
    try {
      final position = _scrollController.position;
      if (!position.hasContentDimensions || position.maxScrollExtent <= 0) {
        return;
      }
      if (_loopWidth <= 0) return;
      var next = _scrollController.offset + 0.7;
      if (next >= _loopWidth) next -= _loopWidth;
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(next);
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _ticker
      ..removeListener(_moveCategories)
      ..dispose();
    _scrollController.dispose();
    super.dispose();
  }

  List<CategoryModel> _allCategories(HomeScreenController home) {
    final source = home.categoryList.isNotEmpty
        ? home.categoryList
        : home.topSellingBrandsList;
    final result = <CategoryModel>[];

    for (final category in source) {
      final name = (category.name ?? '').trim();
      if (name.isEmpty) continue;
      result.add(category);
    }
    if (result.isEmpty) {
      return [
        CategoryModel(name: "Fashion & Apparel"),
        CategoryModel(name: "Bags & Luggage"),
        CategoryModel(name: "Jewellery"),
        CategoryModel(name: "Mobiles & Accessories"),
        CategoryModel(name: "Laptops & Computers"),
        CategoryModel(name: "Electronics & Gadgets"),
        CategoryModel(name: "Home Appliances"),
        CategoryModel(name: "Footwear"),
      ];
    }
    return result;
  }

  void _open(CategoryModel? category) {
    if (category == null) {
      Get.toNamed(RouteName.exploreScreen);
      return;
    }
    if (category.children != null && category.children!.isNotEmpty) {
      Get.toNamed(RouteName.subCategoryScreen, arguments: {
        'cateogory': category,
        'parentCategoryName': category.name,
      });
    } else {
      Get.toNamed(RouteName.categoryProducts, arguments: {
        'category': category,
        'parentCategoryName': category.name,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final home = Get.isRegistered<HomeScreenController>()
        ? Get.find<HomeScreenController>()
        : Get.put(HomeScreenController());

    return Obx(() {
      final categories = _allCategories(home);
      if (categories.isEmpty) {
        return const SizedBox.shrink();
      }
      _loopWidth = categories.length * (_cardWidth + _gap);

      Widget card(CategoryModel category, int index) {
        final image = category.image ?? '';
        final theme = _getCategoryTheme(category.name ?? '', index);

        return Padding(
          padding: const EdgeInsets.only(right: _gap, top: 4, bottom: 4),
          child: InkWell(
            onTap: () => _open(category),
            borderRadius: BorderRadius.circular(18),
            child: Container(
              width: _cardWidth,
              height: 194,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: theme.primary,
                  width: 2.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: theme.primary.withValues(alpha: 0.22),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Top: Image area (fills majority of card)
                    Expanded(
                      child: Container(
                        color: Colors.white,
                        width: double.infinity,
                        child: image.trim().isEmpty
                            ? Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      theme.primary.withValues(alpha: 0.08),
                                      Colors.white,
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                ),
                                child: Center(
                                  child: Icon(
                                    theme.icon,
                                    color: theme.primary.withValues(alpha: 0.8),
                                    size: 48,
                                  ),
                                ),
                              )
                            : CustomImage(
                                image: image,
                                imgHeight: double.infinity,
                                imgWidth: double.infinity,
                                boxFit: BoxFit.cover,
                              ),
                      ),
                    ),

                    // Bottom: Compact branded banner matching Image 2 (No empty space!)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: theme.gradient,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(8, 7, 8, 6),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              // Left outline icon badge (like Image 2)
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(7),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.55),
                                    width: 1.2,
                                  ),
                                ),
                                child: Icon(
                                  theme.icon,
                                  color: Colors.white,
                                  size: 17,
                                ),
                              ),
                              // Vertical divider
                              Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 6),
                                width: 1.5,
                                height: 22,
                                color: Colors.white.withValues(alpha: 0.6),
                              ),
                              // Right: Category Name
                              Expanded(
                                child: Text(
                                  category.name ?? '',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.mukta(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                    height: 1.1,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          // Golden curved accent swoosh (matching Image 2)
                          CustomPaint(
                            size: const Size(double.infinity, 4),
                            painter: _CategorySwooshPainter(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }

      final strip = [
        for (var i = 0; i < categories.length; i++) card(categories[i], i),
      ];

      return Listener(
        onPointerDown: (_) => _paused = true,
        onPointerUp: (_) => _paused = false,
        onPointerCancel: (_) => _paused = false,
        child: SizedBox(
          height: 202,
          child: ListView(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [...strip, ...strip],
          ),
        ),
      );
    });
  }
}

class ShopByCategories extends StatelessWidget {
  const ShopByCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header with purple pill (Matching Screenshot 1)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [primaryPurple, Color(0xFF4A00B3)],
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: primaryPurple.withValues(alpha: 0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.layers, color: cashbackGold, size: 20),
                const SizedBox(width: 8),
                Text(
                  "Shop by Categories",
                  style: GoogleFonts.mukta(
                    color: whiteColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.auto_awesome, color: cashbackGold, size: 14),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const FeaturedCategoryImages(),
        ],
      ),
    );
  }
}
