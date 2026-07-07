abstract class Failure {
  final String? message;

  const Failure({required this.message});
}

class ServerFailure extends Failure {
  const ServerFailure({required super.message});
}

class UnexpectedFailure extends Failure {
  UnexpectedFailure({required super.message});
}

class ValidationFailure extends Failure {
  final Map<String, String> fieldErrors;

  ValidationFailure(this.fieldErrors)
    : super(message: fieldErrors.values.first);
}
