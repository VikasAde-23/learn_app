import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:learn_app/common/features/login_form/bloc/login_form_bloc.dart';
import 'package:learn_app/common/features/login_form/model/login_form_view_model.dart';
import 'package:learn_app/common/features/login_form/ui/login_form_screen.dart';
import 'package:learn_app/common/features/login_form/functions/login_form_functions.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/routes/routes.dart';
import 'package:learn_app/utils/ono_loader.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

class LoginFormPresenter
    extends Presenter<LoginFormBloc, LoginFormViewModel, LoginFormscreen> {
  const LoginFormPresenter({Key? key}) : super(key: key);

  @override
  LoginFormscreen buildScreen(
    BuildContext context,
    LoginFormBloc bloc,
    LoginFormViewModel viewModel,
  ) {
    return LoginFormscreen(
      viewModel: viewModel,
      emailOnChangedValue: bloc.updateEmailPipe.send,
      passwordOnChangedValue: bloc.updatePasswordPipe.send,
      registerTapCallback: () {
        //  Clear the data using the resetEvent
        bloc.resetDataEvent.launch();
        Navigator.pushNamed(context, LearnAppRoutes.registrationForm);
      },
      onSubmitCallBack: () {
        OnoLoader.show(context);
        bloc.submitEvent.launch();
      },
    );
  }

  @override
  void onViewModelUpdate(
    BuildContext context,
    LoginFormBloc bloc,
    LoginFormViewModel viewModel,
  ) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      OnoLoader.hide(context);

      if (viewModel.serviceStatus == ServiceStatus.failed) {}
      if (!viewModel.isLoginSuccessful &&
          viewModel.loginFormValidations != LoginFormValidations.none) {
        showLoginFormValidations(context, viewModel.loginFormValidations);
      }

      if (viewModel.isLoginSuccessful &&
          viewModel.serviceStatus == ServiceStatus.successful) {
        Navigator.pushNamed(context, LearnAppRoutes.resultScreen);
      }
    });
  }

  @override
  Widget buildLoadingScreen(BuildContext context) {
    return GenericProgressbar();
  }
}
