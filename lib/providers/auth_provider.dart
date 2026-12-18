import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;
  String? token;
  String? errorMessage;

  bool get isLoggedIn => token != null && token!.isNotEmpty;

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await AuthService.login(
        email: email,
        password: password,
      );

      token = result['token']?.toString();

      if (token == null && result['data'] is Map) {
        token = result['data']['token']?.toString();
      }

      if (token == null || token!.isEmpty) {
        throw Exception('Token login tidak ditemukan');
      }

      return true;
    } catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void logout() {
    token = null;
    errorMessage = null;
    notifyListeners();
  }
}