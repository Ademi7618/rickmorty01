abstract class Failure {
  final String message;
  final int? statusCode;

  const Failure({required this.message, this.statusCode});
}

class UnimplementedFailure extends Failure {
  const UnimplementedFailure({super.message = 'Unimplemented Failure'});
}

class ServerFailure extends Failure {
  const ServerFailure({super.message = "Server Failure", super.statusCode});
}