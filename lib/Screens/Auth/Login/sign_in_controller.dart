import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carts_app/Repositories/auth_repository.dart';
import 'package:carts_app/Screens/BottomExplore/explore_controller.dart';
import 'package:carts_app/Screens/MainHomeScreen/Component/navigation_bar_controller.dart';
import 'package:carts_app/Screens/MainHomeScreen/main_home_screen_controller.dart';
import 'package:carts_app/Utils/common_functions.dart';
import 'package:carts_app/Utils/local_shared_preferences.dart';
import 'package:carts_app/Utils/route_names.dart';

class LoginController extends GetxController {
  AuthRepository authRepository = AuthRepository();
  RxBool isLoggingIn = false.obs;
  final Rx<TextEditingController> ctlMobile = TextEditingController().obs;
  final Rx<TextEditingController> ctlPassword = TextEditingController().obs;
  RxBool btnEnable = false.obs;
  RxBool showHidePass = true.obs;
  RxString errorMobileText = "".obs;
  RxString errorPasswordText = "".obs;

  isLogging(bool val) {
    isLoggingIn.value = val;
  }

  initData() {
    ctlMobile.value.clear();
    ctlPassword.value.clear();
    btnEnable = false.obs;
    showHidePass = true.obs;
    errorMobileText.value = "";
    errorPasswordText.value = "";
    isLoggingIn.value = false;
  }

  void checkNumberLength(int length) {
    if (length == 10) {
      btnEnable.value = true;
    } else {
      btnEnable.value = false;
    }
  }

  void changeShowhidePass() {
    showHidePass.value = !showHidePass.value;
  }

  Future<void> login(BuildContext context, String from) async {
    if (isLoggingIn.value) return;
    isLogging(true);
    CommonFunctions.hideKeyboard(context);

    try {
      final mobile = ctlMobile.value.text.trim();
      final password = ctlPassword.value.text.trim();

      if (mobile.isEmpty || mobile.length != 10) {
        CommonFunctions.showErrorSnackbar(
            "Please enter a valid 10-digit mobile number");
        isLogging(false);
        return;
      }
      if (password.isEmpty) {
        CommonFunctions.showErrorSnackbar("Please enter your password");
        isLogging(false);
        return;
      }

      var passedData = json.encode({
        "mobile": mobile,
        "password": password,
      });

      var result = await authRepository.loginUser(passedData);

      await result.fold((error) async {
        isLogging(false);
        CommonFunctions.showErrorSnackbar(error.message);
      }, (data) async {
        try {
          errorMobileText.value = "";
          errorPasswordText.value = "";

          if (data != null) {
            var responseJson = json.decode(data.body);

            if (data.statusCode == 400) {
              String errorMsg = responseJson['msg'] ??
                  responseJson['message'] ??
                  'Validation Error';
              if (responseJson['errors'] != null &&
                  responseJson['errors'] is Map) {
                (responseJson['errors'] as Map).forEach((k, v) {
                  if (k == "mobile" && v is List && v.isNotEmpty) {
                    errorMobileText.value = v[0].toString();
                    errorMsg = v[0].toString();
                  }
                  if (k == "password" && v is List && v.isNotEmpty) {
                    errorPasswordText.value = v[0].toString();
                    errorMsg = v[0].toString();
                  }
                });
              }
              CommonFunctions.showErrorSnackbar(errorMsg);
              isLogging(false);
            } else if (data.statusCode == 200) {
              if (responseJson['response'] == "true" ||
                  responseJson['response'] == true) {
                int passed = 0;
                log('Token : ${responseJson['access_token']}');
                await LocalPreferences().setLoginBool(true);
                await LocalPreferences()
                    .setAuthToken(responseJson['access_token']);
                CommonFunctions.showSuccessSnackbar("Login Successful.");
                final homeController = BottomNavigiationController();
                HomeScreenController mainHomeController = Get.find();

                if (from == "BottomProfile") {
                  passed = 4;
                } else if (from == "WalletScreen") {
                  passed = 3;
                } else {
                  passed = 0;
                }
                homeController.navListener.sink.add(passed);
                mainHomeController.getProfile();
                final HomeScreenController mainHomecontroller = Get.find();
                final ExploreController exploreController = Get.find();

                await mainHomecontroller.getHomeData("72.8397", "19.3919");
                exploreController.getParentCategory();
                mainHomeController.onChangeIndex(passed);
                Get.offAllNamed(RouteName.mainHomeScreen,
                    arguments: {"initPage": passed});
                if (from == RouteName.walletScreen || from.startsWith('/')) {
                  Get.toNamed(from);
                } else if (from == "Cart") {
                  Get.toNamed(RouteName.cartScreen);
                } else if (from == "WishList") {
                  Get.toNamed(RouteName.wishListScreen);
                } else if (from == "OrderList") {
                  Get.toNamed(RouteName.orderListScreen);
                }
              } else {
                CommonFunctions.showErrorSnackbar(
                    responseJson['msg'] ?? "Invalid Password");
              }
              isLogging(false);
            } else {
              CommonFunctions.showErrorSnackbar(
                  responseJson['msg'] ?? "Login failed (${data.statusCode})");
              isLogging(false);
            }
          } else {
            CommonFunctions.showErrorSnackbar(
                "Unable to login. Please try again.");
            isLogging(false);
          }
        } catch (e) {
          debugPrint("Error parsing login response: $e");
          CommonFunctions.showErrorSnackbar("Error processing login response");
          isLogging(false);
        }
      });
    } catch (e) {
      debugPrint("Login exception: $e");
      CommonFunctions.showErrorSnackbar(
          "An unexpected error occurred during login");
      isLogging(false);
    }
  }

  @override
  void dispose() {
    ctlMobile.value.dispose();
    ctlPassword.value.dispose();
    super.dispose();
  }
}
