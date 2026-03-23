import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/features/registration_form/bloc/registration_form_bloc.dart';
import 'package:learn_app/common/features/registration_form/ui/registration_form_presenter.dart';

class RegistrationFormFeature extends StatelessWidget {
  const RegistrationFormFeature({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocProvider<RegistrationFormBloc>(
      child: RegistrationFormPresenter(),
      create: (_) => RegistrationFormBloc(),
    );
  }
} 
