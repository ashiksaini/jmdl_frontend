import 'package:jmdl_networking/src/constants/http_status_codes.dart';

class HttpStatusMessages {
  static const Map<int, String> messages = {
    HttpStatusCodes.badRequest: 'Invalid request.',
    HttpStatusCodes.unauthorized: 'Unauthorized. Please login again.',
    HttpStatusCodes.forbidden: 'Forbidden access.',
    HttpStatusCodes.notFound: 'Resource not found.',
    HttpStatusCodes.methodNotAllowed: 'Method not allowed.',
    HttpStatusCodes.requestTimeout: 'Request timeout.',
    HttpStatusCodes.tooManyRequests: 'Too many requests. Please try later.',
    HttpStatusCodes.internalServerError: 'Server error. Please try later.',
    HttpStatusCodes.badGateway: 'Bad gateway.',
    HttpStatusCodes.serviceUnavailable: 'Service unavailable.',
    HttpStatusCodes.gatewayTimeout: 'Gateway timeout.',
  };

  static String getMessage(int? statusCode) {
    if (statusCode == null) return 'Unexpected server error.';
    return messages[statusCode] ?? 'Unexpected server error.';
  }
}
