import 'package:equatable/equatable.dart';

/// Base class for all domain-layer failures.
///
/// Repositories return `Either<Failure, T>` (via `dartz`) so the
/// presentation layer never has to catch raw exceptions — every failure
/// path is explicit and typed.
abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Thrown when the GET /words call fails at the network/HTTP layer.
class ServerFailure extends Failure {
  const ServerFailure([String message = 'Something went wrong on the server.'])
      : super(message);
}

/// Thrown when there is no internet connectivity.
class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'No internet connection.'])
      : super(message);
}

/// Thrown when writing/reading to Firestore fails.
class CacheFailure extends Failure {
  const CacheFailure([String message = "Couldn't save your word."])
      : super(message);
}

/// Thrown when user input fails validation before hitting any data source.
class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}
