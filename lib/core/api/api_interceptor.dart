import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // ═══════════════════════════════════════════════════════════
    // 🔐 TOKEN: لو عندك توكن، ضيفه هنا
    // ═══════════════════════════════════════════════════════════
    // final token = SharedPreferencesHelper.getToken();
    // if (token != null) {
    //   options.headers['Authorization'] = 'Bearer $token';
    // }

    // ═══════════════════════════════════════════════════════════
    // 📝 CUSTOM HEADERS: لو محتاج تضيف headers تانية
    // ═══════════════════════════════════════════════════════════
    // options.headers['Accept-Language'] = 'en';
    // options.headers['X-Custom-Header'] = 'value';

    // طباعة معلومات الـ Request (للتطوير فقط)
    if (kDebugMode) {
      debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      debugPrint('📤 REQUEST: ${options.method} ${options.uri}');
      debugPrint('Headers: ${options.headers}');
      debugPrint('Query Parameters: ${options.queryParameters}');
      if (options.data != null) {
        debugPrint('Body: ${options.data}');
      }
      debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // طباعة معلومات الـ Response (للتطوير فقط)
    if (kDebugMode) {
      debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      debugPrint('✅ RESPONSE: ${response.statusCode} ${response.requestOptions.uri}');
      debugPrint('Data: ${response.data}');
      debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    }

    handler.next(response); // كمل بالـ response
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // معالجة الأخطاء
    if (kDebugMode) {
      debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      debugPrint('❌ ERROR: ${err.requestOptions.method} ${err.requestOptions.uri}');
      debugPrint('Status Code: ${err.response?.statusCode}');
      debugPrint('Error Type: ${err.type}');
      debugPrint('Error Message: ${err.message}');
      debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    }

    // استخراج رسالة الخطأ
    String errorMessage = _handleError(err);

    // ═══════════════════════════════════════════════════════════
    // 📩 CUSTOM API ERROR: لو الـ API بيرجع رسالة خطأ في الـ response
    // ═══════════════════════════════════════════════════════════
    // مثال 1: لو الـ API بيرجع { "message": "Error text" }
    // if (err.response?.data != null && err.response?.data is Map) {
    //   if (err.response?.data['message'] != null) {
    //     errorMessage = err.response?.data['message'];
    //   }
    // }

    // مثال 2: لو الـ API بيرجع { "error": { "message": "Error text" } }
    // if (err.response?.data != null && err.response?.data is Map) {
    //   if (err.response?.data['error']?['message'] != null) {
    //     errorMessage = err.response?.data['error']['message'];
    //   }
    // }

    // مثال 3: لو الـ API بيرجع { "errors": ["Error 1", "Error 2"] }
    // if (err.response?.data != null && err.response?.data is Map) {
    //   if (err.response?.data['errors'] != null && err.response?.data['errors'] is List) {
    //     errorMessage = err.response?.data['errors'].join(', ');
    //   }
    // }

    // ═══════════════════════════════════════════════════════════
    // 🚨 SHOW ERROR TO USER: اختار واحدة من دول
    // ═══════════════════════════════════════════════════════════

    // Option 1: Toast (محتاج مكتبة fluttertoast)
    // Fluttertoast.showToast(
    //   msg: errorMessage,
    //   toastLength: Toast.LENGTH_LONG,
    //   gravity: ToastGravity.BOTTOM,
    //   backgroundColor: Colors.red,
    //   textColor: Colors.white,
    // );

    // Option 2: SnackBar (محتاج BuildContext)
    // ScaffoldMessenger.of(context).showSnackBar(
    //   SnackBar(
    //     content: Text(errorMessage),
    //     backgroundColor: Colors.red,
    //     duration: Duration(seconds: 3),
    //   ),
    // );

    // Option 3: Dialog (محتاج BuildContext)
    // showDialog(
    //   context: context,
    //   builder: (context) => AlertDialog(
    //     title: Text('Error'),
    //     content: Text(errorMessage),
    //     actions: [
    //       TextButton(
    //         onPressed: () => Navigator.pop(context),
    //         child: Text('OK'),
    //       ),
    //     ],
    //   ),
    // );

    // Option 4: استخدام GetX (لو بتستخدم GetX)
    // Get.snackbar(
    //   'Error',
    //   errorMessage,
    //   snackPosition: SnackPosition.BOTTOM,
    //   backgroundColor: Colors.red,
    //   colorText: Colors.white,
    // );

    // ═══════════════════════════════════════════════════════════
    // 🔄 RETRY LOGIC: لو عايز تعيد المحاولة تلقائيًا
    // ═══════════════════════════════════════════════════════════
    // if (err.type == DioExceptionType.connectionTimeout ||
    //     err.type == DioExceptionType.connectionError) {
    //   // أعد المحاولة مرة واحدة
    //   return handler.resolve(await _retry(err.requestOptions));
    // }

    // ═══════════════════════════════════════════════════════════
    // 🔐 UNAUTHORIZED: لو الـ token expired
    // ═══════════════════════════════════════════════════════════
    // if (err.response?.statusCode == 401) {
    //   // امسح الـ token واعمل logout
    //   // SharedPreferencesHelper.clearToken();
    //   // Navigator.pushReplacementNamed(context, '/login');
    // }

    handler.next(err);
  }

  // ═══════════════════════════════════════════════════════════
  // 🔄 RETRY FUNCTION: دالة إعادة المحاولة
  // ═══════════════════════════════════════════════════════════
  // Future<Response> _retry(RequestOptions requestOptions) async {
  //   final options = Options(
  //     method: requestOptions.method,
  //     headers: requestOptions.headers,
  //   );
  //   return Dio().request(
  //     requestOptions.path,
  //     data: requestOptions.data,
  //     queryParameters: requestOptions.queryParameters,
  //     options: options,
  //   );
  // }

  // Handle errors and return user-friendly message
  String _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout, please try again';

      case DioExceptionType.sendTimeout:
        return 'Send timeout, please try again';

      case DioExceptionType.receiveTimeout:
        return 'Receive timeout, please try again';

      case DioExceptionType.badResponse:
        return _handleStatusCode(error.response?.statusCode);

      case DioExceptionType.cancel:
        return 'Request cancelled';

      case DioExceptionType.connectionError:
        return 'No internet connection';

      case DioExceptionType.badCertificate:
        return 'Security certificate error';

      case DioExceptionType.unknown:
        return 'Unexpected error occurred';

      default:
        return 'Something went wrong, please try again';
    }
  }

  // Handle HTTP status codes
  String _handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Bad request';
      case 401:
        return 'Unauthorized';
      case 403:
        return 'Forbidden';
      case 404:
        return 'Not found';
      case 500:
        return 'Internal server error';
      case 502:
        return 'Bad gateway';
      case 503:
        return 'Service unavailable';
      default:
        return 'Something went wrong, please try again';
    }
  }
}

