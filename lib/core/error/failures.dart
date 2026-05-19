abstract class Failure {
  final String message;
  const Failure({required this.message});
}

class ServerFailure extends Failure {
  final int? statusCode;
  const ServerFailure({required super.message, this.statusCode});
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure()
    : super(message: 'انتهت الجلسة، يرجى تسجيل الدخول');
}

class NetworkFailure extends Failure {
  const NetworkFailure() : super(message: 'تعذر الاتصال بالخادم');
}

class CacheFailure extends Failure {
  const CacheFailure({required super.message});
}
