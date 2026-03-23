import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/features/login_form/model/login_form_entity.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';
import 'package:learn_app/utils/toast_message.dart';
import 'package:learn_app/utils/utils_validations.dart';

RepositoryScope getLoginFormScope() {
  RepositoryScope? scope = repository().containsScope<LoginFormEntity>();

  if (scope != null) {
    return scope;
  }

  return repository().create<LoginFormEntity>(
    LoginFormEntity(
      email: '',
      password: '',
      isLoginSuccessful: false,
      users: [],
    ),
    _notifySubscribers,
  );
}

void _notifySubscribers(LoginFormEntity entity) {}

LoginFormEntity getLoginFormEntity() {
  return repository().get(getLoginFormScope());
}

void updateLoginFormEntity(LoginFormEntity updatedEntity) {
  repository().update(getLoginFormScope(), updatedEntity);
}

LoginFormValidations getLoginFormValidations(LoginFormEntity entity) {
  String email = entity.email.trim();
  String password = entity.password.trim();

  if (email.isEmpty) {
    return LoginFormValidations.email;
  }

  String? emailError = UtilsValidations.validateEmail(email);
  if (emailError != null) {
    return LoginFormValidations.email;
  } else if (password.isEmpty) {
    return LoginFormValidations.password;
  } else if (password.length < 6) {
    return LoginFormValidations.passwordTooShort;
  }

  return LoginFormValidations.none;
}

void showLoginFormValidations(
  BuildContext context,
  LoginFormValidations loginFormValidations,
) {
  String message = '';

  switch (loginFormValidations) {
    case LoginFormValidations.email:
      message = "Please enter a valid email";
      break;

    case LoginFormValidations.password:
      // message = "Password must be at least 6 characters";
      message = " Please enter the Password";
      break;

    case LoginFormValidations.passwordTooShort:
      message = "Password must be at least 6 characters";
      break;

    case LoginFormValidations.userNotFound:
      message = "User not found. Please register first";
      break;

    case LoginFormValidations.wrongPassword:
      message = "Incorrect password";
      break;

    case LoginFormValidations.userDisabled:
      message = "This account has been disabled";
      break;

    case LoginFormValidations.tooManyRequests:
      message = "Too many attempts. Try again later";
      break;

    case LoginFormValidations.networkError:
      message = "Network error. Check your internet";
      break;

    case LoginFormValidations.unknownError:
      message = "Something went wrong";
      break;
    case LoginFormValidations.invalidCredential:
      message = "Invalid email or password";
      break;

    case LoginFormValidations.none:
      return;
  }
  if (message.isNotEmpty) {
    ToastMessage.showToastMessage(context: context, message: message);
  }
}
