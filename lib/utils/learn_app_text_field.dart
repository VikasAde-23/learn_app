import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:learn_app/theme/learn_app_theme.dart';

enum TextFieldType {
  none,
  email,
  password,
  state,
  pincode,
  openBalance,
  district,
  addressLine,
  aadhar,
  shortName,
  clientName,
  phoneNumber,
  initialName,
  name,
  vehicleNumber,
  vehicleType,
  address,
  landmark,
  openingBalance,
  bankAccountNumber,
  ifscCode,
}

OutlineInputBorder focusedBorder({Color? color}) {
  return OutlineInputBorder(
    borderRadius: const BorderRadius.all(Radius.circular(5.0)),
    borderSide: BorderSide(width: 1.0, color: color ?? priceBorderColor),
  );
}

OutlineInputBorder disabledBorder() {
  return OutlineInputBorder(
    borderRadius: const BorderRadius.all(Radius.circular(5.0)),
    borderSide: BorderSide(width: 1.0, color: whiteColor),
  );
}

OutlineInputBorder errorBorder() {
  return OutlineInputBorder(
    borderRadius: const BorderRadius.all(Radius.circular(5.0)),
    borderSide: BorderSide(width: 1.0, color: errorColor),
  );
}

InputDecoration buildTextFieldDecoration({
  required String hintText,
  required String errorText,
  bool showStarMark = true,
  double padding = 16,
  bool borderIsEnabled = true,
  required BuildContext context,
  bool prefix = false,
  int errorMaxLines = 1,
  bool isChangeBorderColor = false,
  String? helperText,
}) {
  return InputDecoration(
    fillColor: whiteColor,
    filled: true,
    isDense: true,
    hintText: hintText,
    counterText: '',
    hintStyle: Theme.of(
      context,
    ).textTheme.displayMedium!.copyWith(color: greyWhiteColor),
    // contentPadding:
    // const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
    errorMaxLines: errorMaxLines,
    helperText: helperText ?? ' ',
    helperStyle: Theme.of(
      context,
    ).textTheme.bodyLarge!.copyWith(color: blackColor),
    disabledBorder: !borderIsEnabled ? disabledBorder() : null,
    // contentPadding: EdgeInsets.only(top: padding, bottom: padding),
    contentPadding: EdgeInsets.all(15),
    errorBorder: isChangeBorderColor ? null : errorBorder(),
    focusedErrorBorder: isChangeBorderColor ? null : errorBorder(),
    border: focusedBorder(color: priceBorderColor),
    focusedBorder: focusedBorder(color: priceBorderColor),
    enabledBorder: focusedBorder(color: priceBorderColor),
  );
}

class PriceInInput extends StatelessWidget {
  final TextFieldType textFieldType;
  final TextEditingController textEditingController;
  final FocusNode? focusNode;
  final String displayErrorMessage;
  final Function(String) onChangedCallBack;
  final Function(String?) validatorCallBack;
  final bool showError;
  final bool showHintText;
  final bool isEnabled;
  final List<TextInputFormatter> inputFormatters;
  final bool obscureText;
  final Widget? suffixIcon;

  PriceInInput({
    Key? key,
    required this.textFieldType,
    required this.textEditingController,
    this.focusNode,
    this.displayErrorMessage = '',
    required this.onChangedCallBack,
    this.showError = false,
    this.showHintText = true,
    this.isEnabled = true,
    required this.validatorCallBack,
    this.inputFormatters = const [],
    this.obscureText = false,
    this.suffixIcon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (textFieldType) {
      case TextFieldType.email:
        return _buildEmailTextField(context);

      case TextFieldType.password:
        return _buildPasswordTextField(context);

      case TextFieldType.none:
        return _buildDefaultTextField(context);

      case TextFieldType.address:
        return _buildAddressTextField(context);

      case TextFieldType.openingBalance:
        return _buildOpeningBalanceTextField(context);

      case TextFieldType.bankAccountNumber:
        return _buildBankAccountNumberField(context);
        
        case TextFieldType.phoneNumber:
  return _buildPhoneNumberField(context);

      case TextFieldType.state:
      case TextFieldType.vehicleNumber:
      case TextFieldType.vehicleType:
      case TextFieldType.pincode:
      case TextFieldType.openBalance:
      case TextFieldType.district:
      case TextFieldType.addressLine:
      case TextFieldType.aadhar:
      case TextFieldType.shortName:
      case TextFieldType.clientName:
      // case TextFieldType.phoneNumber:
      case TextFieldType.initialName:
      case TextFieldType.name:
      case TextFieldType.ifscCode:
      case TextFieldType.landmark:
        return _buildDefaultTextField(context);
    }
  }

  Widget _buildBankAccountNumberField(BuildContext context) {
    return TextFormField(
      focusNode: focusNode,
      controller: textEditingController,
      enabled: isEnabled,
      keyboardType: TextInputType.number,
      decoration: buildTextFieldDecoration(
        hintText: '',
        errorText: displayErrorMessage,
        context: context,
      ),
      onChanged: onChangedCallBack,
      validator: (String? text) {
        return validatorCallBack(text);
      },
      autovalidateMode: AutovalidateMode.onUserInteraction,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        ...inputFormatters,
      ],
      obscureText: obscureText,
      style: Theme.of(
        context,
      ).textTheme.displayMedium!.copyWith(color: blackGrey),
    );
  }

