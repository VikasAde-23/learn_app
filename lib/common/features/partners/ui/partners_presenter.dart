import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:learn_app/common/features/partners/bloc/partners_bloc.dart';
import 'package:learn_app/common/features/partners/model/partners_view_model.dart';
import 'package:learn_app/common/features/partners/ui/partners_screen.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'package:learn_app/utils/ono_loader.dart';

class PartnersPresenter
    extends Presenter<PartnersBloc, PartnersViewModel, PartnersScreen> {
  const PartnersPresenter({Key? key}) : super(key: key);

  @override
  PartnersScreen buildScreen(
    BuildContext context,
    PartnersBloc bloc,
    PartnersViewModel viewModel,
  ) {
    return PartnersScreen(
      viewModel: viewModel,
      onTapSelectedTab: (int value) {
        bloc.updateSelectedTabPipe.send(value);
      },
    );
  }

  @override
  void onViewModelUpdate(
    BuildContext context,
    PartnersBloc bloc,
    PartnersViewModel viewModel,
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
