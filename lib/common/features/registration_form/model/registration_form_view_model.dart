import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/enums.dart';

class RegistrationFormViewModel extends ViewModel {
  final String email;
  final String password;
  final RegistrationFormValidations registrationFormValidations;
  final bool isSubmitted;

  RegistrationFormViewModel({
    required this.email,
    required this.password,
    required this.registrationFormValidations,
    required this.isSubmitted,
  });
  @override
  List<Object?> get props => [];
} 
 