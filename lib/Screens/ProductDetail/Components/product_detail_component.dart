import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carts_app/Models/product_detail_model.dart';
import 'package:carts_app/Utils/appcolors.dart';
import 'package:carts_app/Widgets/custom_image.dart';
import '../Controllers/price_comparison_controller.dart';

class ProductDetailComponent extends StatefulWidget {
  final ProductDetailModel product;
  const ProductDetailComponent({super.key, required this.product});

  @override
  State<ProductDetailComponent> createState() => _ProductDetailComponentState();
}

class _ProductDetailComponentState extends State<ProductDetailComponent> {
  late String productThumb;

  @override
  void initState() {
    super.initState();
    productThumb = widget.product.data!.images!.isEmpty
        ? ""
        : widget.product.data!.images![0].image!;
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    final controller = Get.put(PriceComparisonController());

    // Load price comparisons when page opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadPriceComparisons(widget.product.data!);
    });

    final categoryName =
        widget.product.data?.product?.category?.name?.trim() ?? "";

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔥 UPPER PRODUCT CARD: Neon Gradient Border + Glow Shadow
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF7500E8),
                        Color(0xFF00E5FF),
                        Color(0xFF075BEA),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF7500E8).withValues(alpha: 0.22),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(2), // Neon border
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Product Image
                        Container(
                          height: size.width * 0.30,
                          width: size.width * 0.30,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFF8FAFC), Color(0xFFF1F5F9)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFFE2E8F0),
                              width: 1.2,
                            ),
                          ),
                          padding: const EdgeInsets.all(6),
                          child: widget.product.data?.images != null &&
                                  widget.product.data!.images!.isNotEmpty
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: CustomImage(
                                    image: widget.product.data!.images!.first
                                            .image ??
                                        '',
                                    imgHeight: 100,
                                    imgWidth: 100,
                                    boxFit: BoxFit.contain,
                                  ),
                                )
                              : const Icon(
                                  Icons.image_outlined,
                                  size: 32,
                                  color: primaryPurple,
                                ),
                        ),

                        const SizedBox(width: 14),

                        // Product Details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Category / Brand Pill
                              if (categoryName.isNotEmpty)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        primaryPurple,
                                        Color(0xFFC2185B),
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: primaryPurple
                                            .withValues(alpha: 0.25),
                                        blurRadius: 4,
                                        offset: const Offset(0, 1),
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    categoryName,
                                    style: GoogleFonts.mukta(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      height: 1.1,
                                    ),
                                  ),
                                ),

                              const SizedBox(height: 5),

                              // Product Title
                              Text(
                                widget.product.data?.title ?? '',
                                style: GoogleFonts.mukta(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                  color: const Color(0xFF0F172A),
                                  height: 1.15,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),

                              const SizedBox(height: 8),

                              // Feature Badges with green checkmark
                              if (widget.product.data?.values != null &&
                                  widget.product.data!.values!.isNotEmpty)
                                ...widget.product.data!.values!
                                    .where((v) =>
                                        v.value?.attributeValue != null &&
                                        v.value!.attributeValue!.isNotEmpty)
                                    .take(2)
                                    .map((v) => featureRow(
                                          v.value!.attributeValue!,
                                        ))
                              else if (widget.product.data?.product?.features !=
                                      null &&
                                  widget.product.data!.product!.features!
                                      .isNotEmpty)
                                ...widget.product.data!.product!.features!
                                    .where((f) =>
                                        f.feature != null &&
                                        f.feature!.isNotEmpty)
                                    .take(2)
                                    .map((f) => featureRow(f.feature!))
                              else ...[
                                featureRow(
                                    "Premium quality verified with top ratings."),
                                featureRow(
                                    "Fast delivery with multi-store price guarantee."),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                /// 🔥 CENTER: "Compare Prices" Glowing Pill Header
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [primaryPurple, Color(0xFF4A00B3)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: [
                            BoxShadow(
                              color: primaryPurple.withValues(alpha: 0.35),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.compare_arrows_rounded,
                                color: cashbackGold, size: 20),
                            SizedBox(width: 8),
                            Text(
                              "Compare Prices",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(Icons.auto_awesome,
                                color: cashbackGold, size: 14),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Find the best price across top stores",
                        style: GoogleFonts.mukta(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                /// 🔥 DYNAMIC STORE PRICE CARDS (Flipkart, Amazon, Myntra, Ajio, Meesho)
                Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(28),
                        child: CircularProgressIndicator(color: primaryPurple),
                      ),
                    );
                  }

                  final list = controller.priceComparisons
                      .where((comparison) =>
                          comparison.storeName.trim().toLowerCase() != 'shopsy')
                      .toList();

                  if (list.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          "Checking live store prices...",
                          style: GoogleFonts.mukta(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: list.map((comparison) {
                      final bool hasLivePrice = comparison.price > 0;
                      return priceCard(
                        title: comparison.storeName,
                        logoUrl: comparison.logoUrl,
                        price: hasLivePrice
                            ? "₹${comparison.price.toStringAsFixed(0)}"
                            : "Check Price",
                        originalPrice: (hasLivePrice &&
                                comparison.originalPrice > comparison.price)
                            ? "₹${comparison.originalPrice.toStringAsFixed(0)}"
                            : null,
                        deliveryTime: comparison.deliveryTime,
                        discountPercentage:
                            (hasLivePrice && comparison.discountPercentage > 0)
                                ? comparison.discountPercentage
                                : null,
                        onTap: () => controller.launchStoreUrl(
                          comparison.storeName,
                          comparison.storeUrl,
                        ),
                      );
                    }).toList(),
                  );
                }),

                const SizedBox(height: 12),

                /// 🔥 DISCLAIMER BANNER: Colorful Trust Badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        primaryPurple.withValues(alpha: 0.08),
                        const Color(0xFFC2185B).withValues(alpha: 0.05),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: primaryPurple.withValues(alpha: 0.25),
                      width: 1.2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: primaryPurple.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.verified_user_rounded,
                          color: primaryPurple,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Prices updated in real-time. Final price and extra cashback confirmed on partner store.",
                          style: GoogleFonts.mukta(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: primaryPurple,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget featureRow(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3.5),
        decoration: BoxDecoration(
          color: const Color(0xFFE8F5E9),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(
              Icons.check_circle_rounded,
              size: 14,
              color: Color(0xFF2E7D32),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.mukta(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1B5E20),
                  height: 1.15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Color> _getStoreBorderGradient(String storeName) {
    switch (storeName.toLowerCase()) {
      case 'flipkart':
        return const [Color(0xFF2874F0), Color(0xFF00C6FF)];
      case 'amazon':
        return const [Color(0xFFFF9900), Color(0xFFFF5722)];
      case 'myntra':
        return const [Color(0xFFFF2D78), Color(0xFFE42529)];
      case 'ajio':
        return const [Color(0xFF00B4D8), Color(0xFF0077B6)];
      case 'meesho':
        return const [Color(0xFFF43397), Color(0xFFC2185B)];
      default:
        return const [primaryPurple, Color(0xFF00E5FF)];
    }
  }

  List<Color> _getStoreButtonGradient(String storeName) {
    switch (storeName.toLowerCase()) {
      case 'flipkart':
        return const [Color(0xFF2874F0), Color(0xFF1565C0)];
      case 'amazon':
        return const [Color(0xFFFF9900), Color(0xFFF57C00)];
      case 'myntra':
        return const [Color(0xFFFF2D78), Color(0xFFD81B60)];
      case 'ajio':
        return const [Color(0xFF2C4152), Color(0xFF1E293B)];
      case 'meesho':
        return const [Color(0xFFF43397), Color(0xFFAD1457)];
      default:
        return const [primaryPurple, Color(0xFF4A00B3)];
    }
  }

  Widget priceCard({
    required String title,
    required String logoUrl,
    required String price,
    String? originalPrice,
    String? deliveryTime,
    double? discountPercentage,
    required VoidCallback onTap,
  }) {
    final borderGradient = _getStoreBorderGradient(title);
    final buttonGradient = _getStoreButtonGradient(title);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: borderGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: borderGradient[0].withValues(alpha: 0.22),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(1.8), // Glowing neon gradient border
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.2),
          color: Colors.white,
        ),
        child: Row(
          children: [
            // Store Logo with Store Border
            Container(
              width: 60,
              height: 60,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Colors.white,
                border: Border.all(
                  color: borderGradient[0].withValues(alpha: 0.25),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: borderGradient[0].withValues(alpha: 0.12),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  logoUrl.isNotEmpty ? logoUrl : 'assets/images/$title.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.store,
                      size: 28,
                      color: Colors.grey.shade600,
                    );
                  },
                ),
              ),
            ),

            const SizedBox(width: 12),

            // Price Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Purple Pill Price
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 2.5,
                        ),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [primaryPurple, Color(0xFF5C00C2)],
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          price,
                          style: GoogleFonts.mukta(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            height: 1.1,
                          ),
                        ),
                      ),
                      if (originalPrice != null) ...[
                        const SizedBox(width: 6),
                        Text(
                          originalPrice,
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 13,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      if (discountPercentage != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: successGreen.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: successGreen.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Text(
                            "${discountPercentage.toStringAsFixed(0)}% OFF",
                            style: GoogleFonts.mukta(
                              color: successGreen,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              height: 1.1,
                            ),
                          ),
                        ),
                      const SizedBox(width: 6),
                      Row(
                        children: [
                          Icon(Icons.bolt,
                              size: 14, color: Colors.amber.shade700),
                          Text(
                            deliveryTime ?? "FREE delivery",
                            style: GoogleFonts.mukta(
                              color: Colors.grey.shade600,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Buy Button with Store Gradient & Arrow
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: buttonGradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: buttonGradient[0].withValues(alpha: 0.40),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  elevation: 0,
                ),
                onPressed: onTap,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Buy",
                      style: GoogleFonts.mukta(
                        color: whiteColor,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      size: 14,
                      color: whiteColor,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
