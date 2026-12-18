import 'api_service.dart';

class AuthService {
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    return await ApiService.login(
      email: email,
      password: password,
    );
  }

  static Future<Map<String, dynamic>> register({
    required String nama,
    required String email,
    required String password,
  }) async {
    return await ApiService.register(
      nama: nama,
      email: email,
      password: password,
    );
  }
}