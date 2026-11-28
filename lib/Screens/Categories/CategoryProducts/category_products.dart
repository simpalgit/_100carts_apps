import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carts_app/Models/category_model.dart';
import 'package:carts_app/Screens/Cart/cart_controller.dart';
import 'package:carts_app/Screens/WishList/wishlist_controller.dart';
import 'package:carts_app/Utils/appcolors.dart';
import 'package:carts_app/Utils/common_functions.dart';
import 'package:carts_app/Utils/images.dart';
import 'package:carts_app/Utils/route_names.dart';
import 'package:carts_app/Widgets/custom_image.dart';
import 'package:carts_app/Widgets/no_data_found.dart';
import 'package:carts_app/Widgets/page_loader.dart';
import 'package:carts_app/Widgets/paginated_list_view.dart';
import 'package:carts_app/Widgets/shimmer_helper.dart';

import 'category_products_controller.dart';

class CategoryProducts extends StatefulWidget {
  const CategoryProducts({super.key});

  @override
  State<CategoryProducts> createState() => _CategoryProductsState();
}

class _CategoryProductsState extends State<CategoryProducts>
    with TickerProviderStateMixin {
  final CartController cartController = Get.isRegistered<CartController>()
      ? Get.find<CartController>()
      : Get.put(CartController());
  final categoryProductController = Get.put(CategoryProductController());
  CategoryModel category = CategoryModel();
  String parentCategoryName = "";

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      var data = Get.arguments;
      category = data['category'] as CategoryModel;
      parentCategoryName = data['parentCategoryName'] as String? ?? "";
      categoryProductController
          .getAttributeList(category.categoryId.toString())
          .then((value) =>
              categoryProductController.getProductList(0, "init", category));
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: homeBackColor,
        appBar: AppBar(
          backgroundColor: darkBlueColor,
          elevation: 0,
          automaticallyImplyLeading: true,
          iconTheme: const IconThemeData(color: whiteColor),
          title: Obx(() => Text(
                categoryProductController.selectedCat.value == null
                    ? ""
                    : categoryProductController.selectedCat.value!.name ?? "",
                style: GoogleFonts.mukta(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                    fontSize: 18,
                    color: whiteColor),
              )),
          actions: [
            IconButton(
                onPressed: () => CommonFunctions().checkIfLogin("Cart"),
                icon:
                    const Icon(Icons.shopping_bag_outlined, color: whiteColor)),
            InkWell(
              onTap: () => Get.toNamed(RouteName.productCategoryFilter),
              child: const Padding(
                padding: EdgeInsets.only(right: 12.0),
                child: Icon(
                  Icons.filter_list_outlined,
                  color: whiteColor,
                ),
              ),
            ),
          ],
        ),
        body: Obx(() => categoryProductController.paginatedModel.value == null
            ? const PageLoaderScreen()
            : categoryProductController.isLoading.value
                ? _buildLoadingGrid()
                : categoryProductController.isProductsEmpty.value
                    ? const NoDataFoundScreen(
                        image: Images.noDataFound,
                        passedData: "No Product Found ..",
                      )
                    : SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        controller: categoryProductController.scrollController,
                        child: Column(
                          children: [
                            // Promotional banner
                            _buildPromotionalBanner(),

                            // Products grid
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12.0),
                              child: PaginatedListView(
                                scrollController:
                                    categoryProductController.scrollController,
                                enabledPagination: true,
                                offset: categoryProductController
                                    .paginatedModel.value?.offset,
                                onPaginate: (int? offset) async {
                                  await categoryProductController
                                      .getProductList(
                                          offset!,
                                          "viewmore",
                                          categoryProductController
                                              .selectedCat.value!);
                                },
                                reverse: false,
                                totalSize: categoryProductController
                                    .paginatedModel.value?.totalSize,
                                itemView: GridView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    mainAxisExtent: 274,
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12.0,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 0, vertical: 12),
                                  itemCount: categoryProductController
                                      .productList.length,
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    var data = categoryProductController
                                        .productList[index];
                                    return _buildProductCard(data, index);
                                  },
                                ),
                              ),
                            ),

                            // Trust badges footer
                            _buildTrustBadges(),

                            const SizedBox(height: 20),
                          ],
                        ),
                      )));
  }

  String _resolveHeroImage({required bool isMensBottomwear}) {
    if (isMensBottomwear) {
      return Images.mensBottomwearHero;
    }
    // 1. Try category passed from previous screen
    final catImg = (category.image ?? '').trim();
    if (catImg.isNotEmpty &&
        catImg != Images.appLogo &&
        catImg != Images.categoryDummy) {
      return catImg;
    }

    // 2. Try selectedCat in controller
    final selImg =
        (categoryProductController.selectedCat.value?.image ?? '').trim();
    if (selImg.isNotEmpty &&
        selImg != Images.appLogo &&
        selImg != Images.categoryDummy) {
      return selImg;
    }

    // 3. Try first available product image from the category product list
    if (categoryProductController.productList.isNotEmpty) {
      for (final p in categoryProductController.productList) {
        final pImg = (p.latestImage?.image ?? '').trim();
        if (pImg.isNotEmpty) {
          return pImg;
        }
      }
    }
    return "";
  }

  Widget _buildPromotionalBanner() {
    final String catName =
        categoryProductController.selectedCat.value?.name ??
        category.name ??
        "Collection";
    final normalizedParent = parentCategoryName.toLowerCase();
    final normalizedName = catName.toLowerCase();
    final categoryContext =
        normalizedParent.isNotEmpty ? normalizedParent : normalizedName;
    final isMensBottomwear =
        categoryContext.contains("men") && !categoryContext.contains("women");
    final heroTitle = isMensBottomwear ? "Men's Bottom Wear" : catName;
    final heroImage = _resolveHeroImage(isMensBottomwear: isMensBottomwear);
    final bool isLocalHeroAsset = isMensBottomwear && heroImage.isNotEmpty;

    return SizedBox(
      height: 184,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background: Full cover if mens bottomwear, else vibrant gradient
          if (isLocalHeroAsset)
            Image.asset(heroImage, fit: BoxFit.cover)
          else
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFE4F7FF), Color(0xFFBFE8FF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),

          // Ambient decorative soft circles
          if (!isLocalHeroAsset) ...[
            Positioned(
              right: -20,
              top: -30,
              child: Container(
                height: 170,
                width: 170,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: primaryColor.withValues(alpha: 0.08),
                ),
              ),
            ),
          ],

          // Hero Product / Category Image on the Right
          if (!isLocalHeroAsset && heroImage.isNotEmpty)
            Positioned(
              right: 64,
              top: 14,
              child: Container(
                width: 104,
                height: 104,
                decoration: BoxDecoration(
                  color: whiteColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: whiteColor,
                    width: 3.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withValues(alpha: 0.18),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(7),
                child: ClipOval(
                  child: CustomImage(
                    image: heroImage,
                    imgHeight: 90,
                    imgWidth: 90,
                    boxFit: BoxFit.contain,
                  ),
                ),
              ),
            ),

          // Title & Subtitle on the Left
          Positioned(
            left: 18,
            top: 18,
            right: 175,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  heroTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.mukta(
                    color: darkNavy,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    height: 1.05,
                  ),
                ),
                Text(
                  "Collection",
                  maxLines: 1,
                  style: GoogleFonts.mukta(
                    color: darkNavy,
                    fontSize: 27,
                    fontWeight: FontWeight.w900,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  isMensBottomwear
                      ? "Jeans  |  Trousers  |  Shorts"
                      : "Best Deals  |  Top Quality",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.mukta(
                    color: darkNavy,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          // UP TO 70% OFF Circular Badge
          Positioned(
            top: 22,
            right: 12,
            child: Container(
              width: 78,
              height: 78,
              decoration: BoxDecoration(
                color: cashbackGold,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: darkNavy.withValues(alpha: 0.18),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "UP TO",
                    style: GoogleFonts.mukta(
                      color: Colors.red.shade800,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      height: 1,
                    ),
                  ),
                  Text(
                    "70%",
                    style: GoogleFonts.mukta(
                      color: Colors.red.shade800,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      height: 1,
                    ),
                  ),
                  Text(
                    "OFF",
                    style: GoogleFonts.mukta(
                      color: Colors.red.shade800,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      height: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 14,
            right: 14,
            bottom: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: whiteColor.withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  _buildTrustBadge(
                    Icons.workspace_premium_rounded,
                    "Premium\nQuality",
                    color: primaryPurple,
                  ),
                  _buildTrustBadge(
                    Icons.local_shipping_rounded,
                    "Fast\nDelivery",
                    color: primaryColor,
                  ),
                  _buildTrustBadge(
                    Icons.currency_rupee_rounded,
                    "Best\nPrices",
                    color: const Color(0xFFFFA000),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrustBadge(IconData icon, String label, {required Color color}) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 5),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.mukta(
                color: darkNavy,
                fontSize: 10,
                fontWeight: FontWeight.w600,
                height: 1.1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static const List<List<Color>> glowGradients = [
    [Color(0xFF7500E8), Color(0xFF00E5FF), Color(0xFF075BEA)], // Purple-Cyan-Blue
    [Color(0xFF00E676), Color(0xFFFFD600), Color(0xFFFF9100)], // Green-Yellow-Orange
    [Color(0xFF00B0FF), Color(0xFF2979FF), Color(0xFFD500F9)], // Cyan-Blue-Purple
    [Color(0xFF00E676), Color(0xFFAEEA00), Color(0xFFFF4081)], // Green-Lime-Pink
    [Color(0xFF00E676), Color(0xFF00E5FF), Color(0xFF2979FF)], // Green-Cyan-Blue
    [Color(0xFF7500E8), Color(0xFFFF4081), Color(0xFFFF9100)], // Purple-Pink-Orange
  ];

  Widget _buildProductCard(data, int index) {
    final colors = glowGradients[index % glowGradients.length];
    final bool inStock = data.status == "Active";
    final int price = data.activePrice?.price ?? 0;
    final int mrp = data.activePrice?.mrp ?? price;
    final double discount = mrp > price ? ((mrp - price) / mrp * 100) : 0;

    return InkWell(
      onTap: () =>
          Get.toNamed(RouteName.productDetail, arguments: {"product": data}),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: colors[0].withValues(alpha: 0.35),
              blurRadius: 10,
              spreadRadius: 1,
              offset: const Offset(0, 3),
            ),
            BoxShadow(
              color: colors[1].withValues(alpha: 0.20),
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
            borderRadius: BorderRadius.circular(16.2),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              // Product image with overlays
              SizedBox(
                height: 136,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      color: whiteColor,
                      padding: const EdgeInsets.all(8),
                      child: CustomImage(
                        image: data.latestImage == null
                            ? ""
                            : data.latestImage!.image!,
                        imgHeight: double.infinity,
                        imgWidth: double.infinity,
                        boxFit: BoxFit.contain,
                      ),
                    ),
                    // Wishlist heart
                    Positioned(
                      top: 6,
                      right: 6,
                      child: InkWell(
                        onTap: () => CommonFunctions()
                            .addRemoveCheckCart("home", null, data),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: whiteColor,
                            shape: BoxShape.circle,
                          ),
                          child: GetBuilder<WishListController>(
                              builder: (_) {
                            final isFav = data.isFavorite == true;
                            return Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              size: 19,
                              color: isFav ? Colors.red : Colors.grey,
                            );
                          }),
                        ),
                      ),
                    ),
                    // Stock badge
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 3, horizontal: 8),
                        decoration: BoxDecoration(
                          color: inStock ? successGreen : Colors.red.shade600,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          inStock ? "In Stock" : "Out of Stock",
                          style: GoogleFonts.mukta(
                            color: whiteColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Product details
              Padding(
                padding: const EdgeInsets.fromLTRB(9, 7, 9, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.title ?? "",
                      textAlign: TextAlign.start,
                      style: GoogleFonts.mukta(
                        color: const Color(0xFF111827),
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                        height: 1.1,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 7),
                    // Price row
                    Row(
                      children: [
                        // Purple price pill
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 9, vertical: 3),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [primaryPurple, Color(0xFF6200C8)],
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "\u{20B9}$price",
                            style: GoogleFonts.mukta(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: whiteColor),
                          ),
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            "\u{20B9}$mrp",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.mukta(
                              decoration: TextDecoration.lineThrough,
                              decorationColor: Colors.grey,
                              decorationThickness: 2.0,
                              fontSize: 11,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ),
                        if (discount > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Text(
                              "${discount.toStringAsFixed(0)}% OFF",
                              style: GoogleFonts.mukta(
                                color: Colors.red.shade700,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Compare Prices button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: darkBlueColor,
                          foregroundColor: whiteColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 7),
                          elevation: 0,
                        ),
                        onPressed: () {
                          Get.toNamed(
                            RouteName.productDetail,
                            arguments: {"product": data},
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.compare_arrows_rounded, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              "Compare Prices",
                              style: GoogleFonts.mukta(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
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

  Widget _buildTrustBadges() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 28, 12, 0),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF4FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _footerBadge(Icons.local_shipping_rounded, "Free\nDelivery",
              color: primaryColor),
          _footerBadge(Icons.autorenew_rounded, "Easy\nReturn",
              color: successGreen),
          _footerBadge(Icons.verified_user_rounded, "Secure\nPayment",
              color: darkNavy),
          _footerBadge(Icons.card_giftcard_rounded, "Extra\nCashback",
              color: cashbackGold),
        ],
      ),
    );
  }

  Widget _footerBadge(IconData icon, String label, {required Color color}) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.left,
              style: GoogleFonts.mukta(
                color: darkNavy,
                fontSize: 9,
                fontWeight: FontWeight.w700,
                height: 1.1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingGrid() {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisExtent: 268,
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12.0,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      itemBuilder: (context, index) {
        return _buildShimmerCard();
      },
      itemCount: 6,
    );
  }

  Widget _buildShimmerCard() {
    return Container(
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShimmerHelper(
              height: 136,
              width: double.infinity,
              borderRadius: 12,
            ),
            SizedBox(height: 12),
            ShimmerHelper(
              height: 12,
              width: double.infinity,
              borderRadius: 4,
            ),
            SizedBox(height: 6),
            ShimmerHelper(
              height: 12,
              width: 80,
              borderRadius: 4,
            ),
            SizedBox(height: 10),
            Row(
              children: [
                ShimmerHelper(height: 22, width: 60, borderRadius: 6),
                SizedBox(width: 8),
                ShimmerHelper(height: 14, width: 40, borderRadius: 4),
              ],
            ),
            Spacer(),
            ShimmerHelper(
              height: 36,
              width: double.infinity,
              borderRadius: 10,
            ),
          ],
        ),
      ),
    );
  }
}
