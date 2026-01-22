/// API endpoints configuration
class ApiConstants {
  static const String baseUrl = 'https://api.example.com';

  // Auth endpoints
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh-token';
  static const String register = '/auth/register';

  // User endpoints
  static const String getProfile = '/user/profile';
  static const String updateProfile = '/user/profile';
  static const String changePassword = '/user/change-password';

  // Order endpoints
  static const String getOrders = '/orders';
  static const String getOrderDetail = '/orders/{id}';
  static const String createOrder = '/orders';
  static const String cancelOrder = '/orders/{id}/cancel';

  // Loyalty endpoints
  static const String getLoyalties = '/loyalty';
  static const String createLoyalty = '/loyalty';
  static const String getLoyaltyDetail = '/loyalty/{id}';

  // QR endpoints
  static const String getQRCodes = '/qr';
  static const String createQRCode = '/qr';
  static const String getQRTemplates = '/qr/templates';
}
