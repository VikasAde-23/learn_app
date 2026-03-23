import 'package:clean_framework/clean_framework.dart';

class RegistrationFormEntity extends Entity {
  final String email;
  final String password;
  final bool isSubmitted;

  RegistrationFormEntity({
    List<EntityFailure> errors = const [],
    this.email = '',
    this.password = '',
    this.isSubmitted = false,
  }) : super(errors: errors);

  @override
  List<Object> get props => [];

  @override
  RegistrationFormEntity merge({
    List<EntityFailure>? errors,
    String? email,
    String? password,
    bool? isSubmitted,
    bool? isPasswordVisible,
  }) {
    return RegistrationFormEntity(
      errors: errors ?? this.errors,
      email: email ?? this.email,
      password: password ?? this.password,
      isSubmitted: isSubmitted ?? this.isSubmitted,
    );
  }
}
