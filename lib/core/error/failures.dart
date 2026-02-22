abstract class Failure {
  const Failure(this.message);

  final String message;
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'Unexpected failure']);
}
