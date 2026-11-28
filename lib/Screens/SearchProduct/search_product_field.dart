import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:carts_app/Models/home_model.dart';
import 'package:carts_app/Screens/BottomHome/Components/item_card.dart';
import 'package:carts_app/Screens/SearchProduct/search_product_field_procider.dart';
import 'package:carts_app/Utils/appcolors.dart';
import 'package:carts_app/Utils/common_functions.dart';
import 'package:carts_app/Utils/images.dart';
import 'package:carts_app/Utils/route_names.dart';
import 'package:carts_app/Widgets/custom_image.dart';
import 'package:carts_app/Widgets/no_data_found.dart';
import 'package:carts_app/Widgets/page_loader.dart';
import 'package:nb_utils/nb_utils.dart' as nb;

class SearchProductField extends StatefulWidget {
  const SearchProductField({super.key});

  @override
  State<SearchProductField> createState() => _SearchProductFieldState();
}

class _SearchProductFieldState extends State<SearchProductField> {
  final controller = Get.put(SearchProductController());
  final RxBool isGridView = false.obs;

  @override
  void initState() {
    nb.setStatusBarColor(primaryColor);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (Get.arguments != null && Get.arguments["openCamera"] == true) {
        _showImageSourceModal(context);
      } else {
        controller.fetchData("");
      }
    });

    super.initState();
  }

  @override
  void dispose() {
    nb.setStatusBarColor(whiteColor);
    Get.delete<SearchProductController>();
    super.dispose();
  }

  void _showImageSourceModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext ctx) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.camera_alt_rounded,
                      color: primaryColor,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Search by Image",
                        style: GoogleFonts.mukta(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: blackColor,
                        ),
                      ),
                      Text(
                        "Snap or upload a photo to identify products with AI",
                        style: GoogleFonts.mukta(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.photo_camera, color: primaryColor),
                ),
                title: Text(
                  "Take Photo",
                  style: GoogleFonts.mukta(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  "Snap a photo of the item using your camera",
                  style: GoogleFonts.mukta(fontSize: 12, color: Colors.grey),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  controller.searchWithImage(ImageSource.camera);
                },
              ),
              const Divider(height: 1),
              ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.photo_library, color: Colors.green),
                ),
                title: Text(
                  "Upload from Gallery",
                  style: GoogleFonts.mukta(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  "Choose an existing image from your photo library",
                  style: GoogleFonts.mukta(fontSize: 12, color: Colors.grey),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  controller.searchWithImage(ImageSource.gallery);
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => CommonFunctions.hideKeyboard(context),
      child: Scaffold(
        backgroundColor: whiteColor,
        body: SafeArea(
          child: Column(
            children: [
              Container(
                color: primaryColor,
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => Get.back(),
                      child: const Icon(
                        Icons.chevron_left_rounded,
                        color: whiteColor,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: controller.searchController,
                        style: GoogleFonts.mukta(color: blackColor),
                        onChanged: (value) =>
                            controller.updateSearchQuery(value),
                        decoration: InputDecoration(
                          hintText: 'Search Product...',
                          hintStyle: GoogleFonts.mukta(color: Colors.grey),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: blackColor,
                          ),
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Obx(() => controller.searchQuery.value.isNotEmpty
                                  ? IconButton(
                                      icon: const Icon(
                                        Icons.close,
                                        color: Colors.grey,
                                        size: 20,
                                      ),
                                      onPressed: () => controller.clearSearch(),
                                    )
                                  : const SizedBox.shrink()),
                              IconButton(
                                icon: const Icon(
                                  Icons.camera_alt_outlined,
                                  color: primaryColor,
                                  size: 22,
                                ),
                                tooltip: "Search by Image",
                                onPressed: () => _showImageSourceModal(context),
                              ),
                            ],
                          ),
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(color: borderColor),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // AI Scanning / Detecting Indicator Banner
              Obx(() {
                if (!controller.isDetectingImage.value) {
                  return const SizedBox.shrink();
                }
                return Container(
                  width: double.infinity,
                  color: primaryColor.withOpacity(0.08),
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: primaryColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        "AI detecting product from image...",
                        style: GoogleFonts.mukta(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                );
              }),

              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const PageLoaderScreen();
                  }
                  if (controller.productList.isEmpty) {
                    return const Center(
                      child: NoDataFoundScreen(
                        passedData: "Search for product",
                        image: Images.searchImage,
                      ),
                    );
                  }
                  return Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          border: Border(
                            bottom: BorderSide(
                              color: Colors.grey.shade200,
                              width: 1,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${controller.productList.length} Products Found",
                              style: GoogleFonts.mukta(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            Row(
                              children: [
                                InkWell(
                                  onTap: () => isGridView.value = false,
                                  borderRadius: BorderRadius.circular(6),
                                  child: Container(
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: !isGridView.value
                                          ? primaryColor.withOpacity(0.12)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Icon(
                                      Icons.view_agenda_rounded,
                                      size: 20,
                                      color: !isGridView.value
                                          ? primaryColor
                                          : Colors.grey.shade500,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                InkWell(
                                  onTap: () => isGridView.value = true,
                                  borderRadius: BorderRadius.circular(6),
                                  child: Container(
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: isGridView.value
                                          ? primaryColor.withOpacity(0.12)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Icon(
                                      Icons.grid_view_rounded,
                                      size: 20,
                                      color: isGridView.value
                                          ? primaryColor
                                          : Colors.grey.shade500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: isGridView.value
                            ? _buildGridView(controller.productList)
                            : _buildListView(controller.productList),
                      ),
                    ],
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGridView(List<ProductModel> products) {
    return GridView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 14,
        mainAxisExtent: 360,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ItemCard(
          index: index,
          productModel: products[index],
        );
      },
    );
  }

  Widget _buildListView(List<ProductModel> products) {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: products.length,
      itemBuilder: (context, index) {
        var data = products[index];
        final bool isAmazon =
            data.product?.category?.name?.toLowerCase() == 'amazon';
        final price = data.activePrice?.price;
        final mrp = data.activePrice?.mrp;
        final discount = data.activePrice?.discount;

        void openProduct() => Get.toNamed(
              RouteName.productDetail,
              arguments: {"product": data},
            );

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          color: whiteColor,
          elevation: 2,
          shadowColor: Colors.black.withOpacity(0.08),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.shade200),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: openProduct,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          height: 132,
                          width: 132,
                          color: Colors.grey.shade50,
                          child: CustomImage(
                            image: data.latestImage?.image ?? "",
                            boxFit: BoxFit.contain,
                            imgHeight: 132,
                            imgWidth: 132,
                          ),
                        ),
                      ),
                      if (discount != null && discount.toString() != "0")
                        Positioned(
                          top: 4,
                          left: 4,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: successGreen,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              "$discount% OFF",
                              style: GoogleFonts.mukta(
                                color: whiteColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                isAmazon
                                    ? "Amazon"
                                    : data.product?.category?.name ?? "",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.mukta(
                                  fontSize: 15,
                                  color: primaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            if (data.rating != null && data.rating! > 0) ...[
                              const Icon(Icons.star,
                                  size: 18, color: Colors.amber),
                              const SizedBox(width: 2),
                              Text(
                                "${data.rating}",
                                style: GoogleFonts.mukta(
                                  fontSize: 15,
                                  color: Colors.black54,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          data.title ?? "",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.mukta(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            height: 1.2,
                            color: blackColor,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 2,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            if (price != null && price > 0)
                              Text(
                                "₹$price",
                                style: GoogleFonts.mukta(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: primaryPurple,
                                ),
                              ),
                            if (mrp != null && mrp > (price ?? 0))
                              Text(
                                "₹$mrp",
                                style: GoogleFonts.mukta(
                                  decoration: TextDecoration.lineThrough,
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            if (discount != null &&
                                discount.toString() != "0")
                              Text(
                                "$discount% off",
                                style: GoogleFonts.mukta(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                  color: successGreen,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        SizedBox(
                          height: 28,
                          child: TextButton.icon(
                            onPressed: openProduct,
                            style: TextButton.styleFrom(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 6),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              visualDensity: VisualDensity.compact,
                            ),
                            icon: const Icon(Icons.compare_arrows, size: 18),
                            label: Text(
                              "Compare prices",
                              style: GoogleFonts.mukta(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.grey,
                    size: 30,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
