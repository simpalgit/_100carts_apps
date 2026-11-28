import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:carts_app/Utils/app_network_api_services.dart';
import 'package:carts_app/Utils/common_functions.dart';
import 'package:carts_app/Utils/remote_urls.dart';

class WalletController extends GetxController {
  var isLoading = false.obs;
  var isWithdrawLoading = false.obs;
  var balance = 0.0.obs;
  var pendingBalance = 0.0.obs;
  var cashbacks = <dynamic>[].obs;
  var referralCode = "".obs;
  var referralAmount = 0.0.obs;
  var referralCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchWalletData();
  }

  Future<void> fetchWalletData() async {
    isLoading.value = true;
    try {
      final response = await NetworkAPIService().getGetApiResponse(RemoteUrl.getWallet);
      if (response is Map) {
        if (response['response'] == true || response['response'] == 'true') {
          final data = response['data'] ?? {};
          balance.value = double.tryParse(data['balance']?.toString() ?? '0') ?? 0.0;
          pendingBalance.value = double.tryParse(data['pending_balance']?.toString() ?? '0') ?? 0.0;
          cashbacks.value = data['cashbacks'] ?? [];
          referralCode.value = data['referral_code']?.toString() ?? '';
          referralAmount.value = double.tryParse(data['referral_amount']?.toString() ?? '0') ?? 0.0;
          referralCount.value = _referralCount(data);
        } else {
          CommonFunctions.showErrorSnackbar(response['msg'] ?? 'Failed to load wallet data');
        }
      } else if (response is http.Response) {
        final data = jsonDecode(response.body);
        if (data is Map && (data['response'] == true || data['response'] == 'true')) {
          final resData = data['data'] ?? {};
          balance.value = double.tryParse(resData['balance']?.toString() ?? '0') ?? 0.0;
          pendingBalance.value = double.tryParse(resData['pending_balance']?.toString() ?? '0') ?? 0.0;
          cashbacks.value = resData['cashbacks'] ?? [];
          referralCode.value = resData['referral_code']?.toString() ?? '';
          referralAmount.value = double.tryParse(resData['referral_amount']?.toString() ?? '0') ?? 0.0;
          referralCount.value = _referralCount(resData);
        } else {
          CommonFunctions.showErrorSnackbar(data['msg'] ?? 'Failed to load wallet data');
        }
      }

      // Fallback if referral code was not in response
      if (referralCode.value.isEmpty) {
        try {
          final profile = await CommonFunctions().getProfileData();
          if (profile.referralCode != null && profile.referralCode!.isNotEmpty) {
            referralCode.value = profile.referralCode!;
          }
        } catch (_) {}
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to retrieve wallet balance: $e');
    } finally {
      isLoading.value = false;
    }
  }

  int _referralCount(dynamic data) {
    final fromApi = int.tryParse(data['referral_count']?.toString() ?? '');
    if (fromApi != null) return fromApi;
    final list = data['cashbacks'];
    if (list is! List) return 0;
    return list.where((item) {
      final description = item is Map ? item['description']?.toString().toLowerCase() ?? '' : '';
      return description.contains('referral');
    }).length;
  }

  Future<bool> withdrawAmount(double amount, String paymentMethod, String accountDetails) async {
    isWithdrawLoading.value = true;
    try {
      final response = await NetworkAPIService().getPostApiResponse(
        RemoteUrl.requestWithdraw,
        jsonEncode({
          'amount': amount,
          'payment_method': paymentMethod,
          'account_details': accountDetails,
        }),
      );

      if (response is Map<String, dynamic>) {
        if (response['response'] == true) {
          Get.snackbar(
            'Success',
            response['msg'] ?? 'Withdrawal requested successfully',
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
          await fetchWalletData();
          return true;
        } else {
          Get.snackbar(
            'Error',
            response['msg'] ?? 'Withdrawal failed',
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
          return false;
        }
      } else if (response is http.Response) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        if (data['response'] == true) {
          Get.snackbar(
            'Success',
            data['msg'] ?? 'Withdrawal requested successfully',
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
          await fetchWalletData();
          return true;
        } else {
          Get.snackbar(
            'Error',
            data['msg'] ?? 'Withdrawal failed',
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
          return false;
        }
      }
      return false;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Withdrawal request error: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    } finally {
      isWithdrawLoading.value = false;
    }
  }
}
