import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:riverpod/riverpod.dart';

import '../../Api_Constants/api_url.dart';

//! dio Clinet Provider (calling  provider)
final dioClinetProvider = Provider<DioClient>((ref) {
  final dio = ref.watch(dioProvider);
  return DioClient(dio);
});

//! dio Provider
final dioProvider = Provider<Dio>((ref) {
  final dio =
      Dio(
          BaseOptions(
            baseUrl: ApiUrl.baseUrl,

            connectTimeout: const Duration(milliseconds: 30000),
            receiveTimeout: const Duration(milliseconds: 30000),

            contentType: 'application/json',
            // headers: {
            //   'Content-Type': 'application/json',
            //   'X-goog-api-key': AppConfig.aiApiKey,
            // },
          ),
        )
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) async {
              // options.headers['Content-Type'] = 'application/json';
              // options.contentType

              // Add token if needed
              return handler.next(options);
            },
            onError: (e, handler) {
              if (e.type == DioExceptionType.connectionTimeout ||
                  e.type == DioExceptionType.receiveTimeout ||
                  e.type == DioExceptionType.sendTimeout) {
                print("⚠️ Network Error: Slow or No Internet Connection");
              }
              return handler.next(e);
            },
          ),
        );
  return dio;
});

class DioClient {
  final Dio _dio;

  DioClient(this._dio);

  Future<dynamic> get(
    String uri, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    void Function(int, int)? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.get(
        uri,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      log('response stattuscode is ${response.statusCode}');
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> post(
    String uri, {
    dynamic data,
    Options? options,
    CancelToken? cancelToken,
    void Function(int, int)? onSendProgress,
    void Function(int, int)? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.post(
        uri,
        data: data,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }
}
