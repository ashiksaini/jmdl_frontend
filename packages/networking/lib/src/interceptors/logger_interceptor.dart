import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class LoggerInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      print('****** 📑 [REQUEST START] 📑 ******');
      print('${options.method} ${options.uri}');

      print('Headers:');
      options.headers.forEach((String key, dynamic value) {
        if (kDebugMode) {
          print('  $key: $value');
        }
      });

      if (options.data != null) {
        print('Body:');
        _printPretty(options.data);
      }

      print('****** 📑 [REQUEST END] 📑 ******');
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (kDebugMode) {
      print('****** ✅ [RESPONSE START] ✅ ******');
      print('${response.statusCode} ${response.requestOptions.uri}');

      print('Headers:');
      response.headers.forEach((String key, List<String> values) {
        if (kDebugMode) {
          print("  $key: ${values.join(', ')}");
        }
      });

      if (response.data != null) {
        print('Data:');
        _printPretty(response.data);
      }

      print('****** ✅ [RESPONSE END] ✅ ******');
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      print('****** ❌ [ERROR START] ❌ ******');
      print('${err.message} ${err.requestOptions.uri}');

      if (err.response != null) {
        print('Headers:');
        err.response!.headers.forEach((String key, List<String> values) {
          if (kDebugMode) {
            print("  $key: ${values.join(', ')}");
          }
        });

        if (err.response!.data != null) {
          print('Data:');
          _printPretty(err.response!.data);
        }
      }

      print('****** ❌ [ERROR END] ❌ ******');
    }
    super.onError(err, handler);
  }

  void _printPretty(dynamic data) {
    try {
      if (data is String) {
        final dynamic jsonData = json.decode(data);
        if (kDebugMode) {
          print(const JsonEncoder.withIndent('  ').convert(jsonData));
        }
      } else if (data is Map || data is List) {
        if (kDebugMode) {
          print(const JsonEncoder.withIndent('  ').convert(data));
        }
      } else {
        if (kDebugMode) {
          print(data);
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print(data);
      }
    }
  }
}
