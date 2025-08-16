import 'package:dio/dio.dart';
import 'package:jmdl_networking/src/constants/export.dart';
import 'package:jmdl_networking/src/models/networking_exceptions.dart';

class NetworkingErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final exception = _mapErrorToException(err);
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: exception,
        type: err.type,
      ),
    );
  }

  NetworkingException _mapErrorToException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return NetworkingException(
          code: NetworkingErrorCodes.connectionTimeout,
          message: NetworkingErrorMessages.getMessage(
            NetworkingErrorCodes.connectionTimeout,
          ),
        );
      case DioExceptionType.receiveTimeout:
        return NetworkingException(
          code: NetworkingErrorCodes.receiveTimeout,
          message: NetworkingErrorMessages.getMessage(
            NetworkingErrorCodes.receiveTimeout,
          ),
        );
      case DioExceptionType.sendTimeout:
        return NetworkingException(
          code: NetworkingErrorCodes.sendTimeout,
          message: NetworkingErrorMessages.getMessage(
            NetworkingErrorCodes.sendTimeout,
          ),
        );
      case DioExceptionType.connectionError:
        return NetworkingException(
          code: NetworkingErrorCodes.connectionError,
          message: NetworkingErrorMessages.getMessage(
            NetworkingErrorCodes.connectionError,
          ),
        );
      case DioExceptionType.cancel:
        return NetworkingException(
          code: NetworkingErrorCodes.requestCancelled,
          message: NetworkingErrorMessages.getMessage(
            NetworkingErrorCodes.requestCancelled,
          ),
        );
      case DioExceptionType.badResponse:
        return _handleHttpStatus(error.response?.statusCode);
      default:
        return NetworkingException(
          code: NetworkingErrorCodes.unknown,
          message: NetworkingErrorMessages.getMessage(
            NetworkingErrorCodes.unknown,
          ),
        );
    }
  }

  NetworkingException _handleHttpStatus(int? statusCode) {
    final code = statusCode ?? HttpStatusCodes.unknown;
    final message = HttpStatusMessages.getMessage(code);
    return NetworkingException(
      code: code,
      message: message,
    );
  }
}
