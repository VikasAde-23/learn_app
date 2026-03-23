import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:learn_app/utils/learn_app_text_field.dart';
import 'package:learn_app/utils/utils_validations.dart';

class GenericTextField extends StatefulWidget {
  final Function(String) textOnChangedValue;
  final TextEditingController textEditingController;
  final TextFieldType textFieldType;
  final String hintText;
  final bool isEnabled;
  final bool isMandate;

  final List<TextInputFormatter> inputFormatters;

  const GenericTextField({
    Key? key,
    required this.textOnChangedValue,
    required this.textEditingController,
    this.textFieldType = TextFieldType.none,
    this.hintText = "",
    this.isEnabled = true,
    this.inputFormatters = const [],
    this.isMandate = false,
  }) : super(key: key);

  @override
  State<GenericTextField> createState() => _GenericTextFieldState();
}

class _GenericTextFieldState extends State<GenericTextField> {
  late TextEditingController _textController;

  @override
  void initState() {
    super.initState();

    // If initial value is 0.0 create local controller
    if (widget.textEditingController.text == '0.0') {
      _textController = TextEditingController();
    } else {
      _textController = widget.textEditingController;
    }
  }

  @override
  void dispose() {
    // Dispose only if controller created locally
    if (_textController != widget.textEditingController) {
      _textController.dispose();
    }
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant GenericTextField oldWidget) {
    // Update controller reference if parent passes new controller
    if (widget.textEditingController != oldWidget.textEditingController) {
      _textController = widget.textEditingController;
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return FormField(
      builder: (FormFieldState formFieldState) {
        return Focus(
          onFocusChange: (bool value) {
            _onFocusChange(value, formFieldState);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PriceInInput(
                inputFormatters: widget.inputFormatters,
                textEditingController: _textController,
                textFieldType: widget.textFieldType,
                onChangedCallBack: (String text) {
                  _onChangedCallBack(text, formFieldState);
                },
                validatorCallBack: (String? value) {
                  return valueValidator(value);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _onChangedCallBack(String value, FormFieldState formFieldState) {
    widget.textOnChangedValue(value);
    formFieldState.didChange(value);
  }

  void _onFocusChange(bool value, FormFieldState formFieldState) {
    if (!value && !formFieldState.hasError) {
      if (formFieldState.value != null) {
        widget.textOnChangedValue(formFieldState.value);
      }
    }
  }

  String? valueValidator(String? value) {
    if (value == null) return null;

    return _getErrorText(textFieldType: widget.textFieldType, inputText: value);
  }

  // String? valueValidator(String? value) {
  //   if (value == null) return null;

  //   return _getErrorText(textFieldType: widget.textFieldType, inputText: value);
  // }

  // String? _getErrorText({
  //   required TextFieldType textFieldType,
  //   required String inputText,
  // }) {
  //   switch (textFieldType) {
  //     case TextFieldType.email:
  //       return UtilsValidations.validateEmail(inputText);

  //     case TextFieldType.password:
  //       return UtilsValidations.validatePassword(inputText);

  //     default:
  //       return null;
  //   }
  // }

  String? _getErrorText({
    required TextFieldType textFieldType,
    required String inputText,
  }) {
    switch (textFieldType) {
      case TextFieldType.phoneNumber:
        return UtilsValidations.validateMobileNumber(inputText);

      case TextFieldType.initialName:
        return UtilsValidations.validateShortName(inputText);

      case TextFieldType.name:
        return UtilsValidations.validateName(inputText);

      case TextFieldType.aadhar:
        if (inputText.isNotEmpty) {
          return UtilsValidations.validateAadhar(inputText);
        }
        return null;

      case TextFieldType.email:
        return UtilsValidations.validateEmail(inputText);

      case TextFieldType.password:
        return UtilsValidations.validatePassword(inputText);
      case TextFieldType.vehicleNumber:
        return UtilsValidations.validateVehicleNumber(inputText);

      default:
        return null;
    }
  }
}
