import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carts_app/Repositories/auth_repository.dart';
import 'package:carts_app/Utils/common_functions.dart';

class ForgotPasswordController extends GetxController {
  AuthRepository authRepository = AuthRepository();
  RxBool showOTPField = false.obs;
  RxBool otpLoading = false.obs;
  RxBool isLoading = false.obs;

  final Rx<TextEditingController> textOTPController =
      TextEditingController().obs;

  final Rx<TextEditingController> textMobileController =
      TextEditingController().obs;

  final Rx<TextEditingController> ctlPassword = TextEditingController().obs;

  final Rx<TextEditingController> ctlConfPassword = TextEditingController().obs;

  RxString errorMobileText = ''.obs;

  loadingFun(bool val) {
    isLoading.value = val;
  }

  initData() {
    showOTPField.value = false;
    otpLoading.value = false;
    textOTPController.value.clear();
    textMobileController.value.clear();
    ctlPassword.value.clear();
    ctlConfPassword.value.clear();
    errorMobileText.value = "";
    isLoading.value = false;
  }

  otpLoadingFun(bool val) {
    otpLoading.value = val;
  }

  Future showOtpFieldFun(BuildContext context, bool val) async {
    if (!val) {
      textOTPController.value.clear();
      showOTPField.value = false;
    } else {
      await getOtp(context);
    }
  }

  Future<void> getOtp(
    BuildContext context,
  ) async {
    final mobile = textMobileController.value.text.trim();
    if (mobile.length != 10) {
      return;
    }
    if (otpLoading.value) return;

    otpLoadingFun(true);
    try {
      final result = await authRepository.sendOTP(mobile);

      result.fold(
        (error) {
          CommonFunctions.showErrorSnackbar(error.message);
          otpLoadingFun(false);
        },
        (data) {
          try {
            var responseJson = json.decode(data.body);

            if (responseJson['response'] == true ||
                responseJson['response'] == 'true') {
              errorMobileText.value = "";
              CommonFunctions.showSuccessSnackbar(
                  responseJson['msg'] ?? "OTP sent successfully");
              showOTPField.value = true;
            } else {
              String errorMsg = responseJson['msg'] ?? "Unable to send OTP";
              if (responseJson["errors"] != null &&
                  responseJson["errors"] is Map) {
                (responseJson["errors"] as Map).forEach((k, v) {
                  if (k == "mobile" && v is List && v.isNotEmpty) {
                    errorMobileText.value = v[0].toString();
                    errorMsg = v[0].toString();
                  }
                });
              }
              showOTPField.value = false;
              CommonFunctions.showErrorSnackbar(errorMsg);
            }
          } catch (e) {
            CommonFunctions.showErrorSnackbar("Error processing response");
          } finally {
            otpLoadingFun(false);
          }
        },
      );
    } catch (e) {
      debugPrint("getOtp error: $e");
      CommonFunctions.showErrorSnackbar("Unable to send OTP. Please try again.");
      otpLoadingFun(false);
    }
  }

  Future<void> forgotPassword(BuildContext context) async {
    loadingFun(true);
    CommonFunctions.hideKeyboard(context);
    try {
      if (ctlPassword.value.text != ctlConfPassword.value.text) {
        CommonFunctions.showErrorSnackbar("Password does not match.");
        loadingFun(false);
        return;
      }
      var jsonBody = json.encode({
        "mobile": textMobileController.value.text.trim(),
        "otp": textOTPController.value.text.trim(),
        "password": ctlPassword.value.text.trim(),
      });
      var result = await authRepository.forgetPassword(
        jsonBody,
      );

      result.fold((error) {
        CommonFunctions.showErrorSnackbar(error.message);
        loadingFun(false);
      }, (data) {
        if (data != null) {
          try {
            var responseJson = json.decode(data.body);

            if (responseJson['response'] == true ||
                responseJson['response'] == 'true') {
              Get.back();
              CommonFunctions.showSuccessSnackbar(
                  "Changed Password successfully.");
            } else {
              CommonFunctions.showErrorSnackbar(
                  responseJson["msg"] ?? "Unable to change password");
            }
          } catch (e) {
            CommonFunctions.showErrorSnackbar("Error processing response");
          }
        } else {
          CommonFunctions.showErrorSnackbar("Unable to change password");
        }

        loadingFun(false);
      });
    } catch (e) {
      debugPrint("forgotPassword error: $e");
      CommonFunctions.showErrorSnackbar("Something went wrong.");
      loadingFun(false);
    }
  }

  @override
  void dispose() {
    textOTPController.value.dispose();
    textMobileController.value.dispose();
    ctlPassword.value.dispose();
    ctlConfPassword.value.dispose();
    super.dispose();
  }
}
