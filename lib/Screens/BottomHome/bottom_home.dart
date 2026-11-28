import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carts_app/Screens/MainHomeScreen/main_home_screen_controller.dart';
import 'package:carts_app/Utils/appcolors.dart';
import 'package:carts_app/Utils/images.dart';
import 'package:carts_app/Utils/local_shared_preferences.dart';
import 'package:carts_app/Utils/route_names.dart';

import 'Components/banner_slider.dart';
import 'Components/category_section.dart';
import 'Components/footer_section.dart';
import 'Components/pinnedappbar.dart';
import 'Components/product_categories.dart';
import 'Components/product_horizontal_list.dart';

class BottomHomeScreen extends StatefulWidget {
  const BottomHomeScreen({super.key});

  @override
  State<BottomHomeScreen> createState() => _BottomHomeScreenState();
}

class _BottomHomeScreenState extends State<BottomHomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  Future<void> _openIfLoggedIn(String route, String from) async {
    final isLogin = await LocalPreferences().getLoginBool() ?? false;
    if (!isLogin) {
      Get.toNamed(RouteName.signInScreen, arguments: {
        "fromMainBottom": false,
        "from": from,
      });
      return;
    }
    final homeController = Get.find<HomeScreenController>();
    Get.toNamed(route)!.then((_) => homeController.getNearbyHomeData());
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 400) {
        if (tabController.index == 0) {
          final homeController = Get.find<HomeScreenController>();
          homeController.loadMoreProducts();
        }
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: homeBackColor,
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          slivers: <Widget>[
            /// 🔥 HEADER: Logo + Tagline + Cart/Wishlist Icons
            SliverToBoxAdapter(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                color: homeBackColor,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    /// Logo already includes its own red frame.
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        Images.appLogo,
                        width: 58,
                        height: 58,
                        fit: BoxFit.cover,
                      ),
                    ),

                    /// 🔥 CENTER TAGLINE TEXT & SMART SHOPPING PILL
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: RichText(
                                textAlign: TextAlign.center,
                                text: const TextSpan(
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: primaryColor,
                                  ),
                                  children: [
                                    TextSpan(text: "Compare, Shop & "),
                                    TextSpan(
                                      text: "Save",
                                      style: TextStyle(color: successGreen),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            // Golden curved line / underline accent
                            Container(
                              height: 2,
                              width: 90,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Colors.transparent,
                                    cashbackGold,
                                    Colors.transparent,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            const SizedBox(height: 4),
                            // Smart Shopping Starts Here Pill
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4, horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: const LinearGradient(
                                  colors: [primaryPurple, Color(0xFFC2185B)],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: primaryPurple.withOpacity(0.3),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Text(
                                    "Smart Shopping ",
                                    style: TextStyle(
                                      color: whiteColor,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    "Starts Here",
                                    style: TextStyle(
                                      color: cashbackGold,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// 🔥 RIGHT SIDE ICONS
                    Row(
                      children: [
                        SizedBox(
                          width: 40,
                          height: 48,
                          child: InkWell(
                            onTap: () => _openIfLoggedIn(
                              RouteName.cartScreen,
                              "Cart",
                            ),
                            child: const Icon(Icons.shopping_cart_outlined,
                                size: 25, color: darkNavy),
                          ),
                        ),
                        const SizedBox(width: 2),
                        SizedBox(
                          width: 40,
                          height: 48,
                          child: InkWell(
                            onTap: () => _openIfLoggedIn(
                              RouteName.wishListScreen,
                              "WishList",
                            ),
                            child: const Icon(Icons.favorite_border,
                                size: 25, color: darkNavy),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 8),
            ),

            /// 🔥 PINNED SEARCH BAR
            SliverPersistentHeader(
              pinned: true,
              delegate: PinnedAppBar(),
            ),

            /// 🔥 MAIN CONTENT
            SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 10),

                const OfferBannerSlider(),

                const SizedBox(height: 10),

                const CategorySection(),

                const SizedBox(height: 10),

                const ShopByCategories(),

                const SizedBox(height: 10),

                ProductCategories(
                  tabController: tabController,
                ),

                const SizedBox(height: 15),

                /// 🔥 FOOTER (NOW PROPERLY VISIBLE)
                const BottomFooter(),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
