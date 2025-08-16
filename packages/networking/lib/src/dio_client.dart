import 'package:dio/dio.dart';
import 'package:jmdl_networking/src/interceptors/export.dart';

class DioClient {
  final Dio _dio;

  DioClient({
    required String baseUrl,
    Map<String, String>? defaultHeaders,
    List<Interceptor>? customInterceptors,
    bool enableLogging = true,
    bool trustCertificates = false,
    BaseOptions? options,
  }) : _dio = Dio(
         options ??
             BaseOptions(
               baseUrl: baseUrl,
               headers: defaultHeaders,
             ),
       ) {
    _dio.interceptors.add(NetworkingErrorInterceptor());

    if (enableLogging) _dio.interceptors.add(LoggerInterceptor());

    if (customInterceptors != null) {
      _dio.interceptors.addAll(customInterceptors);
    }
  }

  Dio get instance => _dio;

  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    bool includeDefaultHeaders = true,
    Options? options,
  }) => _dio.get(
    path,
    queryParameters: queryParameters,
    options: _mergeOptions(headers, includeDefaultHeaders, options),
  );

  Future<Response<dynamic>> post(
    String path, {
    dynamic data,
    Map<String, String>? headers,
    bool includeDefaultHeaders = true,
    Options? options,
  }) => _dio.post(
    path,
    data: data,
    options: _mergeOptions(headers, includeDefaultHeaders, options),
  );

  Future<Response<dynamic>> put(
    String path, {
    dynamic data,
    Map<String, String>? headers,
    bool includeDefaultHeaders = true,
    Options? options,
  }) => _dio.put(
    path,
    data: data,
    options: _mergeOptions(headers, includeDefaultHeaders, options),
  );

  Future<Response<dynamic>> patch(
    String path, {
    dynamic data,
    Map<String, String>? headers,
    bool includeDefaultHeaders = true,
    Options? options,
  }) => _dio.patch(
    path,
    data: data,
    options: _mergeOptions(headers, includeDefaultHeaders, options),
  );

  Future<Response<dynamic>> delete(
    String path, {
    dynamic data,
    Map<String, String>? headers,
    bool includeDefaultHeaders = true,
    Options? options,
  }) => _dio.delete(
    path,
    data: data,
    options: _mergeOptions(headers, includeDefaultHeaders, options),
  );

  Future<Response<dynamic>> head(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    bool includeDefaultHeaders = true,
    Options? options,
  }) => _dio.head(
    path,
    queryParameters: queryParameters,
    options: _mergeOptions(headers, includeDefaultHeaders, options),
  );

  Future<Response<dynamic>> request(
    String path, {
    String method = 'GET',
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    bool includeDefaultHeaders = true,
    Options? options,
  }) => _dio.request(
    path,
    data: data,
    queryParameters: queryParameters,
    options: _mergeOptions(headers, includeDefaultHeaders, options).copyWith(
      method: method,
    ),
  );

  Options _mergeOptions(
    Map<String, String>? headers,
    bool includeDefault,
    Options? options,
  ) {
    final mergedHeaders = <String, String>{};

    if (includeDefault && _dio.options.headers.isNotEmpty) {
      mergedHeaders.addAll(_dio.options.headers.cast<String, String>());
    }

    if (headers != null) mergedHeaders.addAll(headers);

    return options?.copyWith(headers: mergedHeaders) ??
        Options(headers: mergedHeaders);
  }
}
