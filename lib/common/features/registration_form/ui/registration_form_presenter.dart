import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/features/registration_form/bloc/registration_form_bloc.dart';
import 'package:learn_app/common/features/registration_form/functions/registration_functions.dart';
import 'package:learn_app/common/features/registration_form/model/registration_form_view_model.dart';
import 'package:learn_app/common/features/registration_form/ui/registration_form_screen.dart';
import 'package:learn_app/utils/ono_loader.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

class RegistrationFormPresenter
    extends
        Presenter<
          RegistrationFormBloc,
          RegistrationFormViewModel,
          RegistrationFormScreen
        > {
  const RegistrationFormPresenter({Key? key}) : super(key: key);
  @override
  RegistrationFormScreen buildScreen(
    BuildContext context,
    RegistrationFormBloc bloc,
    RegistrationFormViewModel viewModel,
  ) {
    return RegistrationFormScreen(
      viewModel: viewModel,
      emailOnChangedValue: bloc.updateEmailPipe.send,
      passwordOnChangedValue: bloc.updatePasswordPipe.send,
      onSubmitCallBack: () {
        OnoLoader.show(context);
        bloc.submitEvent.launch();
      },
    );
  }

  @override
  void onViewModelUpdate(
    BuildContext context,
    RegistrationFormBloc bloc,
    RegistrationFormViewModel viewModel,
  ) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      OnoLoader.hide(context);

      if (viewModel.registrationFormValidations !=
          RegistrationFormValidations.none) {
        showRegistrationFormValidations(
          context,
          viewModel.registrationFormValidations,
        );
      }

      if (viewModel.isSubmitted &&
          viewModel.registrationFormValidations ==
              RegistrationFormValidations.none) {
        Navigator.pop(context);
      }
    });
  }

  @override
  Widget buildLoadingScreen(BuildContext context) {
    return GenericProgressbar();
  }
}
