import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:learn_app/common/features/partners/add_partners/buyers/bloc/buyers_bloc.dart';
import 'package:learn_app/common/features/partners/add_partners/buyers/model/buyers_view_model.dart';
import 'package:learn_app/common/features/partners/add_partners/buyers/ui/buyers_screen.dart';
import 'package:learn_app/common/routes/routes.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'package:learn_app/utils/toast_message.dart';
import 'package:learn_app/utils/warning_bottom_sheet.dart';
import '../../../../../../utils/ono_loader.dart';

class BuyersPresenter
    extends Presenter<BuyersBloc, BuyersViewModel, BuyersScreen> {
  const BuyersPresenter({Key? key}) : super(key: key);

  @override
  BuyersScreen buildScreen(
    BuildContext context,
    BuyersBloc bloc,
    BuyersViewModel viewModel,
  ) {
    return BuyersScreen(
      viewModel: viewModel,

      onSearchTextChange: (text) {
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
          bloc.refreshEvent.launch();
        });
      },
    );
  }

  @override
  void onViewModelUpdate(
    BuildContext context,
    BuyersBloc bloc,
    BuyersViewModel viewModel,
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
