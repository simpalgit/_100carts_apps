import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carts_app/Screens/MainHomeScreen/main_home_screen_controller.dart';
import 'package:carts_app/Utils/appcolors.dart';
import 'package:carts_app/Utils/route_names.dart';

class PinnedAppBar extends SliverPersistentHeaderDelegate {
  @override
  double get minExtent => 64;

  @override
  double get maxExtent => 64;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      height: 64,
      padding: const EdgeInsets.only(top: 7, left: 12, right: 12, bottom: 7),
      color: homeBackColor,
      child: InkWell(
        onTap: () {
          HomeScreenController controller = Get.find();
          Get.toNamed(RouteName.searchProductField)!
              .then((value) => controller.getNearbyHomeData());
        },
        child: Container(
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: primaryPurple.withValues(alpha: 0.55),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withValues(alpha: 0.16),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
              BoxShadow(
                color: primaryPurple.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
          child: Row(
            children: [
              const Icon(Icons.search, color: primaryColor, size: 24),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Search by Keyword or Product ID',
                  style: TextStyle(
                    color: Color(0xFF7A869A),
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(
                width: 40,
                height: 40,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    Get.toNamed(RouteName.searchProductField,
                        arguments: {"openCamera": true});
                  },
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    color: primaryColor,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
