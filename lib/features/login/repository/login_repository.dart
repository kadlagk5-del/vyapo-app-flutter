import 'package:vyapo_app/utils/dependency_locator.dart';
import 'package:vyapo_app/utils/networks/end_point.dart';
import 'package:vyapo_app/utils/networks/network_service.dart';

class LoginRepository {
  LoginRepository({NetworkService? service})
      : _service = service ?? getIt<NetworkService>();

  final NetworkService _service;

  Future<Map<String, dynamic>> login(
      {required String email, required String password}) async {
    final dynamic response = await _service.postRequest(
      EndPoint.loginUrl,
      body: {
        'email': email.trim(),
        'password': password.trim(),
      },
      unauthorizedFallback: true,
    );

    if (response is Map<String, dynamic>) {
      return response;
    }
    throw Exception('Invalid login response');
  }

  Future<void> requestOtp({required String phone}) async {
    await _service.postRequest(
      EndPoint.sendOtpUrl,
      body: {
        'phone': phone.trim(),
      },
      unauthorizedFallback: true,
    );
  }

  Future<Map<String, dynamic>> verifyOtp({required String phone, required String otp}) async {
    final dynamic response = await _service.postRequest(
      EndPoint.verifyOtpUrl,
      body: {
        'phone': phone.trim(),
        'otp': otp.trim(),
      },
      unauthorizedFallback: true,
    );
    if (response is Map<String, dynamic>) {
      return response;
    }
    throw Exception('Invalid OTP verify response');
  }
}
