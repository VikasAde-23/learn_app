import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';
import 'package:learn_app/utils/toast_message.dart';
import 'package:learn_app/utils/utils_validations.dart';
import '../model/registration_form_entity.dart';

RepositoryScope getRegistrationFormScope() {
  RepositoryScope? scope = repository().containsScope<RegistrationFormEntity>();

  if (scope != null) {
    return scope;
  }

  return repository().create<RegistrationFormEntity>(
    RegistrationFormEntity(),
    _notifySubscribers,
  );
}

void _notifySubscribers(entity) {}

RegistrationFormEntity getRegistrationFormEntity() {
  return repository().get(getRegistrationFormScope());
}

void updateRegistrationFormEntity(RegistrationFormEntity updatedEntity) {
  repository().update(getRegistrationFormScope(), updatedEntity);
}

RegistrationFormValidations getRegistrationFormValidations(
  RegistrationFormEntity entity,
) {
  String email = entity.email.trim();
  String password = entity.password.trim();

  RegistrationFormValidations registrationFormValidations =
      RegistrationFormValidations.none;

  if (email.isEmpty) {
    registrationFormValidations = RegistrationFormValidations.email;
  } else if (UtilsValidations.validateEmail(email) != null) {
    registrationFormValidations = RegistrationFormValidations.email;
  } else if (password.isEmpty) {
    registrationFormValidations = RegistrationFormValidations.passwordEmpty;
  } else if (password.length < 6) {
    registrationFormValidations = RegistrationFormValidations.passwordTooShort;
  }

  return registrationFormValidations;
}

void showRegistrationFormValidations(
  BuildContext context,
  RegistrationFormValidations validation,
) {
  String message = '';
  switch (validation) {
    case RegistrationFormValidations.email:
      message = "Please enter a valid email";
      break;

    case RegistrationFormValidations.passwordEmpty:
      message = "Please enter your password";
      break;

    case RegistrationFormValidations.passwordTooShort:
      message = "Password must be at least 6 characters";
      break;

    case RegistrationFormValidations.emailAlreadyInUse:
      message = "Email already registered. Please login instead.";
      break;

    case RegistrationFormValidations.weakPassword:
      message = "Password is too weak";
      break;

    case RegistrationFormValidations.networkError:
      message = "Network error. Please check your internet";
      break;

    case RegistrationFormValidations.unknownError:
      message = "Something went wrong. Please try again";
      break;

    case RegistrationFormValidations.none:
      return;
  }

  ToastMessage.showToastMessage(context: context, message: message);
}
