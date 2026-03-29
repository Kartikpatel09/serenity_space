class SignUpWithEmailAndPasswordFailure {
  final String message;
  const SignUpWithEmailAndPasswordFailure(
      [this.message = " An Unkown error occured"]);
  factory SignUpWithEmailAndPasswordFailure.code(String code) {
    switch (code) {
      case 'weak-password':
        return const SignUpWithEmailAndPasswordFailure(
            "Please Enter a stronger password.");
      case 'invalid-email':
        return const SignUpWithEmailAndPasswordFailure(
            "E-mail is not valid or badly formatted.");
      case 'email-already-in-use':
        return const SignUpWithEmailAndPasswordFailure(
            "An account already exists for that email.");
      case 'operationn-not-allowed':
        return const SignUpWithEmailAndPasswordFailure(
            "Operation is not allowed.    Please contact support.");
      case 'user-disabled':
        return const SignUpWithEmailAndPasswordFailure(
            "This user has been disabled. Please contact support for help.");
      default:
        return const SignUpWithEmailAndPasswordFailure();
    }
  }
}
