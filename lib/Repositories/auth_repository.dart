import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:carts_app/Utils/remote_urls.dart';
import 'package:carts_app/Models/state_city_model.dart';
import 'package:carts_app/Utils/app_failure.dart';

class AuthRepository {
  final http.Client _client;

  AuthRepository({http.Client? client}) : _client = client ?? http.Client();

  Future<Either<Failure, dynamic>> _post(String url, String body) async {
    try {
      final response = await _client
          .post(Uri.parse(url),
              headers: {
                'Content-Type': 'application/json',
                'Accept': 'application/json'
              },
              body: body)
          .timeout(const Duration(seconds: 30));
      return Right(response);
    } catch (e) {
      debugPrint("AuthRepository _post error on $url: $e");
      return const Left(
          ServerFailure('Unable to connect. Please try again.', 0));
    }
  }

  Future<Either<Failure, dynamic>> loginUser(dynamic data, [String? password]) async {
    String body;
    if (password != null) {
      body = json.encode({
        "mobile": data.toString().trim(),
        "password": password.trim(),
      });
    } else if (data is String) {
      body = data;
    } else {
      body = json.encode(data);
    }
    return _post(RemoteUrl.loginUser, body);
  }

  Future<Either<Failure, dynamic>> registerUser(dynamic data) async {
    String body = data is String ? data : json.encode(data);
    return _post(RemoteUrl.registerUser, body);
  }

  Future<Either<Failure, dynamic>> sendOTP(String mobile) async {
    final body = json.encode({
      "mobile": mobile.trim(),
    });
    return _post(RemoteUrl.sendForgetOTP, body);
  }

  Future<Either<Failure, dynamic>> sendOtp({required String passedData}) async {
    return _post(RemoteUrl.registerSendOTP, passedData);
  }

  Future<Either<Failure, dynamic>> forgetPassword(dynamic data) async {
    String body = data is String ? data : json.encode(data);
    return _post(RemoteUrl.changePassword, body);
  }

  Future<Either<Failure, dynamic>> changePassword(dynamic data) async {
    String body = data is String ? data : json.encode(data);
    return _post(RemoteUrl.changePassword, body);
  }

  Future<Either<Failure, dynamic>> getSavedAddress() async {
    return Right([]);
  }

  Future<Either<Failure, dynamic>> saveAddress(dynamic data) async {
    return Right(http.Response('{"response": true}', 200));
  }

  Future<Either<Failure, dynamic>> deleteAddress(String id) async {
    return Right(http.Response('{"response": true}', 200));
  }

  Future<Either<Failure, dynamic>> sendDeleteOtp() async {
    return Right(http.Response('{"response": true}', 200));
  }

  Future<Either<Failure, dynamic>> deleteAccount(dynamic data) async {
    return Right(http.Response('{"response": true}', 200));
  }

  Future<Either<Failure, List<StatesModel>>> getStates() async {
    await Future.delayed(const Duration(seconds: 1));
    final mockStates = [
      StatesModel(id: 1, name: "State 1"),
      StatesModel(id: 2, name: "State 2"),
      StatesModel(id: 3, name: "State 3"),
    ];
    return Right(mockStates);
  }

  Future<Either<Failure, List<DistrictModel>>> getDistrict(
      {required int stateId}) async {
    await Future.delayed(const Duration(seconds: 1));
    final mockDistricts = [
      DistrictModel(id: 1, stateId: stateId, name: "District 1"),
      DistrictModel(id: 2, stateId: stateId, name: "District 2"),
      DistrictModel(id: 3, stateId: stateId, name: "District 3"),
    ];
    return Right(mockDistricts);
  }

  Future<Either<Failure, List<CityModel>>> getCity(
      {required int districtId}) async {
    await Future.delayed(const Duration(seconds: 1));
    final mockCities = [
      CityModel(id: 1, stateId: 1, districtId: districtId, name: "City 1"),
      CityModel(id: 2, stateId: 1, districtId: districtId, name: "City 2"),
      CityModel(id: 3, stateId: 1, districtId: districtId, name: "City 3"),
    ];
    return Right(mockCities);
  }
}
