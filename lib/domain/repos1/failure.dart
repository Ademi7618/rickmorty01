abstract class Failure {
  final String message;
  Failure({required this.message});
}

class ServerFailure extends Failure {
  ServerFailure({required String message}) : super(message: message);
}

class UnimplementedFailure extends Failure {
  UnimplementedFailure({required String message}) : super(message: message);
}