import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carts_app/Screens/BottomHome/bottom_home_controller.dart';
import 'package:carts_app/Screens/MainHomeScreen/Component/navigation_bar_controller.dart';
import 'package:carts_app/Screens/MainHomeScreen/main_home_screen_controller.dart';
import 'package:carts_app/Utils/appcolors.dart';

import 'item_card.dart';

class ProductCategories extends StatefulWidget {
  final TabController tabController;
  const ProductCategories({super.key, required this.tabController});

  @override
  State<ProductCategories> createState() => _ProductCategoriesState();
}

class _ProductCategoriesState extends State<ProductCategories> {
  final HomeScreenController mainController = Get.find();
  final BottomHomeController bottomController = Get.find();

  int _productCount() {
    if (widget.tabController.index == 1) {
      return mainController.topRatedProductList.length;
    }
    if (widget.tabController.index == 2) {
      return mainController.bestSellerProductList.length;
    }
    return mainController.allProductList.length;
  }

  Widget _buildTabItem(int index, String label, Color activeColor) {
    final isSelected = widget.tabController.index == index;
    return InkWell(
      onTap: () {
        widget.tabController.index = index;
        setState(() {});
      },
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: GoogleFonts.mukta(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                color: isSelected ? activeColor : Colors.grey.shade600,
              ),
            ),
            if (isSelected)
              Container(
                margin: const EdgeInsets.only(top: 2),
                height: 3,
                width: 38,
                decoration: BoxDecoration(
                  color: activeColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              )
            else
              const SizedBox(height: 3),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Sleek Tab Bar Container (Matching Screenshot 1)
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: borderColor.withValues(alpha: 0.7)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTabItem(0, "Our Products", const Color(0xFF075BEA)),
              Container(height: 16, width: 1, color: Colors.grey.shade300),
              _buildTabItem(1, "Top Rated", const Color(0xFF08A83B)),
              Container(height: 16, width: 1, color: Colors.grey.shade300),
              _buildTabItem(2, "Best Seller", const Color(0xFFE65100)),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Obx(
          () => mainController.isNearLoading.value
              ? const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: SizedBox(
                      width: 28,
                      height: 28,
                      child: CircularProgressIndicator(
                        color: primaryColor,
                        strokeWidth: 2.5,
                      ),
                    ),
                  ),
                )
              : _productCount() == 0
                  ? Padding(
                      padding: const EdgeInsets.symmetric(vertical: 28),
                      child: Center(
                        child: Text(
                          "No products to show right now",
                          style: GoogleFonts.mukta(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                  : GridView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10.0,
                    mainAxisSpacing: 12.0,
                    mainAxisExtent: 310,
                  ),
                  itemCount: _productCount(),
                  itemBuilder: (BuildContext context, int index) {
                    final products = widget.tabController.index == 1
                        ? mainController.topRatedProductList
                        : widget.tabController.index == 2
                            ? mainController.bestSellerProductList
                            : mainController.allProductList;
                    return ItemCard(
                      index: index,
                      productModel: products[index],
                    );
                  },
                ),
        ),
        Obx(() {
          if (mainController.isMoreProductsLoading.value) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: primaryColor,
                  ),
                ),
              ),
            );
          }
          if (_productCount() == 0) {
            return const SizedBox.shrink();
          }
          if (widget.tabController.index == 0) {
            if (!mainController.hasMoreProducts.value) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Center(
                  child: Text(
                    "No more products",
                    style: GoogleFonts.mukta(color: Colors.grey, fontSize: 13),
                  ),
                ),
              );
            }
            return TextButton.icon(
              onPressed: () {
                mainController.loadMoreProducts();
              },
              icon: const Icon(Icons.add_circle_outline_sharp,
                  color: primaryColor),
              label: Text(
                'Load More Items',
                style: GoogleFonts.mukta(
                  color: primaryColor,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }
          return TextButton.icon(
            onPressed: () {
              final homeController = BottomNavigiationController();
              homeController.navListener.sink.add(1);
              mainController.onChangeIndex(1);
            },
            icon:
                const Icon(Icons.add_circle_outline_sharp, color: primaryColor),
            label: Text(
              'View More Items',
              style: GoogleFonts.mukta(
                color: primaryColor,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        }),
      ],
    );
  }
}
