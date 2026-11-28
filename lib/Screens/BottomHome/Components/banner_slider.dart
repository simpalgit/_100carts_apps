import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carts_app/Screens/MainHomeScreen/main_home_screen_controller.dart';
import 'package:carts_app/Utils/appcolors.dart';
import 'package:carts_app/Widgets/custom_image.dart';

class OfferBannerSlider extends StatefulWidget {
  const OfferBannerSlider({super.key});

  @override
  State<OfferBannerSlider> createState() => _OfferBannerSliderState();
}

class _OfferBannerSliderState extends State<OfferBannerSlider> {
  static const List<String> _fallbackBanners = [
    'assets/images/banner_cashback_wallet.jpg',
    'assets/images/banner_cashback_cart.jpg',
  ];

  int _current = 0;

  @override
  Widget build(BuildContext context) {
    final home = Get.find<HomeScreenController>();
    return Obx(() {
      final apiBanners = home.sliderList
          .map((slider) => slider.banner ?? '')
          .where((url) => url.trim().isNotEmpty)
          .toList();
      final banners = apiBanners.isEmpty ? _fallbackBanners : apiBanners;
      final fromApi = apiBanners.isNotEmpty;
      final index = _current >= banners.length ? 0 : _current;

      return Column(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: 196,
              viewportFraction: 1,
              autoPlay: banners.length > 1,
              autoPlayInterval: const Duration(seconds: 4),
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              onPageChanged: (page, reason) {
                setState(() => _current = page);
              },
            ),
            items: banners
                .map(
                  (path) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: fromApi
                          ? CustomImage(
                              image: path,
                              imgHeight: 196,
                              imgWidth: double.infinity,
                              boxFit: BoxFit.cover,
                            )
                          : Image.asset(
                              path,
                              width: double.infinity,
                              height: 196,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                )
                .toList(),
          ),
          if (banners.length > 1) ...[
            const SizedBox(height: 8),
            DotsIndicator(
              dotsCount: banners.length,
              position: index,
              decorator: DotsDecorator(
                activeColor: primaryColor,
                color: Colors.grey.shade400,
                activeSize: const Size(18, 6),
                size: const Size(6, 6),
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ],
        ],
      );
    });
  }
}

/// Default cashback banner shown when no API banner is available matching Screenshot 1.
class CashbackDefaultBanner extends StatelessWidget {
  const CashbackDefaultBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF7500E8), Color(0xFF4A00B3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7500E8).withOpacity(0.35),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 100CARTS Logo Pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.shopping_cart, color: primaryColor, size: 16),
                const SizedBox(width: 4),
                Text(
                  "100CARTS",
                  style: GoogleFonts.mukta(
                    color: primaryPurple,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  "COMPARE. SHOP. SAVE.",
                  style: GoogleFonts.mukta(
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w600,
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "GET",
                      style: GoogleFonts.mukta(
                        color: whiteColor,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 2),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF1744), Color(0xFFC62828)],
                        ),
                        borderRadius: BorderRadius.circular(6),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 4,
                            offset: const Offset(1, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        "CASHBACK",
                        style: GoogleFonts.mukta(
                          color: cashbackGold,
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.2,
                          height: 1.1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      "ON EVERY PURCHASE",
                      style: GoogleFonts.mukta(
                        color: whiteColor,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
              // 3D Wallet & Coins illustration
              Expanded(
                flex: 4,
                child: SizedBox(
                  height: 95,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Blue Wallet
                      Container(
                        width: 75,
                        height: 55,
                        decoration: BoxDecoration(
                          color: const Color(0xFF00B0FF),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Container(
                            width: 14,
                            height: 14,
                            margin: const EdgeInsets.only(right: 6),
                            decoration: const BoxDecoration(
                              color: cashbackGold,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                      // Gold rupee coins
                      Positioned(
                        top: 4,
                        right: 14,
                        child: _coin(26),
                      ),
                      Positioned(
                        top: 14,
                        left: 12,
                        child: _coin(22),
                      ),
                      // Gift box
                      Positioned(
                        bottom: 0,
                        right: 4,
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF1744),
                            borderRadius: BorderRadius.circular(6),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.card_giftcard,
                            color: cashbackGold,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // 3 Feature Pills
          Row(
            children: [
              _featurePill(Icons.percent_rounded, "Best Prices", Colors.red),
              const SizedBox(width: 6),
              _featurePill(
                  Icons.account_balance_wallet, "Extra Cashback", Colors.green),
              const SizedBox(width: 6),
              _featurePill(Icons.verified_user_rounded, "100% Safe & Secure",
                  primaryColor),
            ],
          ),
          const SizedBox(height: 10),
          // Shop more, Save more, Earn more pill
          Container(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: const LinearGradient(
                colors: [Color(0xFF00C853), Color(0xFF057A2A)],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.shopping_cart, color: whiteColor, size: 14),
                const SizedBox(width: 6),
                Text(
                  "SHOP MORE • SAVE MORE • EARN MORE",
                  style: GoogleFonts.mukta(
                    color: whiteColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _coin(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFFFFEA00), Color(0xFFFFB300)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
          ),
        ],
      ),
      alignment: Alignment.center,
      child: const Text(
        "₹",
        style: TextStyle(
          color: Color(0xFF8A6500),
          fontWeight: FontWeight.w900,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _featurePill(IconData icon, String label, Color iconColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: iconColor, size: 13),
            const SizedBox(width: 3),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.mukta(
                  color: darkNavy,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
