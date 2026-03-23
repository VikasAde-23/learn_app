import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

class SearchBarTextField extends StatelessWidget {
  final Function(String) onChangedCallBack;
  final String? hintText;
  final bool isBorder;
  final VoidCallback? closeIconCallBack;
  final bool isElevation;
  final TextEditingController? controller;

  const SearchBarTextField({
    Key? key,
    required this.onChangedCallBack,
    this.hintText,
    this.isBorder = true,
    this.closeIconCallBack,
    this.isElevation = false,
    this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: isElevation ? 5 : 0,
      child: Container(
        decoration: BoxDecoration(
          border: isBorder ? Border.all(color: priceInputBorderColor) : null,
          color: whiteColor,
          borderRadius: BorderRadius.circular(4),
        ),
        child: TextField(
          enabled: true,
          controller: controller,
          onChanged: onChangedCallBack,
          textCapitalization: TextCapitalization.sentences,
          keyboardType: TextInputType.text,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium!.copyWith(color: headLine1Color),
          decoration: InputDecoration(
            hintText: hintText ?? "",
            hintStyle: Theme.of(
              context,
            ).textTheme.headlineMedium!.copyWith(color: hideGreyColor),
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            suffixIcon: _buildCloseIcon(),
            contentPadding: EdgeInsets.only(top: 15),
            prefixIcon: Icon(Icons.search, color: headLine2Color, size: 32),
          ),
        ),
      ),
    );
  }

  _buildCloseIcon() {
    if (closeIconCallBack != null) {
      return InkWell(
        onTap: closeIconCallBack,
        child: Container(
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: priceInputBorderColor)),
          ),
          child: Icon(Icons.close, color: headLine2Color),
        ),
      );
    }
    return const IgnorePointer();
  }
}

class PartySelectionSearchBarTextField extends StatefulWidget {
  final Function(String) onChangedCallBack;
  final String? hintText;
  final bool isBorder;
  final VoidCallback? closeIconCallBack;
  final String featureName;
  final bool isElevation;
  final TextEditingController? textEditingController;
  final bool isShowCloseIcon;
  final bool isKeyBoardCloseCallBack;

  const PartySelectionSearchBarTextField({
    Key? key,
    required this.onChangedCallBack,
    this.hintText,
    this.isBorder = true,
    this.closeIconCallBack,
    required this.featureName,
    this.isElevation = false,
    this.textEditingController,
    this.isShowCloseIcon = true,
    this.isKeyBoardCloseCallBack = true,
  }) : super(key: key);

  @override
  State<PartySelectionSearchBarTextField> createState() =>
      _PartySelectionSearchBarTextFieldState();
}

class _PartySelectionSearchBarTextFieldState
    extends State<PartySelectionSearchBarTextField> {
  late StreamSubscription<bool> keyboardSubscription;
  late TextEditingController _textController;
  @override
  void initState() {
    super.initState();
    KeyboardVisibilityController keyboardVisibilityController =
        KeyboardVisibilityController();
    if (widget.textEditingController != null) {
      if (widget.textEditingController!.text == '0.0') {
        _textController = TextEditingController();
      } else {
        _textController = widget.textEditingController!;
      }
    } else {
      _textController = TextEditingController();
    }

    // Subscribe
    keyboardSubscription = keyboardVisibilityController.onChange.listen(
      _keyboardVisibilityControllerOnChange,
    );
  }

  void _keyboardVisibilityControllerOnChange(bool visible) {
    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!visible) {
      if (!currentFocus.hasPrimaryFocus) {
        FocusManager.instance.primaryFocus?.unfocus();
      }
    }
  }

  @override
  void dispose() {
    keyboardSubscription.cancel();
    _textController.dispose();
    super.dispose();
  }

  // @override
  // void didUpdateWidget(covariant PartySelectionSearchBarTextField oldWidget) {
  //   if (widget.textEditingController?.text !=
  //       oldWidget.textEditingController?.text) {
  //     _textController = widget.textEditingController!;
  //   }
  //   super.didUpdateWidget(oldWidget);
  // }

  @override
  void didUpdateWidget(covariant PartySelectionSearchBarTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    final newText = widget.textEditingController?.text ?? '';
    if (newText != _textController.text) {
      _textController.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: newText.length),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FormField(
      builder: (FormFieldState formFieldState) {
        return Focus(
          onFocusChange: (bool value) {
            _onFocusChange(value, formFieldState);
          },
          child: Card(
            margin: EdgeInsets.zero,
            elevation: widget.isElevation ? 5 : 0,
            child: Container(
              decoration: BoxDecoration(
                border: widget.isBorder
                    ? Border.all(color: priceInputBorderColor)
                    : null,
                color: whiteColor,
                borderRadius: BorderRadius.circular(4),
              ),
              child: TextField(
                controller: _textController,
                enabled: true,
                onChanged: (String value) {
                  _onChangedCallBack(value, formFieldState);
                },
                textCapitalization: TextCapitalization.sentences,
                keyboardType: TextInputType.text,
                style: Theme.of(
                  context,
                ).textTheme.headlineMedium!.copyWith(color: headLine1Color),
                decoration: InputDecoration(
                  hintText: widget.hintText ?? "",
                  hintStyle: Theme.of(
                    context,
                  ).textTheme.headlineMedium!.copyWith(color: greyWhiteColor),
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  suffixIcon: _buildCloseIcon(formFieldState),
                  contentPadding: EdgeInsets.only(top: 15),
                  prefixIcon: Icon(
                    Icons.search,
                    color: headLine2Color,
                    size: 32,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _onChangedCallBack(String value, FormFieldState formFieldState) {
    widget.onChangedCallBack(value);
    formFieldState.didChange(value);
  }

  void _onFocusChange(bool value, FormFieldState formFieldState) {
    if (!value && !formFieldState.hasError) {
      if (formFieldState.value != null) {
        if (widget.isKeyBoardCloseCallBack) {
          widget.onChangedCallBack('');
        }
      }
    }
  }

  Widget _buildCloseIcon(FormFieldState formFieldState) {
    // if (widget.closeIconCallBack != null) {
    if (_textController.text.isNotEmpty) {
      return InkWell(
        onTap: () {
          widget.onChangedCallBack('');
          _textController.text = '';
          formFieldState.didChange('');
        },
        child: Container(
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: priceInputBorderColor)),
          ),
          child: widget.isShowCloseIcon
              ? Icon(Icons.close, color: headLine2Color)
              : Padding(
                  padding: const EdgeInsets.only(top: 12.0),
                  child: GenericTextWithStyle(
                    text: 'Clear',
                    textAlign: TextAlign.center,
                    textStyle: Theme.of(
                      context,
                    ).textTheme.headlineMedium!.copyWith(color: redColor),
                  ),
                ),
        ),
      );
    }
    return const IgnorePointer();
  }
}
