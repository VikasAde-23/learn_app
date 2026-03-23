// import 'package:clean_framework/clean_framework.dart';
// import 'package:clean_framework/clean_framework_defaults.dart';
// import 'package:learn_app/common/features/login_form/model/login_form_entity.dart';
// import 'package:learn_app/common/features/result_screen/functions/result_screen_functions.dart';
// import 'package:learn_app/common/features/result_screen/model/result_screen_entity.dart';
// import 'package:learn_app/common/features/result_screen/model/result_screen_viewmodel.dart';
// import 'package:learn_app/common/features/auth/auth_service.dart';
// import 'package:learn_app/core/locator/learn_app_locator.dart';

// class ResultScreenUseCase extends UseCase {
//   final ViewModelCallback<ResultScreenViewModel> _viewModelCallback;

//   // Service used to interact with Firebase Authentication
//   final AuthService _authService = AuthService();

//   late RepositoryScope _scope;

//   ResultScreenUseCase(
//     ViewModelCallback<ResultScreenViewModel>? viewModelCallback,
//   ) : _viewModelCallback = viewModelCallback!;

//   void create() {
//     _scope = getResultScreenScope();
//     _buildViewModel();
//   }

//   // user logout
//   // 1 Calls Firebase logout through AuthService
//   // 2 Clears login data stored in the repository
//   // 3 Ensures the login state resets before navigating back
//   Future<void> logout() async {
//     // Sign out the user from Firebase
//     await _authService.logout();

//     // Check if LoginFormEntity scope exists in the repository
//     RepositoryScope? loginScope = repository().containsScope<LoginFormEntity>();

//     // If login scope exists, reset login state
//     if (loginScope != null) {
//       repository().update(
//         loginScope,
//         LoginFormEntity(
//           email: '',
//           password: '',
//           isLoginSuccessful: false,
//           users: [],
//         ),
//       );
//     }
//   }

//   void removeScope() {
//     repository().delete(_scope);
//   }

//   void _buildViewModel() {
//     ResultScreenEntity entity = getResultScreenEntity();

//     _viewModelCallback(
//       ResultScreenViewModel(email: entity.email, password: entity.password),
//     );
//   }
// }

import 'package:clean_framework/clean_framework.dart';
import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/features/login_form/model/login_form_entity.dart';
import 'package:learn_app/common/features/result_screen/functions/result_screen_functions.dart';
import 'package:learn_app/common/features/result_screen/model/result_screen_entity.dart';
import 'package:learn_app/common/features/result_screen/model/result_screen_viewmodel.dart';
import 'package:learn_app/common/features/auth/auth_service.dart';
import 'package:learn_app/common/features/service/session_service.dart'; // Added Import
import 'package:learn_app/core/locator/learn_app_locator.dart';

class ResultScreenUseCase extends UseCase {
  final ViewModelCallback<ResultScreenViewModel> _viewModelCallback;

  final AuthService _authService = AuthService();
  // Service instance for persistent storage
  final SessionService _sessionService = SessionService();

  late RepositoryScope _scope;

  ResultScreenUseCase(
    ViewModelCallback<ResultScreenViewModel>? viewModelCallback,
  ) : _viewModelCallback = viewModelCallback!;

  // We change this to async to allow fetching from secure storage if needed
  void create() async {
    _scope = getResultScreenScope();

    ResultScreenEntity entity = getResultScreenEntity();

    // Check if data is missing 
    if (entity.email.isEmpty) {
      String? savedEmail = await _sessionService.getSavedEmail();
      if (savedEmail != null) {
        // Restore the email into the repository
        updatedResultScreenEntity(entity.merge(email: savedEmail));
      }
    }

    _buildViewModel();
  }

  Future<void> logout() async {
    // 1 Sign out from Firebase
    await _authService.logout();

    // 2  Clear the persistent session from device storage
    await _sessionService.clearSession();

    // 3 Reset repository scopes
    RepositoryScope? loginScope = repository().containsScope<LoginFormEntity>();

    if (loginScope != null) {
      repository().update(
        loginScope,
        LoginFormEntity(
          email: '',
          password: '',
          isLoginSuccessful: false,
          users: [],
        ),
      );
    }
  }

  void removeScope() {
    repository().delete(_scope);
  }

  void _buildViewModel() {
    ResultScreenEntity entity = getResultScreenEntity();

    _viewModelCallback(
      ResultScreenViewModel(email: entity.email, password: entity.password),
    );
  }
}
