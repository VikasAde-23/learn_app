import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/enums.dart';

class LoginFormViewModel extends ViewModel {
  final String email;
  final String password;
  final LoginFormValidations loginFormValidations;
  final bool isLoginSuccessful;
  final ServiceStatus serviceStatus;

  LoginFormViewModel({
    this.email = '',
    this.password = '',
    this.loginFormValidations = LoginFormValidations.none,
    this.isLoginSuccessful = false,
    this.serviceStatus = ServiceStatus.none,
  });

  @override
  List<Object?> get props => [];
}
