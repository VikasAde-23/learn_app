import 'package:flutter/material.dart';

GlobalKey<FormState> getFormKey() {
  //For textField validations
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  return _formKey;
}

bool getValidationStatus(GlobalKey<FormState> globalKey) {
  if (globalKey.currentState != null) {
    if (globalKey.currentState!.validate()) {
      globalKey.currentState?.save();
      return true;
    }
  }
  return false;
}
