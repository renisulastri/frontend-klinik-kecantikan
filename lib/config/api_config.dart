class ApiConfig {
  static const String baseUrl = 'http://172.20.10.2:8080/api/';

  // AUTH
  static const String login = '${baseUrl}auth/login';
  static const String register = '${baseUrl}auth/register';

  // PROFILE
  static const String profile = '${baseUrl}profile';
  static const String updateProfile = '${baseUrl}profile';
  static const String changePassword = '${baseUrl}profile/password';

  // TREATMENT
  static const String treatment = '${baseUrl}treatment';

  // CUSTOMER
  static const String customer = '${baseUrl}customer';

  // TERAPIS
  static const String terapis = '${baseUrl}terapis';

  // RESERVASI
  static const String reservasi = '${baseUrl}reservasi';

  // PEMBAYARAN
  static const String pembayaran = '${baseUrl}pembayaran';

  static Map<String, String> headers({String? token}) {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }
}