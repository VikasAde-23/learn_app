// Request model used for authentication operations
// This class carries the user credentials from the
// UseCase layer to the AuthService Firebase
class AuthRequest {
  // User email entered in the login or registration form
  final String email;
  // User password entered in the login or registration form
  final String password;
  // Constructor
  AuthRequest({required this.email, required this.password});
}
  