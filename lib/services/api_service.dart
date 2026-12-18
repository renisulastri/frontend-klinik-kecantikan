import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';

class ApiService {
  static const Duration _timeout = Duration(seconds: 15);

  // =========================
  // REGISTER
  // =========================
  static Future<Map<String, dynamic>> register({
    required String nama,
    required String email,
    required String password,
  }) async {
    final response = await http
        .post(
          Uri.parse(ApiConfig.register),
          headers: ApiConfig.headers(),
          body: jsonEncode({
            'nama': nama,
            'email': email,
            'password': password,
          }),
        )
        .timeout(_timeout);

    return _handleResponse(response);
  }

  // =========================
  // LOGIN
  // =========================
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http
        .post(
          Uri.parse(ApiConfig.login),
          headers: ApiConfig.headers(),
          body: jsonEncode({
            'email': email,
            'password': password,
          }),
        )
        .timeout(_timeout);

    return _handleResponse(response);
  }

  // =========================
  // GET PROFILE
  // =========================
  static Future<Map<String, dynamic>> getProfile(String token) async {
    final response = await http
        .get(
          Uri.parse(ApiConfig.profile),
          headers: ApiConfig.headers(token: token),
        )
        .timeout(_timeout);

    return _handleResponse(response);
  }

  // =========================
  // UPDATE PROFILE
  // =========================
  static Future<Map<String, dynamic>> updateProfile({
    required String token,
    required Map<String, dynamic> data,
  }) async {
    final response = await http
        .put(
          Uri.parse(ApiConfig.updateProfile),
          headers: ApiConfig.headers(token: token),
          body: jsonEncode(data),
        )
        .timeout(_timeout);

    return _handleResponse(response);
  }

  // =========================
  // CHANGE PASSWORD
  // =========================
  static Future<Map<String, dynamic>> changePassword({
    required String token,
    required String passwordLama,
    required String passwordBaru,
  }) async {
    final response = await http
        .put(
          Uri.parse(ApiConfig.changePassword),
          headers: ApiConfig.headers(token: token),
          body: jsonEncode({
            'password_lama': passwordLama,
            'password_baru': passwordBaru,
          }),
        )
        .timeout(_timeout);

    return _handleResponse(response);
  }

  // =========================
  // GET TREATMENT
  // =========================
  static Future<Map<String, dynamic>> getTreatment(String token) async {
    final response = await http
        .get(
          Uri.parse(ApiConfig.treatment),
          headers: ApiConfig.headers(token: token),
        )
        .timeout(_timeout);

    return _handleResponse(response);
  }

  // =========================
  // GET CUSTOMER
  // =========================
  static Future<Map<String, dynamic>> getCustomer(String token) async {
    final response = await http
        .get(
          Uri.parse(ApiConfig.customer),
          headers: ApiConfig.headers(token: token),
        )
        .timeout(_timeout);

    return _handleResponse(response);
  }

  // =========================
  // GET TERAPIS
  // =========================
  static Future<Map<String, dynamic>> getTerapis(String token) async {
    final response = await http
        .get(
          Uri.parse(ApiConfig.terapis),
          headers: ApiConfig.headers(token: token),
        )
        .timeout(_timeout);

    return _handleResponse(response);
  }

  // =========================
  // GET RESERVASI
  // =========================
  static Future<Map<String, dynamic>> getReservasi(String token) async {
    final response = await http
        .get(
          Uri.parse(ApiConfig.reservasi),
          headers: ApiConfig.headers(token: token),
        )
        .timeout(_timeout);

    return _handleResponse(response);
  }

  // =========================
  // GET PEMBAYARAN
  // =========================
  static Future<Map<String, dynamic>> getPembayaran(String token) async {
    final response = await http
        .get(
          Uri.parse(ApiConfig.pembayaran),
          headers: ApiConfig.headers(token: token),
        )
        .timeout(_timeout);

    return _handleResponse(response);
  }

  // =========================
  // RESPONSE HANDLER
  // =========================
  static Map<String, dynamic> _handleResponse(http.Response response) {
    dynamic decoded;

    try {
      decoded = response.body.isEmpty ? null : jsonDecode(response.body);
    } catch (_) {
      throw Exception(
        'Respons server bukan JSON (status ${response.statusCode}). '
        'Periksa URL endpoint.',
      );
    }

    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (decoded is Map<String, dynamic>) return decoded;
      return {'data': decoded};
    }

    String message = 'Terjadi kesalahan pada server (${response.statusCode})';

    if (decoded is Map<String, dynamic>) {
      final error = decoded['error'];
      message = decoded['message']?.toString() ??
          (error is Map ? error['message']?.toString() : error?.toString()) ??
          message;
    }

    throw Exception(message);
  }
}