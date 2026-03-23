import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:learn_app/common/features/result_screen/bloc/result_screen_bloc.dart';
import 'package:learn_app/common/features/result_screen/model/result_screen_viewmodel.dart';
import 'package:learn_app/common/features/result_screen/ui/result_screen_screen.dart';
import 'package:learn_app/common/routes/routes.dart';
import 'package:learn_app/utils/ono_loader.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

class ResultScreenPresenter
    extends
        Presenter<ResultScreenBloc, ResultScreenViewModel, ResultScreenScreen> {
  const ResultScreenPresenter({Key? key}) : super(key: key);

  @override
  ResultScreenScreen buildScreen(
    BuildContext context,
    ResultScreenBloc bloc,
    ResultScreenViewModel viewModel,
  ) {
    return ResultScreenScreen(
      viewModel: viewModel,
      onLogout: () async {
        await bloc.logoutEvent.launch();

        Navigator.pushNamedAndRemoveUntil(
          context,
          LearnAppRoutes.loginForm,
          (route) => false,
        );
      },
      partnerTapCallback: () {
        Navigator.pushNamed(context, LearnAppRoutes.partners);
      },
    );
  }

  @override
  void onViewModelUpdate(
    BuildContext context,
    ResultScreenBloc bloc,
    ResultScreenViewModel viewModel,
  ) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      OnoLoader.hide(context);
    });
  }

  @override
  Widget buildLoadingScreen(BuildContext context) {
    return GenericProgressbar();
  }
}
