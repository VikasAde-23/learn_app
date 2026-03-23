import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/extensions/text_field_extensions.dart';
import 'package:learn_app/common/features/registration_form/model/registration_form_view_model.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/buttons.dart';
import 'package:learn_app/utils/generic_text_field.dart';
import 'package:learn_app/utils/password_text_field.dart';
import 'package:learn_app/utils/learn_app_bar.dart';
import 'package:learn_app/utils/learn_app_text_field.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'package:learn_app/utils/texts.dart';
import 'package:learn_app/utils/result_primary_card.dart';

class RegistrationFormScreen extends Screen {
  final RegistrationFormViewModel viewModel;
  final Function(String) emailOnChangedValue;
  final Function(String) passwordOnChangedValue;
  final VoidCallback onSubmitCallBack;

  const RegistrationFormScreen({
    Key? key,
    required this.viewModel,
    required this.emailOnChangedValue,
    required this.passwordOnChangedValue,
    required this.onSubmitCallBack,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return Scaffold(
      backgroundColor: backGroundColor,
      appBar: LearnAppBarWithSingleTitle(
        context,
        header: 'Registration',
        isBack: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ContentSpaceWidget(),
              _buildEmail(),
              ContentSpaceWidget(),
              _buildPassword(),
              ContentSpaceWidget(),
              ContentSpaceWidget(),
              SecondaryButton(title: "Submit", onTap: onSubmitCallBack),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmail() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleText(title: 'Enter Your Email ID', isMandatory: true),
        const SizedBox(height: 5),
        GenericTextField(
          textFieldType: TextFieldType.email,
          textOnChangedValue: emailOnChangedValue,
          textEditingController: viewModel.email.toTextController(),
        ),
      ],
    );
  }

  Widget _buildPassword() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleText(title: 'Enter Your Password', isMandatory: true),
        const SizedBox(height: 5),
        PasswordTextField(
          controller: viewModel.password.toTextController(),
          onChanged: passwordOnChangedValue,
        ),
      ],
    );
  }
}
