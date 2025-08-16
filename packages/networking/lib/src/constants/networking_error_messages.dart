import 'package:jmdl_networking/src/constants/networking_error_codes.dart';

class NetworkingErrorMessages {
  static const Map<int, String> messages = {
    NetworkingErrorCodes.connectionTimeout:
        'Connection timed out. Please try again.',
    NetworkingErrorCodes.receiveTimeout:
        'Server is taking too long to respond.',
    NetworkingErrorCodes.sendTimeout: 'Request send timeout.',
    NetworkingErrorCodes.connectionError: 'No internet connection.',
    NetworkingErrorCodes.requestCancelled: 'Request cancelled.',
    NetworkingErrorCodes.unknown: 'Something went wrong. Please try again.',
  };

  static String getMessage(int? errorCode) {
    if (errorCode == null) return 'Something went wrong. Please try again.';
    return messages[errorCode] ?? 'Something went wrong. Please try again.';
  }
}
