class CustomException implements Exception {
  final String message;
  CustomException(this.message);

  @override
  String toString() {
    return 'CustomException: $message';
  }
}

class AppException implements Exception {
  final String message;
  final int? statusCode;
  final StackTrace? stackTrace;

  AppException({required this.message, this.statusCode, this.stackTrace});
}