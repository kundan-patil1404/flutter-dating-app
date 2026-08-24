abstract class Failure {
  const Failure(this.message);
  final String message;
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Something went wrong. Please try again.']);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection. Check your network.']);
}

class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Unexpected error occurred.']);
}
