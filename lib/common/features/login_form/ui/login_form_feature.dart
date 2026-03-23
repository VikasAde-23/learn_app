import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/features/login_form/bloc/login_form_bloc.dart';
import 'package:learn_app/common/features/login_form/ui/login_form_presenter.dart';

class LoginFormFeature extends StatelessWidget {
  const LoginFormFeature({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocProvider<LoginFormBloc>(
      child: LoginFormPresenter(),
      create: (_) => LoginFormBloc(),
    );
  }
}
 