  Widget _buildOpeningBalanceTextField(BuildContext context) {
    return TextFormField(
      focusNode: focusNode,
      controller: textEditingController,
      enabled: isEnabled,
      keyboardType: TextInputType.number,
      decoration: buildTextFieldDecoration(
        errorText: displayErrorMessage,
        hintText: '',
        context: context,
      ),
      onChanged: onChangedCallBack,
      validator: (String? text) {
        return validatorCallBack(text);
      },
      style: Theme.of(
        context,
      ).textTheme.displayMedium!.copyWith(color: blackGrey),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[0-9-.]'))],
    );
  }

  Widget _buildAddressTextField(context) {
    return TextFormField(
      focusNode: focusNode,
      controller: textEditingController,
      maxLines: 3,
      decoration: buildTextFieldDecoration(
        errorText: displayErrorMessage,
        hintText: '',
        context: context,
      ),
      onChanged: onChangedCallBack,
      autocorrect: false,
      enableSuggestions: false,
      style: Theme.of(
        context,
      ).textTheme.displayMedium!.copyWith(color: blackGrey),
      autovalidateMode: AutovalidateMode.onUserInteraction,
    );
  }

  Widget _buildPasswordTextField(BuildContext context) {
    return TextFormField(
      controller: textEditingController,
      enabled: isEnabled,
      obscureText: obscureText,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: buildTextFieldDecoration(
        hintText: '',
        errorText: displayErrorMessage,
        context: context,
      ).copyWith(suffixIcon: suffixIcon),
      onChanged: onChangedCallBack,
      validator: (String? text) {
        return validatorCallBack(text);
      },
      style: Theme.of(
        context,
      ).textTheme.displaySmall!.copyWith(color: blackGrey),
    );
  }

  Widget _buildEmailTextField(BuildContext context) {
    return TextFormField(
      controller: textEditingController,
      enabled: isEnabled,
      keyboardType: TextInputType.emailAddress,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: buildTextFieldDecoration(
        hintText: '',
        errorText: displayErrorMessage,
        context: context,
      ),
      onChanged: onChangedCallBack,
      validator: (String? text) {
        return validatorCallBack(text);
      },
      style: Theme.of(
        context,
      ).textTheme.displaySmall!.copyWith(color: blackGrey),
    );
  }

  // Widget _buildDefaultTextField(context) {
  //   return TextFormField(
  //     focusNode: focusNode,
  //     controller: textEditingController,
  //     decoration: buildTextFieldDecoration(
  //       errorText: displayErrorMessage,
  //       hintText: '',
  //       context: context,
  //     ),
  //     // onChanged: validatorCallBack,
  //       onChanged: onChangedCallBack,
  //     autocorrect: false,
  //     enableSuggestions: false,
  //     style: Theme.of(
  //       context,
  //     ).textTheme.displayMedium!.copyWith(color: blackGrey),
  //     // autovalidateMode: AutovalidateMode.disabled,
  //       autovalidateMode: AutovalidateMode.onUserInteraction,
  //   );
  // }


Widget _buildPhoneNumberField(BuildContext context) {
  return TextFormField(
    focusNode: focusNode,
    controller: textEditingController,
    enabled: isEnabled,

    keyboardType: TextInputType.number,

    decoration: buildTextFieldDecoration(
      errorText: displayErrorMessage,
      hintText: '',
      context: context,
    ),

    onChanged: onChangedCallBack,
    validator: (String? text) {
      return validatorCallBack(text);
    },

    autovalidateMode: AutovalidateMode.onUserInteraction,

    inputFormatters: [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(10),
    ],

    style: Theme.of(context)
        .textTheme
        .displayMedium!
        .copyWith(color: blackGrey),
  );
}
  Widget _buildDefaultTextField(context) {
    return TextFormField(
      focusNode: focusNode,
      controller: textEditingController,
      decoration: buildTextFieldDecoration(
        errorText: displayErrorMessage,
        hintText: '',
        context: context,
      ),
      onChanged: onChangedCallBack,
      validator: (String? text) {
        return validatorCallBack(text);
      },
      autocorrect: false,
      enableSuggestions: false,
      style: Theme.of(
        context,
      ).textTheme.displayMedium!.copyWith(color: blackGrey),
      autovalidateMode: AutovalidateMode.onUserInteraction,
    );
  }
}
