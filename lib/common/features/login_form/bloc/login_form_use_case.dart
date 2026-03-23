// import 'package:clean_framework/clean_framework.dart';
// import 'package:clean_framework/clean_framework_defaults.dart';
// import 'package:learn_app/common/enums.dart';
// import 'package:learn_app/common/features/auth/auth_request.dart';
// import 'package:learn_app/common/features/auth/auth_response.dart';
// import 'package:learn_app/common/features/login_form/functions/login_form_functions.dart';
// import 'package:learn_app/common/features/login_form/model/login_form_entity.dart';
// import 'package:learn_app/common/features/login_form/model/login_form_view_model.dart';
// import 'package:learn_app/common/features/result_screen/functions/result_screen_functions.dart';
// import 'package:learn_app/common/features/result_screen/model/result_screen_entity.dart';
// import 'package:learn_app/common/features/auth/auth_service.dart';
// import 'package:learn_app/core/locator/learn_app_locator.dart';

// class LoginFormUseCase extends UseCase {
//   late ViewModelCallback<LoginFormViewModel> _viewModelCallBack;

//   late RepositoryScope _scope;

//   // Authentication service used to interact with FirebaseAuth
//   final AuthService _authService = AuthService();

//   LoginFormUseCase(ViewModelCallback<LoginFormViewModel>? viewModelCallBack)
//     : _viewModelCallBack = viewModelCallBack!;

//   void create() {
//     _scope = getLoginFormScope();

//     _buildViewModelCallback();
//   }

//   // Updates the email
//   void updateEmail(String value) {
//     LoginFormEntity entity = getLoginFormEntity();

//     LoginFormEntity updatedEntity = entity.merge(
//       email: value,
//       isLoginSuccessful: false,
//     );

//     updateLoginFormEntity(updatedEntity);
//   }

//   // Updates the password
//   void updatePassword(String value) {
//     LoginFormEntity entity = getLoginFormEntity();

//     LoginFormEntity updatedEntity = entity.merge(
//       password: value,
//       isLoginSuccessful: false,
//     );

//     updateLoginFormEntity(updatedEntity);
//   }

//   // Inside LoginFormUseCase class

//   void resetData() {
//     LoginFormEntity entity = getLoginFormEntity();

//     LoginFormEntity updatedEntity = entity.merge(
//       email: '',
//       password: '',
//       isLoginSuccessful: false,
//       serviceStatus: ServiceStatus.none,
//     );

//     // Update the repository
//     updateLoginFormEntity(updatedEntity);

//     // Notify the Bloc/UI that the data is now empty
//     _buildViewModelCallback();
//   }

//   // Handles login submission when the user presses the Login button
//   // 1 Get the latest entity state
//   // 2 Validate email and password
//   // 3 Send authentication request to Firebase
//   // 4 Handle success or failure response
//   // 5 Update repository and ViewModel
//   void onSubmit() async {
//     LoginFormEntity entity = getLoginFormEntity();

//     // Validate email and password
//     LoginFormValidations validation = getLoginFormValidations(entity);

//     // Proceed only if validation passes
//     if (validation == LoginFormValidations.none) {
//       // Create request model for authentication service
//       AuthRequest request = AuthRequest(
//         email: entity.email.trim(),
//         password: entity.password.trim(),
//       );

//       // Call Firebase login service
//       AuthResponse response = await _authService.login(request);

//       // Handle successful login
//       if (response.isSuccess) {
//         // Retrieve result screen entity
//         ResultScreenEntity resultEntity = getResultScreenEntity();

//         // Store login credentials in result entity
//         ResultScreenEntity updatedEntity = resultEntity.merge(
//           email: entity.email,
//           password: entity.password,
//         );

//         // Update result entity in repository
//         updatedResultScreenEntity(updatedEntity);

//         // Update login entity with success status
//         updateLoginFormEntity(
//           entity.merge(
//             isLoginSuccessful: true,
//             serviceStatus: ServiceStatus.successful,
//           ),
//         );
//       }
//       else {
//         // Update entity with failed service status
//         updateLoginFormEntity(
//           entity.merge(serviceStatus: ServiceStatus.failed),
//         );

//         // Map Firebase error codes to application level validations
//         switch (response.errorCode) {
//           case 'user-not-found':
//           case 'invalid-credential':
//             validation = LoginFormValidations.userNotFound;
//             break;

//           case 'wrong-password':
//             validation = LoginFormValidations.wrongPassword;
//             break;

//           case 'user-disabled':
//             validation = LoginFormValidations.userDisabled;
//             break;

//           case 'too-many-requests':
//             validation = LoginFormValidations.tooManyRequests;
//             break;

//           case 'network-request-failed':
//             validation = LoginFormValidations.networkError;
//             break;

//           default:
//             validation = LoginFormValidations.unknownError;
//         }
//       }
//     }

//     _buildViewModelCallback(loginFormValidations: validation);
//   }

//   void removeScope() {
//     repository().delete(_scope);
//   }

