import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:carts_app/Models/home_model.dart';
import 'package:carts_app/Repositories/main_home_repository.dart';
import 'package:carts_app/Utils/common_functions.dart';
import 'package:carts_app/Utils/image_search_service.dart';

class SearchProductController extends GetxController {
  MainHomeRepository productRepository = MainHomeRepository();
  RxBool isLoading = false.obs;
  RxBool isDetectingImage = false.obs;
  var searchQuery = ''.obs;
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    debounce(searchQuery, (_) {
      fetchData(searchQuery.value);
    }, time: const Duration(milliseconds: 500));
    super.onInit();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  loadingFun(bool val) {
    isLoading.value = val;
  }

  int off = 0;

  initData() {
    productList.clear();
  }

  RxList<ProductModel> productList = <ProductModel>[].obs;

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    productList.clear();
  }

  Future<void> searchWithImage(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: source,
        imageQuality: 70,
        maxWidth: 1024,
        maxHeight: 1024,
      );

      if (picked == null) return;

      isDetectingImage.value = true;

      final detectedQuery = await ImageSearchService.detectItem(picked);

      if (detectedQuery.isNotEmpty) {
        searchController.text = detectedQuery;
        searchController.selection = TextSelection.fromPosition(
          TextPosition(offset: searchController.text.length),
        );
        updateSearchQuery(detectedQuery);
        fetchData(detectedQuery);
        CommonFunctions.showSuccessSnackbar('Detected: "$detectedQuery"');
      } else {
        CommonFunctions.showErrorSnackbar("Could not detect any product in this image.");
      }
    } catch (e) {
      String msg = e.toString().replaceFirst("Exception: ", "");
      CommonFunctions.showErrorSnackbar("Image search error: $msg");
    } finally {
      isDetectingImage.value = false;
    }
  }

  Future fetchData(String query) async {
    initData();
    loadingFun(true);
    var result = await productRepository.getProductOnQuery(query);

    result.fold((error) {
      CommonFunctions.showErrorSnackbar(error.message);
      loadingFun(false);
    }, (data) {
      productList.value = data;
      if (query.isEmpty) {
        productList.clear();
      }
      loadingFun(false);
    });
  }
}
