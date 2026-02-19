class EndPoint {
  EndPoint._();

  // MARK: - Base URL
  static const String API_BASE_URL = 'http://192.168.8.46:8000/api';

  // MARK: - User Authentication Endpoints
  static const String REGISTER = '/register';
  static const String LOGIN = '/login';
  static const String LOGOUT = '/logout';
  static const String USER_PROFILE = '/user';
  static const String USER_UPDATE = '/user/update';
  static const String CHANGE_PASSWORD = '/user/change-password';
  static const String LOCATIONS = '/locations';

  // MARK: - Admin Authentication Endpoints
  static const String AUTH_LOGIN = '/admin/login';
  static const String AUTH_VERIFY_CODE = '/admin/auth/verify-otp';

  // MARK: - Vendor Endpoints
  static const String VENDOR_STORE = '/vendor/store';
  static const String VENDOR_PRODUCTS = '/vendor/products';
  static const String VENDOR_ORDERS = '/vendor/orders';
  static const String VENDOR_STATS = '/vendor/stats';
}