// ────────────────────────────────────────────────────────────
// كيفية الاستخدام في DioApiManager:
// ────────────────────────────────────────────────────────────
/*
class DioApiManager {
  late final Dio dio;

  DioApiManager() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://newsapi.org',

        // ═══════════════════════════════════════════════════════════
        // ⏱️ TIMEOUTS: عدّل الأرقام دي على حسب الـ API بتاعك
        // ═══════════════════════════════════════════════════════════
        connectTimeout: Duration(seconds: 30),  // وقت الاتصال بالسيرفر
        receiveTimeout: Duration(seconds: 30),  // وقت استقبال البيانات
        sendTimeout: Duration(seconds: 30),     // وقت إرسال البيانات

        queryParameters: {
          Endpoint.keyName: Endpoint.apiKey,
        },

        // ═══════════════════════════════════════════════════════════
        // 📋 DEFAULT HEADERS: لو عندك headers ثابتة
        // ═══════════════════════════════════════════════════════════
        // headers: {
        //   'Content-Type': 'application/json',
        //   'Accept': 'application/json',
        //   'Accept-Language': 'en',
        // },
      ),
    );

    // أضف الـ Interceptor هنا
    dio.interceptors.add(ApiInterceptor());

    // ═══════════════════════════════════════════════════════════
    // 📊 PRETTY LOGGER: لو عايز logger أحسن من الـ debugPrint
    // ═══════════════════════════════════════════════════════════
    // dio.interceptors.add(
    //   PrettyDioLogger(
    //     requestHeader: true,
    //     requestBody: true,
    //     responseBody: true,
    //     responseHeader: false,
    //     error: true,
    //     compact: true,
    //     maxWidth: 90,
    //     enabled: kDebugMode,
    //   ),
    // );
  }

  // باقي الدوال...
}
*/