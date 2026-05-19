class ServerException implements Exception {
  final String message;
  final int? statusCode;
  const ServerException({required this.message, this.statusCode});

  @override
  String toString() => 'ServerException: $message (status: $statusCode)';
}

class UnauthorizedException implements Exception {
  const UnauthorizedException();

  @override
  String toString() => 'UnauthorizedException: انتهت الجلسة، يرجى تسجيل الدخول';
}

class NetworkException implements Exception {
  const NetworkException();

  @override
  String toString() => 'NetworkException: تعذر الاتصال بالخادم';
}

class CacheException implements Exception {
  final String message;
  const CacheException({required this.message});

  @override
  String toString() => 'CacheException: $message';
}
