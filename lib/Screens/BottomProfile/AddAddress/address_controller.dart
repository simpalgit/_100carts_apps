import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:carts_app/Models/user_address_model.dart';
import 'package:carts_app/Repositories/product_repository.dart';
import 'package:carts_app/Utils/app_network_api_services.dart';
import 'package:carts_app/Utils/common_functions.dart';
import 'package:carts_app/Utils/remote_urls.dart';

class AddressController extends GetxController {
  final ProductRepository productRepository = ProductRepository();
  final NetworkAPIService apiService = NetworkAPIService();

  RxBool isLoading = true.obs;

  loadingFun(bool val) {
    isLoading.value = val;
  }

  RxBool isaveAddressLoad = false.obs;

  adddressSaveloadingFun(bool val) {
    isaveAddressLoad.value = val;
  }

  RxList<UserAddressModel> userAddressList = <UserAddressModel>[].obs;

  final Rx<TextEditingController> ctlFirstName = TextEditingController().obs;
  final Rx<TextEditingController> ctlLastName = TextEditingController().obs;
  final Rx<TextEditingController> ctlMobile = TextEditingController().obs;
  final Rx<TextEditingController> ctlEmail = TextEditingController().obs;
  final Rx<TextEditingController> ctlAddress = TextEditingController().obs;
  final Rx<TextEditingController> ctlLocality = TextEditingController().obs;
  final Rx<TextEditingController> ctlPostCode = TextEditingController().obs;

  RxString errorMobileText = "".obs,
      errorNameText = "".obs,
      errorLastNameText = "".obs,
      errorEmailText = "".obs,
      errorAddressText = "".obs,
      errorLocalityText = "".obs,
      errorPostCodeText = "".obs;

  initData() {
    isaveAddressLoad.value = false;
    isLoading.value = true;

    ctlFirstName.value.clear();
    ctlLastName.value.clear();
    ctlMobile.value.clear();
    ctlEmail.value.clear();
    ctlAddress.value.clear();
    ctlLocality.value.clear();
    ctlPostCode.value.clear();
    userAddressList.clear();
  }

  @override
  void dispose() {
    ctlFirstName.value.dispose();
    ctlLastName.value.dispose();
    ctlMobile.value.dispose();
    ctlEmail.value.dispose();
    ctlAddress.value.dispose();
    ctlLocality.value.dispose();
    ctlPostCode.value.dispose();
    super.dispose();
  }

  void _clearFieldErrors() {
    errorMobileText.value = "";
    errorNameText.value = "";
    errorLastNameText.value = "";
    errorEmailText.value = "";
    errorAddressText.value = "";
    errorLocalityText.value = "";
    errorPostCodeText.value = "";
  }

  void _applyFieldErrors(dynamic errors) {
    if (errors is! Map) return;
    errors.forEach((k, v) {
      final message = v is List && v.isNotEmpty ? v.first.toString() : "$v";
      if (k == "first_name") errorNameText.value = message;
      if (k == "last_name") errorLastNameText.value = message;
      if (k == "email") errorEmailText.value = message;
      if (k == "mobile") errorMobileText.value = message;
      if (k == "address") errorAddressText.value = message;
      if (k == "locality") errorLocalityText.value = message;
      if (k == "postcode") errorPostCodeText.value = message;
    });
  }

  Future getSavedAddress(String from) async {
    if (from == "clear") {
      initData();
    }
    loadingFun(true);
    try {
      final result = await productRepository.getSavedAddress();
      result.fold((error) {
        CommonFunctions.showErrorSnackbar(error.message);
      }, (data) {
        userAddressList.assignAll(data);
        if (from.isEmpty) {
          EasyLoading.dismiss();
        }
      });
    } catch (e) {
      CommonFunctions.showErrorSnackbar("Saved addresses could not be loaded.");
    } finally {
      loadingFun(false);
    }
  }

  Future saveAddress() async {
    adddressSaveloadingFun(true);
    _clearFieldErrors();

    final passedBody = json.encode({
      "first_name": ctlFirstName.value.text.trim(),
      "last_name": ctlLastName.value.text.trim(),
      "email": ctlEmail.value.text.trim(),
      "mobile": ctlMobile.value.text.trim(),
      "address": ctlAddress.value.text.trim(),
      "locality": ctlLocality.value.text.trim(),
      "postcode": ctlPostCode.value.text.trim(),
    });

    try {
      final data =
          await apiService.getPostApiResponse(RemoteUrl.addUserSavedAddress, passedBody);

      if (data is! http.Response) {
        CommonFunctions.showErrorSnackbar("Address could not be saved.");
        return;
      }

      final responseJson = json.decode(data.body);

      if (data.statusCode == 400) {
        _applyFieldErrors(responseJson['errors']);
        CommonFunctions.showErrorSnackbar(
          responseJson['msg']?.toString() ?? "Please check the address fields.",
        );
      } else if (data.statusCode == 200 && responseJson['response'] == true) {
        CommonFunctions.showSuccessSnackbar("Address Saved.");
        ctlFirstName.value.clear();
        ctlLastName.value.clear();
        ctlMobile.value.clear();
        ctlEmail.value.clear();
        ctlAddress.value.clear();
        ctlLocality.value.clear();
        ctlPostCode.value.clear();
        await getSavedAddress("refresh");
      } else {
        CommonFunctions.showErrorSnackbar(
          responseJson['msg']?.toString() ?? "Address could not be saved.",
        );
      }
    } catch (e) {
      CommonFunctions.showErrorSnackbar("Address could not be saved. Please try again.");
    } finally {
      adddressSaveloadingFun(false);
    }
  }

  Future deleteSavedAddress(BuildContext context, String id) async {
    await EasyLoading.show(
      status: 'Deleting saved Address',
      maskType: EasyLoadingMaskType.black,
    );

    try {
      await apiService.getDeleteApiResponse(
        "${RemoteUrl.deleteUserSavedAddress}/$id",
      );
      await getSavedAddress("");
    } catch (e) {
      EasyLoading.dismiss();
      CommonFunctions.showErrorSnackbar("Address could not be deleted.");
    }
  }
}
