import 'package:flutter/material.dart';

extension TextEditingControllerValue on String {
  TextEditingController toTextController() {
    return TextEditingController(text: this);
  }
}
