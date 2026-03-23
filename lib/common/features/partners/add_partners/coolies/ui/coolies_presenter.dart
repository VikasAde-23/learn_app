import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:learn_app/common/features/partners/add_partners/coolies/bloc/coolies_bloc.dart';
import 'package:learn_app/common/features/partners/add_partners/coolies/model/coolies_view_model.dart';
import 'package:learn_app/common/features/partners/add_partners/coolies/ui/coolies_screen.dart';
import 'package:learn_app/common/routes/routes.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'package:learn_app/utils/ono_loader.dart';
import 'package:learn_app/utils/toast_message.dart';
import 'package:learn_app/utils/warning_bottom_sheet.dart';

class CooliesPresenter
    extends Presenter<CooliesBloc, CooliesViewModel, CooliesScreen> {
  const CooliesPresenter({Key? key}) : super(key: key);

  @override
  CooliesScreen buildScreen(
    BuildContext context,
    CooliesBloc bloc,
    CooliesViewModel viewModel,
  ) {
    return CooliesScreen(
      viewModel: viewModel,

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
    CooliesBloc bloc,
    CooliesViewModel viewModel,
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