//   void _buildViewModelCallback({
//     LoginFormValidations loginFormValidations = LoginFormValidations.none,
//   }) {
//     LoginFormEntity entity = getLoginFormEntity();

//     _viewModelCallBack(
//       LoginFormViewModel(
//         email: entity.email,
//         password: entity.password,
//         loginFormValidations: loginFormValidations,
//         isLoginSuccessful: entity.isLoginSuccessful,
//         serviceStatus: entity.serviceStatus,
//       ),
//     );
//   }
// }



import 'package:clean_framework/clean_framework.dart';
import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/features/auth/auth_request.dart';
import 'package:learn_app/common/features/auth/auth_response.dart';
import 'package:learn_app/common/features/login_form/functions/login_form_functions.dart';
import 'package:learn_app/common/features/login_form/model/login_form_entity.dart';
import 'package:learn_app/common/features/login_form/model/login_form_view_model.dart';
import 'package:learn_app/common/features/result_screen/functions/result_screen_functions.dart';
import 'package:learn_app/common/features/result_screen/model/result_screen_entity.dart';
import 'package:learn_app/common/features/auth/auth_service.dart';
import 'package:learn_app/common/features/service/session_service.dart'; // Ensure path is correct
import 'package:learn_app/core/locator/learn_app_locator.dart';

class LoginFormUseCase extends UseCase {
  late ViewModelCallback<LoginFormViewModel> _viewModelCallBack;
  late RepositoryScope _scope;

  final AuthService _authService = AuthService();
  // Service instance for persistent storage
  final SessionService _sessionService = SessionService();

  LoginFormUseCase(ViewModelCallback<LoginFormViewModel>? viewModelCallBack)
      : _viewModelCallBack = viewModelCallBack!;

  void create() {
    _scope = getLoginFormScope();
    _buildViewModelCallback();
  }

  void updateEmail(String value) {
    LoginFormEntity entity = getLoginFormEntity();
    LoginFormEntity updatedEntity = entity.merge(
      email: value,
      isLoginSuccessful: false,
    );
    updateLoginFormEntity(updatedEntity);
  }

  void updatePassword(String value) {
    LoginFormEntity entity = getLoginFormEntity();
    LoginFormEntity updatedEntity = entity.merge(
      password: value,
      isLoginSuccessful: false,
    );
    updateLoginFormEntity(updatedEntity);
  }

  void resetData() {
    LoginFormEntity entity = getLoginFormEntity();
    LoginFormEntity updatedEntity = entity.merge(
      email: '',
      password: '',
      isLoginSuccessful: false,
      serviceStatus: ServiceStatus.none,
    );
    updateLoginFormEntity(updatedEntity);
    _buildViewModelCallback();
  }

  void onSubmit() async {
    LoginFormEntity entity = getLoginFormEntity();
    LoginFormValidations validation = getLoginFormValidations(entity);

    if (validation == LoginFormValidations.none) {
      AuthRequest request = AuthRequest(
        email: entity.email.trim(),
        password: entity.password.trim(),
      );

      AuthResponse response = await _authService.login(request);

      if (response.isSuccess) {
        //  start of correction 
        // 1 Save session to Secure Storage 
        await _sessionService.saveSession(entity.email);

        ResultScreenEntity resultEntity = getResultScreenEntity();
        ResultScreenEntity updatedEntity = resultEntity.merge(
          email: entity.email,
          password: entity.password,
        );

        updatedResultScreenEntity(updatedEntity);

        updateLoginFormEntity(
          entity.merge(
            isLoginSuccessful: true,
            serviceStatus: ServiceStatus.successful,
          ),
        );
      } else {
        updateLoginFormEntity(
          entity.merge(serviceStatus: ServiceStatus.failed),
        );

        switch (response.errorCode) {
          case 'user-not-found':
          case 'invalid-credential':
            validation = LoginFormValidations.userNotFound;
            break;
          case 'wrong-password':
            validation = LoginFormValidations.wrongPassword;
            break;
          case 'user-disabled':
            validation = LoginFormValidations.userDisabled;
            break;
          case 'too-many-requests':
            validation = LoginFormValidations.tooManyRequests;
            break;
          case 'network-request-failed':
            validation = LoginFormValidations.networkError;
            break;
          default:
            validation = LoginFormValidations.unknownError;
        }
      }
    }

    _buildViewModelCallback(loginFormValidations: validation);
  }

  void removeScope() {
    repository().delete(_scope);
  }

  void _buildViewModelCallback({
    LoginFormValidations loginFormValidations = LoginFormValidations.none,
  }) {
    LoginFormEntity entity = getLoginFormEntity();

    _viewModelCallBack(
      LoginFormViewModel(
        email: entity.email,
        password: entity.password,
        loginFormValidations: loginFormValidations,
        isLoginSuccessful: entity.isLoginSuccessful,
        serviceStatus: entity.serviceStatus,
      ),
    );
  }
}