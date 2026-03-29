class LogInWithEmailAndPasswordFailure {
  final String message;
  const LogInWithEmailAndPasswordFailure(
      [this.message = " An Unkown error occured"]);
  factory LogInWithEmailAndPasswordFailure.code(String code) {
    switch (code) {
      case 'user-not-found':
        return const LogInWithEmailAndPasswordFailure(
            "No user found for that email.");
      case 'wrong-password':
        return const LogInWithEmailAndPasswordFailure(
            "Wrong password provided for that user.");
      case 'email-already-in-use':
        return const LogInWithEmailAndPasswordFailure(
            "An account already exists for that email.");
      case 'operation-not-allowed':
        return const LogInWithEmailAndPasswordFailure(
            "Operation is not allowed.    Please contact support.");
      case 'user-disabled':
        return const LogInWithEmailAndPasswordFailure(
            "This user has been disabled. Please contact support for help.");
      default:
        return const LogInWithEmailAndPasswordFailure();
    }
  }
}
