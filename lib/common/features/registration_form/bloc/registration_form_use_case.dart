import 'package:clean_framework/clean_framework.dart';
import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/features/auth/auth_request.dart';
import 'package:learn_app/common/features/auth/auth_service.dart';
import 'package:learn_app/common/features/registration_form/functions/registration_functions.dart';
import 'package:learn_app/common/features/registration_form/model/registration_form_entity.dart';
import 'package:learn_app/common/features/registration_form/model/registration_form_view_model.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';
import '../../auth/auth_response.dart';

class RegistrationFormUseCase extends UseCase {
  late final ViewModelCallback<RegistrationFormViewModel> _viewModelCallback;

  late RepositoryScope _scope;

  // Authentication service used to interact with Firebase
  final AuthService _authService = AuthService();

  RegistrationFormUseCase(
    ViewModelCallback<RegistrationFormViewModel> viewModelCallback,
  ) : _viewModelCallback = viewModelCallback;

  void create() {
    _scope = getRegistrationFormScope();
    _buildViewModel();
  }

  // Updates the email
  void updateEmail(String value) {
    RegistrationFormEntity entity = getRegistrationFormEntity();

    RegistrationFormEntity updatedEntity = entity.merge(email: value);

    updateRegistrationFormEntity(updatedEntity);
  }

  // Updates the password
  void updatePassword(String value) {
    RegistrationFormEntity entity = getRegistrationFormEntity();

    RegistrationFormEntity updatedEntity = entity.merge(password: value);

    updateRegistrationFormEntity(updatedEntity);
  }

  // Handles registration form submission when the user presses Submit
  // 1 Retrieve the current entity state
  // 2 Validate email and password
  // 3 Call Firebase registration service
  // 4 Handle success or failure response
  // 5 Update ViewModel for UI
  void onSubmit() async {
    // Get current registration form data
    RegistrationFormEntity entity = getRegistrationFormEntity();

    // Validate user input
    RegistrationFormValidations validation = getRegistrationFormValidations(
      entity,
    );

    // If validation fails immediately update UI with error
    if (validation != RegistrationFormValidations.none) {
      _buildViewModel(registrationFormValidations: validation);
      return;
    }

    // Create authentication request model
    AuthRequest request = AuthRequest(
      email: entity.email.trim(),
      password: entity.password.trim(),
    );

    // Call Firebase registration service
    AuthResponse response = await _authService.register(request);

    // If registration is successful
    if (response.isSuccess) {
      // Update entity to mark submission as successful
      updateRegistrationFormEntity(entity.merge(isSubmitted: true));

      // Rebuild ViewModel to update UI
      _buildViewModel();
    } else {
      // Map Firebase error codes to application-level validations
      RegistrationFormValidations validation;

      switch (response.errorCode) {
        case 'email-already-in-use':
          validation = RegistrationFormValidations.emailAlreadyInUse;
          break;

        case 'weak-password':
          validation = RegistrationFormValidations.weakPassword;
          break;

        case 'invalid-email':
          validation = RegistrationFormValidations.email;
          break;

        case 'network-request-failed':
          validation = RegistrationFormValidations.networkError;
          break;

        default:
          validation = RegistrationFormValidations.unknownError;
      }

      _buildViewModel(registrationFormValidations: validation);
    }
  }

  void removeScope() {
    repository().delete(_scope);
  }

  void _buildViewModel({
    RegistrationFormValidations registrationFormValidations =
        RegistrationFormValidations.none,
  }) {
    RegistrationFormEntity entity = getRegistrationFormEntity();

    _viewModelCallback(
      RegistrationFormViewModel(
        email: entity.email,
        password: entity.password,
        isSubmitted: entity.isSubmitted,
        registrationFormValidations: registrationFormValidations,
      ),
    );
  }
}
