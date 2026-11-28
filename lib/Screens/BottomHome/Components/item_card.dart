import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carts_app/Models/home_model.dart';
import 'package:carts_app/Models/product_id_model.dart';
import 'package:carts_app/Screens/MainHomeScreen/main_home_screen_controller.dart';
import 'package:carts_app/Utils/appcolors.dart';
import 'package:carts_app/Utils/route_names.dart';
import 'package:carts_app/Widgets/custom_image.dart';
import 'package:carts_app/Widgets/heart_widget.dart';

class ItemCard extends StatefulWidget {
  final ProductModel productModel;
  final int index;

  const ItemCard({
    super.key,
    required this.productModel,
    this.index = 0,
  });

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
      duration: const Duration(milliseconds: 200), vsync: this, value: 1.0);

  ProductModel product = ProductModel();
  List<ProductIdModel> prodIdList = [];

  static const List<List<Color>> glowGradients = [
    [Color(0xFF7500E8), Color(0xFF00E5FF), Color(0xFF075BEA)], // Purple-Cyan-Blue
    [Color(0xFF00E676), Color(0xFFFFD600), Color(0xFFFF9100)], // Green-Yellow-Orange
    [Color(0xFF00B0FF), Color(0xFF2979FF), Color(0xFFD500F9)], // Cyan-Blue-Purple
    [Color(0xFF00E676), Color(0xFFAEEA00), Color(0xFFFF4081)], // Green-Lime-Pink
    [Color(0xFF00E676), Color(0xFF00E5FF), Color(0xFF2979FF)], // Green-Cyan-Blue
    [Color(0xFF7500E8), Color(0xFFFF4081), Color(0xFFFF9100)], // Purple-Pink-Orange
  ];

  @override
  Widget build(BuildContext context) {
    final colors = glowGradients[widget.index % glowGradients.length];
    final discount = widget.productModel.activePrice?.discount;
    final price = widget.productModel.activePrice?.price ?? 0;
    final mrp = widget.productModel.activePrice?.mrp ?? 0;
    final catName = widget.productModel.product?.category?.name ?? "";
    final isWomenOrKid = catName.toLowerCase().contains("kid") ||
        catName.toLowerCase().contains("women") ||
        catName.toLowerCase().contains("baby") ||
        catName.toLowerCase().contains("girl");
    final catColor = isWomenOrKid ? const Color(0xFFE91E63) : primaryColor;
    final catIcon = catName.toLowerCase().contains("electric")
        ? Icons.electric_bolt
        : (isWomenOrKid ? Icons.face_3 : Icons.person);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: colors[0].withOpacity(0.35),
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(0, 3),
          ),
          BoxShadow(
            color: colors[1].withOpacity(0.2),
            blurRadius: 14,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(1.8), // Neon gradient border
      child: Container(
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(14.2),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(14.2),
          hoverColor: Colors.transparent,
          onTap: () => Get.toNamed(
            RouteName.productDetail,
            arguments: {"product": widget.productModel},
          )!.then((value) {
            if (Get.isRegistered<HomeScreenController>()) {
              Get.find<HomeScreenController>().getNearbyHomeData();
            }
          }),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image Section with top badges
              Expanded(
                flex: 5,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(14),
                      ),
                      child: Container(
                        width: double.infinity,
                        height: double.infinity,
                        color: Colors.white,
                        padding: const EdgeInsets.all(10),
                        child: CustomImage(
                          image: widget.productModel.latestImage == null
                              ? ""
                              : widget.productModel.latestImage!.image ?? "",
                          boxFit: BoxFit.contain,
                          imgWidth: double.infinity,
                          imgHeight: double.infinity,
                        ),
                      ),
                    ),
                    // Green Discount Badge (top-left)
                    if (discount != null && discount.toString() != "0")
                      Positioned(
                        left: 8,
                        top: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(
                            color: successGreen,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "${discount is num ? discount.toStringAsFixed(2) : discount}%\nOFF",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.mukta(
                              color: whiteColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 9.5,
                              height: 1.1,
                            ),
                          ),
                        ),
                      ),
                    // Wishlist Button (top-right outline heart)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: WishListWidget(
                        from: "home",
                        homeProductModel: widget.productModel,
                        product: null,
                        controller: _controller,
                      ),
                    ),
                  ],
                ),
              ),
              // Divider / subtle line
              Container(
                height: 1,
                color: Colors.grey.shade100,
              ),
              // Product Details Section
              Expanded(
                flex: 4,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Category Badge with icon
                      Row(
                        children: [
                          Icon(catIcon, size: 13, color: catColor),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              catName,
                              textAlign: TextAlign.left,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: GoogleFonts.mukta(
                                fontSize: 11,
                                color: catColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      // Product Title
                      Text(
                        widget.productModel.title ?? "",
                        style: GoogleFonts.mukta(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                          height: 1.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      // Rating
                      Row(
                        children: [
                          const Icon(Icons.star, size: 13, color: Colors.amber),
                          const SizedBox(width: 3),
                          Text(
                            (widget.productModel.rating ?? 0.0)
                                .toStringAsFixed(1),
                            style: GoogleFonts.mukta(
                              fontSize: 11,
                              color: Colors.black54,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      // Price + MRP + Cart button
                      Row(
                        children: [
                          // Purple Pill Price
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 9, vertical: 3),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [primaryPurple, Color(0xFF5C00C2)],
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              "₹$price",
                              style: GoogleFonts.mukta(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: whiteColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          // Strikethrough MRP
                          if (mrp > price)
                            Expanded(
                              child: Text(
                                "₹$mrp",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.mukta(
                                  decoration: TextDecoration.lineThrough,
                                  decorationColor: Colors.grey,
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                              ),
                            )
                          else
                            const Spacer(),
                          // Yellow Cart Button with plus
                          Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [cashbackGold, Color(0xFFFFB300)],
                              ),
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: cashbackGold.withOpacity(0.5),
                                  blurRadius: 4,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.add_shopping_cart,
                              size: 16,
                              color: darkNavy,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
