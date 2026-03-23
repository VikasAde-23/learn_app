import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:learn_app/common/features/partners/add_partners/sellers%20/bloc/sellers_bloc.dart';
import 'package:learn_app/common/features/partners/add_partners/sellers%20/model/sellers_view_model.dart';
import 'package:learn_app/common/features/partners/add_partners/sellers%20/ui/sellers_screen.dart';
import 'package:learn_app/common/routes/routes.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'package:learn_app/utils/ono_loader.dart';
import 'package:learn_app/utils/toast_message.dart';
import 'package:learn_app/utils/warning_bottom_sheet.dart';

class SellersPresenter
    extends Presenter<SellersBloc, SellersViewModel, SellersScreen> {
  const SellersPresenter({Key? key}) : super(key: key);

  @override
  SellersScreen buildScreen(
    BuildContext context,
    SellersBloc bloc,
    SellersViewModel viewModel,
  ) {
    return SellersScreen(
      viewModel: viewModel,
      onSearchTextChange: (String text) {
        bloc.searchTextPipe.send(text);
      },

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
          // When returning from the form, tell the bloc to rebuild the list
          bloc.refreshEvent.launch();
        });
      },
    );
  }

  @override
  void onViewModelUpdate(
    BuildContext context,
    SellersBloc bloc,
    SellersViewModel viewModel,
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
