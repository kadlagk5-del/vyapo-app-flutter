import '../../environment_config/environment_config.dart';

class EndPoint {
  EndPoint._();

  static var appId = EnvironmentConfiguration.appId;
  static var appBaseUrl = EnvironmentConfiguration.baseUrlApi;
  static var transactionBaseUrl = EnvironmentConfiguration.transactionBaseApi;

  // use here your API endpoints
  static const String refreshTokenUrl = '/auth/api/auth/refresh-token';
  static const String sendOtpUrl = '/auth/api/auth/request-otp';
  static const String verifyOtpUrl = '/auth/api/auth/verify-otp';
  static const String loginUrl = '/auth/api/auth/login';
  static const String groupUrl = '/auth/api/clients';
  static const String getDeviceUrl = '/auth/api/clients/';
  static const String groupScreenUrl='/auth/api/clients';
  static const String saveFirebaseToken = '/auth/api/firebase-tokens';
  static const String createBusiness = '/auth/api/business/';
  static String transactionUrl =
      'http://$transactionBaseUrl/transactions_by_filter';
  static String transactionBalenceApi = 'http://$transactionBaseUrl/balance';
  static String getProfileData = "/auth/api/users/client";
  static String getProductCategories(String clientId) =>
      '/auth/api/product-category/client/$clientId/categories';
  static String getProductSubcategories(String clientId) =>
      '/auth/api/product-subcategory/client/$clientId/subcategories';
  static String getAllProducts(String clientId) =>
      '/auth/api/product/client/$clientId/get-products';

  // Merchant Registration - Business Types
  static const String getBusinessTypes = '/auth/api/business/business_types';

  static String updateUserProfilePath(
          {required String clientId, required String userId}) =>
      '/auth/api/users/client/$clientId/users/$userId';
}
