import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:learn_app/utils/learn_app_text_field.dart';
import 'package:learn_app/utils/utils_validations.dart';

// A reusable password input field widget
class PasswordTextField extends StatefulWidget {
  // Callback triggered whenever the text value changes
  final Function(String) onChanged;
  // Controller used to manage and access the text field value
  final TextEditingController controller;
  // Optional input formatters to control or restrict text input
  final List<TextInputFormatter> inputFormatters;

  const PasswordTextField({
    Key? key,
    required this.onChanged,
    required this.controller,
    this.inputFormatters = const [],
  }) : super(key: key);

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  // Controls whether the password is visible or hidden
  // Default false password is hidden
  bool _isVisible = false;

  @override
  Widget build(BuildContext context) {
    return PriceInInput(
      // Controller that manages the text entered in the password field
      textEditingController: widget.controller,

      // Specifies that this text field is used for password input
      textFieldType: TextFieldType.password,

      // Optional input formatters applied to the text field
      inputFormatters: widget.inputFormatters,

      // Controls whether the text is obscured hidden or visible
      // If _isVisible is false, the password will be hidden
      obscureText: !_isVisible,

      // Icon button used to toggle password visibility
      suffixIcon: IconButton(
        icon: Icon(_isVisible ? Icons.visibility : Icons.visibility_off),
        onPressed: () {
          // Toggle password visibility state and rebuild the widget
          setState(() {
            _isVisible = !_isVisible;
          });
        },
      ),

      // Callback triggered whenever the user changes the text
      onChangedCallBack: widget.onChanged,

      // Validator used to validate the password input
      // Uses a utility method from Utils
      validatorCallBack: (value) {
        return value != null ? UtilsValidations.validatePassword(value) : null;
      },
    );
  }
}
