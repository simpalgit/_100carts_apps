import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carts_app/Models/category_model.dart';
import 'package:carts_app/Utils/appcolors.dart';
import 'package:carts_app/Utils/images.dart';
import 'package:carts_app/Utils/route_names.dart';
import 'package:carts_app/Widgets/common_appbar.dart';
import 'package:carts_app/Widgets/custom_image.dart';
import 'package:carts_app/Widgets/no_data_found.dart';

import 'sub_category_controller.dart';

const List<List<Color>> _subGlowGradients = [
  [Color(0xFF7500E8), Color(0xFF00E5FF), Color(0xFF075BEA)], // Purple-Cyan-Blue
  [Color(0xFF00E676), Color(0xFFFFD600), Color(0xFFFF9100)], // Green-Yellow-Orange
  [Color(0xFF00B0FF), Color(0xFF2979FF), Color(0xFFD500F9)], // Cyan-Blue-Purple
  [Color(0xFF00E676), Color(0xFFAEEA00), Color(0xFFFF4081)], // Green-Lime-Pink
  [Color(0xFF00E676), Color(0xFF00E5FF), Color(0xFF2979FF)], // Green-Cyan-Blue
  [Color(0xFF7500E8), Color(0xFFFF4081), Color(0xFFFF9100)], // Purple-Pink-Orange
];

class SubCategoryScreen extends StatefulWidget {
  const SubCategoryScreen({super.key});

  @override
  State<SubCategoryScreen> createState() => _SubCategoryScreenState();
}

class _SubCategoryScreenState extends State<SubCategoryScreen> {
  final controller = Get.put(SubCategoryController());
  CategoryModel categoryModel = CategoryModel();
  String rootCategoryName = "";
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      var data = Get.arguments;
      categoryModel = data['cateogory'] as CategoryModel;
      rootCategoryName =
          data['parentCategoryName'] as String? ?? categoryModel.name ?? "";
      controller.getInit(categoryModel);
      if (categoryModel.children == null || categoryModel.children!.isEmpty) {
        Get.offNamed(RouteName.categoryProducts, arguments: {
          'category': categoryModel,
          'parentCategoryName': rootCategoryName,
        });
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          appBar:
              commonAppBar(context: context, heading: categoryModel.name ?? ""),
          body: controller.categoryModel.value == null
              ? const SizedBox()
              : controller.categoryModel.value!.children!.isEmpty
                  ? const NoDataFoundScreen(
                      passedData: "No Data Found.", image: Images.noDataFound)
                  : GridView.builder(
                      physics: const BouncingScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 2.0,
                              mainAxisSpacing: 2.0,
                              mainAxisExtent: 150),
                      itemCount:
                          controller.categoryModel.value!.children!.length,
                      itemBuilder: (BuildContext context, int index) {
                        var cateogory =
                            controller.categoryModel.value!.children![index];
                        return InkWell(
                            onTap: () {
                              if (cateogory.children != null &&
                                  cateogory.children!.isNotEmpty) {
                                Get.toNamed(RouteName.subSubCategoryScreen,
                                    arguments: {
                                      'cateogory': cateogory,
                                      'parentCategoryName': rootCategoryName,
                                    });
                              } else {
                                Get.toNamed(RouteName.categoryProducts,
                                    arguments: {
                                      'category': cateogory,
                                      'parentCategoryName': rootCategoryName,
                                    });
                              }
                            },
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 1, vertical: 5),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      gradient: LinearGradient(
                                        colors: _subGlowGradients[index % _subGlowGradients.length],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: _subGlowGradients[index % _subGlowGradients.length][0].withValues(alpha: 0.28),
                                          blurRadius: 7,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    padding: const EdgeInsets.all(1.8),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(13.2),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(13.2),
                                        child: CustomImage(
                                          image: cateogory.image ?? "",
                                          imgHeight: 78,
                                          imgWidth: 78,
                                          boxFit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Text(
                                    cateogory.name ?? "",
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    style: GoogleFonts.mukta(
                                        color: blackColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12),
                                  ),
                                ],
                              ),
                            ));
                      },
                    ),
        ));
  }
}

class SubSubCategoryScreen extends StatefulWidget {
  const SubSubCategoryScreen({super.key});

  @override
  State<SubSubCategoryScreen> createState() => _SubSubCategoryScreenState();
}

class _SubSubCategoryScreenState extends State<SubSubCategoryScreen> {
  final controller = Get.put(SubSubCategoryController());
  CategoryModel categoryModel = CategoryModel();
  String rootCategoryName = "";

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      var data = Get.arguments;
      categoryModel = data['cateogory'] as CategoryModel;
      rootCategoryName =
          data['parentCategoryName'] as String? ?? categoryModel.name ?? "";
      controller.getInit(categoryModel);
      if (categoryModel.children == null || categoryModel.children!.isEmpty) {
        Get.offNamed(RouteName.categoryProducts, arguments: {
          'category': categoryModel,
          'parentCategoryName': rootCategoryName,
        });
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          appBar:
              commonAppBar(context: context, heading: categoryModel.name ?? ""),
          body: controller.categoryModel.value == null
              ? const SizedBox()
              : controller.categoryModel.value!.children!.isEmpty
                  ? const NoDataFoundScreen(
                      passedData: "No Data Found.", image: Images.noDataFound)
                  : GridView.builder(
                      physics: const BouncingScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 2.0,
                              mainAxisSpacing: 2.0,
                              mainAxisExtent: 150),
                      itemCount:
                          controller.categoryModel.value!.children!.length,
                      itemBuilder: (BuildContext context, int index) {
                        var cateogory =
                            controller.categoryModel.value!.children![index];
                        return InkWell(
                            onTap: () => Get.toNamed(RouteName.categoryProducts,
                                    arguments: {
                                      "category": cateogory,
                                      "parentCategoryName": rootCategoryName,
                                    }),
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 1, vertical: 5),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      gradient: LinearGradient(
                                        colors: _subGlowGradients[index % _subGlowGradients.length],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: _subGlowGradients[index % _subGlowGradients.length][0].withValues(alpha: 0.28),
                                          blurRadius: 7,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    padding: const EdgeInsets.all(1.8),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(13.2),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(13.2),
                                        child: CustomImage(
                                          image: cateogory.image ?? "",
                                          imgHeight: 78,
                                          imgWidth: 78,
                                          boxFit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Text(
                                    cateogory.name ?? "",
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    style: GoogleFonts.mukta(
                                        color: blackColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12),
                                  ),
                                ],
                              ),
                            ));
                      },
                    ),
        ));
  }
}
