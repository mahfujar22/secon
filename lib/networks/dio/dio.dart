import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';
import '../../helpers/all_routes.dart';
import '../../helpers/di.dart';
import '../../helpers/navigation_service.dart';
import '../endpoints.dart';
import 'log.dart';

final class DioSingleton {
  static final DioSingleton _singleton = DioSingleton._internal();
  static CancelToken cancelToken = CancelToken();
  DioSingleton._internal();

  static DioSingleton get instance => _singleton;

  late Dio dio;

  void create() {
    BaseOptions options = BaseOptions(
      baseUrl: url,
      connectTimeout: const Duration(milliseconds: 100000),
      receiveTimeout: const Duration(milliseconds: 100000),
      headers: {
        NetworkConstants.ACCEPT: NetworkConstants.ACCEPT_TYPE,
        NetworkConstants.APP_KEY: NetworkConstants.APP_KEY_VALUE,
      },
    );

    dio =
        Dio(options)
          ..interceptors.add(Logger())
          ..interceptors.add(
            InterceptorsWrapper(
              onError: (error, handler) {
                if (_isGlobalError(error)) {
                  _handleGlobalError(error);
                  return handler.reject(error);
                }
                return handler.next(error);
              },
            ),
          );
  }

  void update(String auth) {
    if (kDebugMode) {
      print("Dio update with auth token");
    }
    BaseOptions options = BaseOptions(
      baseUrl: url,
      responseType: ResponseType.json,
      headers: {
        NetworkConstants.ACCEPT: NetworkConstants.ACCEPT_TYPE,
        NetworkConstants.AUTHORIZATION: "Bearer $auth",
      },
      connectTimeout: const Duration(milliseconds: 100000),
      receiveTimeout: const Duration(milliseconds: 100000),
    );

    dio =
        Dio(options)
          ..interceptors.add(Logger())
          ..interceptors.add(
            InterceptorsWrapper(
              onError: (error, handler) {
                if (_isGlobalError(error)) {
                  _handleGlobalError(error);
                  return handler.reject(error);
                }
                return handler.next(error);
              },
            ),
          );
  }

  bool _isGlobalError(DioException error) {
    return error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.response?.statusCode == 401 ||
        error.response?.statusCode == 403 ||
        error.response?.statusCode == 500 ||
        error.response?.statusCode == 502 ||
        error.response?.statusCode == 503;
  }

  void _handleGlobalError(DioException error) {
    // _navigateToScreen(Routes.logInScreen);
    if (error.type == DioExceptionType.connectionError) {
      //   _navigateToScreen('/network-error');
      _navigateToScreen(Routes.logInScreen);
    } else if (error.response?.statusCode == 401) {
      // _navigateToScreen('/login');
      _navigateToScreen(Routes.logInScreen);
    } else if (error.response?.statusCode == 500) {
      //  _navigateToScreen('/server-error');
      _navigateToScreen(Routes.logInScreen);
    }
  }

  void _navigateToScreen(String screen) {
    final context = NavigationService.context;
    final currentRoute = ModalRoute.of(context)?.settings.name;
    if (currentRoute != null && currentRoute != screen) {
      appData.write(kKeyIsLoggedIn, false);
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil(screen, (Route<dynamic> route) => false);
    }
  }
}

// Simplified HTTP methods - global errors are already handled by interceptor
Future<Response> postHttp(String path, [dynamic data]) async {
  return DioSingleton.instance.dio.post(
    path,
    data: data,
    cancelToken: DioSingleton.cancelToken,
  );
}

Future<Response> putHttp(String path, [dynamic data]) async {
  return DioSingleton.instance.dio.put(
    path,
    data: data,
    cancelToken: DioSingleton.cancelToken,
  );
}

Future<Response> getHttp(String path, [dynamic data]) async {
  return DioSingleton.instance.dio.get(
    path,
    cancelToken: DioSingleton.cancelToken,
  );
}

Future<Response> deleteHttp(String path, [dynamic data]) async {
  return DioSingleton.instance.dio.delete(
    path,
    data: data,
    cancelToken: DioSingleton.cancelToken,
  );
}
