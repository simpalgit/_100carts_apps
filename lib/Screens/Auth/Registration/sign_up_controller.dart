import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carts_app/Repositories/auth_repository.dart';
import 'package:carts_app/Utils/common_functions.dart';

class SignUpController extends GetxController {
  AuthRepository authRepository = AuthRepository();

  final Rx<TextEditingController> ctlUserName = TextEditingController().obs;
  final Rx<TextEditingController> ctlMobile = TextEditingController().obs;
  final Rx<TextEditingController> ctlEmail = TextEditingController().obs;
  final Rx<TextEditingController> ctlPassword = TextEditingController().obs;
  final Rx<TextEditingController> ctlConfPassword = TextEditingController().obs;
  final Rx<TextEditingController> ctlOtp = TextEditingController().obs;
  final Rx<TextEditingController> ctlReferralCode = TextEditingController().obs;

  RxBool showHidePass = true.obs;
  RxBool showHideConfPass = true.obs;
  RxBool otpLoading = false.obs;
  RxBool isLoading = false.obs;
  RxBool showOtp = false.obs;
  RxString mobileNo = "".obs;

  RxString errorMobileText = "".obs,
      errorUserNameText = "".obs,
      errorPasswordText = "".obs,
      errorEmailText = "".obs,
      errorOTPText = "".obs,
      errorReferralCodeText = "".obs;

  initData() {
    ctlUserName.value.clear();
    ctlMobile.value.clear();
    mobileNo.value = '';
    ctlOtp.value.clear();
    ctlEmail.value.clear();
    ctlPassword.value.clear();
    ctlConfPassword.value.clear();
    ctlReferralCode.value.clear();
    showHidePass.value = true;
    showHideConfPass.value = true;
    isLoading.value = false;
    otpLoading.value = false;
    showOtp.value = false;
    errorMobileText.value = "";
    errorUserNameText.value = "";
    errorPasswordText.value = "";
    errorEmailText.value = "";
        errorReferralCodeText.value = "";
    errorOTPText.value = "";
    errorReferralCodeText.value = "";
  }

  @override
  void dispose() {
    ctlUserName.value.dispose();
    ctlMobile.value.dispose();
    ctlEmail.value.dispose();
    ctlPassword.value.dispose();
    ctlConfPassword.value.dispose();
    ctlOtp.value.dispose();
    ctlReferralCode.value.dispose();
    super.dispose();
  }

  void onChangedFun(String mobile, BuildContext context) {
    if (mobileNo.value != mobile) {
      showOtp.value = false;
      ctlOtp.value.clear();
      errorOTPText.value = '';
    }
    mobileNo.value = mobile;
    if (mobile.length != 10) {
      errorMobileText.value = "";
      showOtp.value = false;
      ctlOtp.value.clear();
    }
  }

  loadingFun(bool val) {
    isLoading.value = val;
  }

  otpLoadingFun(bool val) {
    otpLoading.value = val;
  }

  void changeShowhidePass() {
    showHidePass.value = !showHidePass.value;
  }

  void changeShowhideConfPass() {
    showHideConfPass.value = !showHideConfPass.value;
  }

  Future<void> registerUser(
    BuildContext context,
  ) async {
    if (!showOtp.value ||
        otpLoading.value ||
        !RegExp(r'^\d{4}$').hasMatch(ctlOtp.value.text)) {
      CommonFunctions.showErrorSnackbar(
          'Send OTP and enter the 4 digit code received by SMS.');
      return;
    }
    loadingFun(true);
    CommonFunctions.hideKeyboard(context);
    if (ctlPassword.value.text != ctlConfPassword.value.text) {
      CommonFunctions.showErrorSnackbar("Password does not match.");
      loadingFun(false);
    } else {
      var emailVal = ctlEmail.value.text.trim().isNotEmpty
          ? ctlEmail.value.text.trim()
          : "${ctlMobile.value.text.trim()}@100carts.com";
      Map<String, dynamic> bodyMap = {
        "name": ctlUserName.value.text.trim(),
        "email": emailVal,
        "mobile": ctlMobile.value.text.trim(),
        "password": ctlPassword.value.text,
        "otp": ctlOtp.value.text.trim()
      };
      if (ctlReferralCode.value.text.trim().isNotEmpty) {
        bodyMap["referral_code"] = ctlReferralCode.value.text.trim().toUpperCase();
      }
      var jsonBody = json.encode(bodyMap);
      var result = await authRepository.registerUser(jsonBody);

      result.fold((error) {
        CommonFunctions.showErrorSnackbar(error.message);

        loadingFun(false);
      }, (data) {
        errorUserNameText.value = "";
        errorMobileText.value = "";
        errorPasswordText.value = "";
        errorEmailText.value = "";
        if (data != null) {
          var responseJson = json.decode(data.body);

          if (data.statusCode == 400) {
            responseJson['errors'].forEach((k, v) {
              if (k == "name") {
                errorUserNameText.value = v[0];
              }
              if (k == "mobile") {
                errorMobileText.value = v[0];
              }
              if (k == "password") {
                errorPasswordText.value = v[0];
              }
              if (k == "email") {
                errorEmailText.value = v[0];
              }
              if (k == "otp") {
                errorOTPText.value = v[0];
              }
              if (k == "referral_code") {
                errorReferralCodeText.value = v[0];
              }
            });
          } else {
            if (responseJson['response'] == true) {
              CommonFunctions.showSuccessSnackbar("Login with new credentials");
              Get.back();
            } else {
              CommonFunctions.showErrorSnackbar(responseJson['msg']);
            }
          }
        }

        loadingFun(false);
      });
    }
  }

  Future<bool> getOtp(BuildContext context) async {
    if (otpLoading.value) return false;
    final requestedMobile = ctlMobile.value.text.trim();
    if (!RegExp(r'^\d{10}$').hasMatch(requestedMobile)) {
      errorMobileText.value = "Enter valid 10 digit mobile number";
      return false;
    }
    otpLoadingFun(true);

    var passedData = json.encode({
      "mobile": requestedMobile,
    });
    try {
      final result = await authRepository.sendOtp(
        passedData: passedData,
      );

      return result.fold<bool>(
        (error) {
          CommonFunctions.showErrorSnackbar(error.message);
          return false;
        },
        (data) {
          errorMobileText.value = "";
          if (ctlMobile.value.text.trim() != requestedMobile) return false;

          if (data != null) {
            var responseJson = json.decode(data.body);

            if (data.statusCode == 400) {
              if (responseJson['response'] == false) {
                responseJson['errors'].forEach((k, v) {
                  if (k == "mobile") {
                    errorMobileText.value = v[0];
                  }
                });
              }
            } else if (data.statusCode == 200 &&
                responseJson['response'] == true) {
              showOtp.value = true;
              ctlOtp.value.clear();
              errorOTPText.value = '';
              CommonFunctions.showSuccessSnackbar("Otp sent Successfully");
              return true;
            } else {
              CommonFunctions.showErrorSnackbar(responseJson['msg'] ??
                  'Unable to send OTP. Please try again.');
            }
          }

          return false;
        },
      );
    } catch (_) {
      CommonFunctions.showErrorSnackbar(
          'Unable to send OTP. Please try again.');
      return false;
    } finally {
      otpLoadingFun(false);
    }
  }
}
