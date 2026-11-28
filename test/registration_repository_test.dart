import 'dart:convert';

import 'package:carts_app/Repositories/auth_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('OTP request posts mobile to the real endpoint and preserves failures', () async {
    final repository = AuthRepository(client: MockClient((request) async {
      expect(request.method, 'POST');
      expect(request.url.path, '/api/sendOTP');
      expect(jsonDecode(request.body), {'mobile': '9876543210'});
      return http.Response('{"response":false,"msg":"SMS unavailable"}', 503);
    }));
    final result = await repository.sendOtp(passedData: '{"mobile":"9876543210"}');
    result.fold((error) => fail('${error.message}'), (response) {
      expect(response.statusCode, 503);
      expect(jsonDecode(response.body)['response'], false);
    });
  });

  test('registration sends manually entered OTP to the users registration endpoint', () async {
    final repository = AuthRepository(client: MockClient((request) async {
      expect(request.url.path, '/api/register');
      expect(jsonDecode(request.body)['otp'], '4321');
      return http.Response('{"response":true}', 200);
    }));
    final result = await repository.registerUser('{"mobile":"9876543210","otp":"4321"}');
    result.fold((error) => fail('${error.message}'), (response) {
      expect(response.statusCode, 200);
    });
  });

  test('network failure returns a retryable error', () async {
    final repository = AuthRepository(client: MockClient((request) async {
      throw http.ClientException('offline');
    }));
    final result = await repository.sendOtp(passedData: '{"mobile":"9876543210"}');
    expect(result.isLeft(), true);
  });
}
