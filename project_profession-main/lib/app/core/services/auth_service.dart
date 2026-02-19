import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:project_profession/app/config/api.dart';
import 'package:project_profession/app/config/string_endpoint.dart';

/// خدمة المصادقة - تتعامل مع جميع طلبات API المتعلقة بالتسجيل/الدخول
class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final Api _api = Api();
  final GetStorage _box = GetStorage();

  /// تسجيل مستخدم جديد
  /// [fullName] الاسم الكامل
  /// [email] البريد الإلكتروني
  /// [password] كلمة المرور
  /// [passwordConfirmation] تأكيد كلمة المرور
  /// [userType] نوع المستخدم (0=عميل, 1=مقدم خدمة, 2=تاجر)
  Future<Map<String, dynamic>> register({
    required String fullName,
    required String email,
    required String password,
    required String passwordConfirmation,
    int userType = 0,
    String? phone,
    int? locationId,
  }) async {
    try {
      final response = await _api.dio.post(
        EndPoint.REGISTER,
        data: {
          'full_name': fullName,
          'email': email,
          'password': password,
          'password_confirmation': passwordConfirmation,
          'user_type': userType,
          if (phone != null) 'phone': phone,
          if (locationId != null) 'location_id': locationId,
        },
      );

      if (response.statusCode == 201 && response.data['status'] == true) {
        // حفظ بيانات المستخدم والتوكن
        await _saveAuthData(response.data['data']);
        return {'success': true, 'data': response.data['data']};
      }

      return {
        'success': false,
        'message': response.data['message'] ?? 'فشل في إنشاء الحساب',
      };
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'حدث خطأ غير متوقع: $e'};
    }
  }

  /// تسجيل الدخول
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _api.dio.post(
        EndPoint.LOGIN,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200 && response.data['status'] == true) {
        // حفظ بيانات المستخدم والتوكن
        await _saveAuthData(response.data['data']);
        return {'success': true, 'data': response.data['data']};
      }

      return {
        'success': false,
        'message': response.data['message'] ?? 'فشل في تسجيل الدخول',
      };
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'حدث خطأ غير متوقع: $e'};
    }
  }

  /// تسجيل الخروج
  Future<Map<String, dynamic>> logout() async {
    try {
      await _api.dio.post(EndPoint.LOGOUT);
      await _clearAuthData();
      return {'success': true, 'message': 'تم تسجيل الخروج بنجاح'};
    } on DioException {
      // حتى لو فشل الطلب، نمسح البيانات المحلية
      await _clearAuthData();
      return {'success': true, 'message': 'تم تسجيل الخروج'};
    }
  }

  /// جلب بيانات المستخدم الحالي
  Future<Map<String, dynamic>> getUserProfile() async {
    try {
      final response = await _api.dio.get(EndPoint.USER_PROFILE);

      if (response.statusCode == 200 && response.data['status'] == true) {
        return {'success': true, 'data': response.data['data']};
      }

      return {
        'success': false,
        'message': response.data['message'] ?? 'فشل في جلب البيانات',
      };
    } on DioException catch (e) {
      return _handleDioError(e);
    }
  }

  /// تحديث بيانات المستخدم
  Future<Map<String, dynamic>> updateProfile({
    String? fullName,
    String? phone,
    int? locationId,
    String? addressDescription,
  }) async {
    try {
      final data = <String, dynamic>{};
      if (fullName != null) data['full_name'] = fullName;
      if (phone != null) data['phone'] = phone;
      if (locationId != null) data['location_id'] = locationId;
      if (addressDescription != null) {
        data['address_description'] = addressDescription;
      }

      final response = await _api.dio.put(EndPoint.USER_UPDATE, data: data);

      if (response.statusCode == 200 && response.data['status'] == true) {
        // تحديث البيانات المحلية
        final userData = response.data['data'];
        _box.write('userName', userData['full_name']);
        _box.write('userPhone', userData['phone']);

        return {'success': true, 'data': userData};
      }

      return {
        'success': false,
        'message': response.data['message'] ?? 'فشل في تحديث البيانات',
      };
    } on DioException catch (e) {
      return _handleDioError(e);
    }
  }

  /// تغيير كلمة المرور
  Future<Map<String, dynamic>> changePassword({
    required String currentPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  }) async {
    try {
      final response = await _api.dio.put(
        EndPoint.CHANGE_PASSWORD,
        data: {
          'current_password': currentPassword,
          'new_password': newPassword,
          'new_password_confirmation': newPasswordConfirmation,
        },
      );

      if (response.statusCode == 200 && response.data['status'] == true) {
        return {'success': true, 'message': 'تم تغيير كلمة المرور بنجاح'};
      }

      return {
        'success': false,
        'message': response.data['message'] ?? 'فشل في تغيير كلمة المرور',
      };
    } on DioException catch (e) {
      return _handleDioError(e);
    }
  }

  /// جلب قائمة المواقع
  Future<Map<String, dynamic>> getLocations() async {
    try {
      final response = await _api.dio.get(EndPoint.LOCATIONS);

      if (response.statusCode == 200 && response.data['status'] == true) {
        return {'success': true, 'data': response.data['data']};
      }

      return {
        'success': false,
        'message': response.data['message'] ?? 'فشل في جلب المواقع',
      };
    } on DioException catch (e) {
      return _handleDioError(e);
    }
  }

  // ─── الدوال المساعدة ───

  /// هل المستخدم مسجل دخول؟
  bool get isLoggedIn => _box.read('isLoggedIn') ?? false;

  /// الحصول على التوكن
  String? get token => _box.read('jwtToken');

  /// الحصول على نوع المستخدم
  String get userType => _box.read('userType') ?? 'customer';

  /// الحصول على اسم المستخدم
  String? get userName => _box.read('userName');

  /// هل أكمل المستخدم بياناته الشخصية؟
  bool get profileCompleted => _box.read('profileCompleted') ?? false;

  /// تحديد أن المستخدم أكمل بياناته
  Future<void> setProfileCompleted() async {
    await _box.write('profileCompleted', true);
  }

  /// حفظ بيانات المصادقة
  Future<void> _saveAuthData(Map<String, dynamic> data) async {
    final user = data['user'];
    final token = data['token'];

    await _box.write('jwtToken', token);
    await _box.write('isLoggedIn', true);
    await _box.write('userId', user['user_id']);
    await _box.write('userName', user['full_name']);
    await _box.write('userEmail', user['email']);
    await _box.write('userPhone', user['phone']);

    // تحديد نوع المستخدم
    final int type = user['user_type'] ?? 0;
    String userTypeStr;
    switch (type) {
      case 1:
        userTypeStr = 'provider';
        break;
      case 2:
        userTypeStr = 'vendor';
        break;
      case 9:
        userTypeStr = 'admin';
        break;
      default:
        userTypeStr = 'customer';
    }
    await _box.write('userType', userTypeStr);
    await _box.write('userTypeInt', type);
  }

  /// مسح بيانات المصادقة
  Future<void> _clearAuthData() async {
    await _box.remove('jwtToken');
    await _box.write('isLoggedIn', false);
    await _box.remove('userId');
    await _box.remove('userName');
    await _box.remove('userEmail');
    await _box.remove('userPhone');
    await _box.remove('userType');
    await _box.remove('userTypeInt');
    await _box.remove('profileCompleted');
  }

  /// معالجة أخطاء Dio
  Map<String, dynamic> _handleDioError(DioException e) {
    if (e.response != null) {
      final data = e.response?.data;
      if (data is Map<String, dynamic>) {
        return {
          'success': false,
          'message': data['message'] ?? 'حدث خطأ في الخادم',
          'errors': data['errors'],
        };
      }
    }

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return {'success': false, 'message': 'انتهت مهلة الاتصال'};
      case DioExceptionType.connectionError:
        return {'success': false, 'message': 'لا يوجد اتصال بالخادم'};
      default:
        return {'success': false, 'message': 'حدث خطأ غير متوقع'};
    }
  }
}
