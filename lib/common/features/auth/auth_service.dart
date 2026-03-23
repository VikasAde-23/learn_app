import 'package:firebase_auth/firebase_auth.dart';
import 'auth_request.dart';
import 'auth_response.dart';

// Service responsible for handling all authentication operations
// with Firebase Authentication
// This class acts as a bridge between the application UseCase layer
// and the Firebase backend It performs the User Registration User Login  User Logout
class AuthService {
  // FirebaseAuth instance used to communicate with Firebase Authentication
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  // Registers a new user using email and password
  // This method receives an AuthRequest containing the user credentials
  // isSuccess = true if registration succeeds
  //  with error details if registration fails 
  Future<AuthResponse> register(AuthRequest request) async {
    try {
      // Calls Firebase API to create a new user account
      await _firebaseAuth.createUserWithEmailAndPassword(
        email: request.email,
        password: request.password,
      );

      // If account creation is successful, return success response
      return AuthResponse(isSuccess: true);
    } on FirebaseAuthException catch (e) {
      // If Firebase throws an authentication exception
      // capture the error message and error code
      // and return them in the response model
      print("firebase error code  --> ${e.code}");
      print(" firebase error message ---> ${e.message}");
      print("${e.code},${e.message}");
      return AuthResponse(
        isSuccess: false,
        errorMessage: e.message,
        errorCode: e.code,
      );
    }
  }

  // Logs in an existing user using email and password
  // This method receives an AuthRequest containing user credentials
  // and attempts to sign the user into Firebase
  //isSuccess = true if login succeeds
  // with error details if login fails
  Future<AuthResponse> login(AuthRequest request) async {
    try {
      // Calls Firebase API to authenticate the user
      await _firebaseAuth.signInWithEmailAndPassword(
        email: request.email,
        password: request.password,
      );

      // If login succeeds return success response
      return AuthResponse(isSuccess: true);
    } on FirebaseAuthException catch (e) {
      // If authentication fails, return the error
      // details received from Firebase

      print("firebase error code  --> ${e.code}");
      print(" firebase error message ---> ${e.message}");
      print("${e.code},${e.message}");
      return AuthResponse(
        isSuccess: false,
        errorMessage: e.message,
        errorCode: e.code,
      );
    }
  }

  // Logs out the currently authenticated user
  // This method signs the user out from Firebase

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
  }
}
