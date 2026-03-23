// Response model returned after an authentication request
// Login or Registration
// This class is used by the AuthService to send the result of the
// Firebase authentication operation back to the UseCase layer
class AuthResponse {
  // Indicates whether the authentication operation was successful
  // true  -> Login / Registration succeeded
  // false -> Authentication failed
  final bool isSuccess;
  // Error message returned from Firebase when authentication fails
  // It is optional because it will be null when the request succeeds
  final String? errorMessage;
  // Error code returned from FirebaseAuthException
  // This is used in the UseCase layer to map Firebase errors
  // to application-level validations like
  //  emailAlreadyInUse
  //  networkError
  final String? errorCode;
  // Constructor
  AuthResponse({required this.isSuccess, this.errorMessage, this.errorCode});
}
