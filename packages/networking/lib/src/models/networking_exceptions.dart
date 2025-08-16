class NetworkingException implements Exception {
  const NetworkingException({
    required this.code,
    required this.message,
  });

  final int? code;
  final String message;

  @override
  String toString() => 'AppException(statusCode: $code, message: $message)';
}
