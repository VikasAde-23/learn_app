import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:learn_app/common/features/partners/add_partners/transporters/bloc/transporters_bloc.dart';
import 'package:learn_app/common/features/partners/add_partners/transporters/model/transporters_view_model.dart';
import 'package:learn_app/common/features/partners/add_partners/transporters/ui/transporters_screen.dart';
import 'package:learn_app/common/routes/routes.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'package:learn_app/utils/ono_loader.dart';
import 'package:learn_app/utils/toast_message.dart';
import 'package:learn_app/utils/warning_bottom_sheet.dart';

class TransportersPresenter
    extends
        Presenter<TransportersBloc, TransportersViewModel, TransportersScreen> {
  const TransportersPresenter({Key? key}) : super(key: key);

  @override
  TransportersScreen buildScreen(
    BuildContext context,
    TransportersBloc bloc,
    TransportersViewModel viewModel,
  ) {
    return TransportersScreen(
      viewModel: viewModel,

      onEditPartner: (id) async {
        await bloc.editPartnerPipe.send(id);
        Navigator.pushNamed(context, LearnAppRoutes.addPartners).then((value) {
          bloc.refreshEvent.launch();
          if (value == true) {
            ToastMessage.showSuccessToastMessage(
              context: context,
              description: "Partner Updated",
            );
          }
        });
      },

      onDeletePartner: (id) {
        getWarningBottomSheet(
          context,

          warningHeaderText:
              "Are you sure you want to delete this partner permanently?",
          warningContentText:
              "Please note that all bills, ledgers and other partner related data will be permanently deleted and you cannot reverse it?",

          onPositiveActionCallBack: () {
            Navigator.pop(context); //  close bottom sheet
            OnoLoader.show(context); //  optional loader
            bloc.deletePartnerPipe.send(id); //  delete
          },

          onNegativeActionCallBack: () {
            Navigator.pop(context); //  just close
          },
        );
      },

      onTapCallBack: () {
        bloc.updatePartnerEditStatusEvent.launch();

        Navigator.pushNamed(context, LearnAppRoutes.addPartners).then((_) {
          bloc.refreshEvent.launch();
        });
      },

      onSearchTextChange: (String text) {
        bloc.searchTextPipe.send(text);
      },
    );
  }

  @override
  void onViewModelUpdate(
    BuildContext context,
    TransportersBloc bloc,
    TransportersViewModel viewModel,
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
