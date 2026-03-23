import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/extensions/bill_settings_extensions.dart';
import 'package:learn_app/common/extensions/date_extensions.dart';
import 'package:learn_app/common/features/partners/add_partners/functions/add_partners_functions.dart';
import 'package:learn_app/common/features/partners/add_partners/bloc/add_partners_bloc.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_view_model.dart';
import 'package:learn_app/common/features/partners/add_partners/ui/add_partners_screen.dart';
import 'package:learn_app/utils/learn_app_text_field.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'package:learn_app/utils/ono_loader.dart';
import 'package:learn_app/utils/toast_message.dart';

class AddPartnersPresenter
    extends
        Presenter<AddPartnersBloc, AddPartnersViewModel, AddPartnersScreen> {
  const AddPartnersPresenter({Key? key}) : super(key: key);

  @override
  AddPartnersScreen buildScreen(
    BuildContext context,
    AddPartnersBloc bloc,
    AddPartnersViewModel viewModel,
  ) {
    return AddPartnersScreen(
      viewModel: viewModel,

      onSaveTapCallBack: () {
        OnoLoader.show(context);
        bloc.onSaveTapEvent.launch();
      },

      // profile image change
      onProfileImageChange: (String image) {
        bloc.updateProfilePicPipe.send(image);
      },

      // text field update
      onValueChangedUpdate: (TextFieldType textFieldType, String value) {
        bloc.onUpdateChangedValuePipe.send({textFieldType, value});
      },

      // partner type update
      onUpdatePartnerType: (PartnersType partnersType) {
        bloc.onUpdatePartnerTypePipe.send(partnersType);
      },

      // date update
      onUpdateSelectedDate: (Map date) {
        _onUpdateSelectedDate(date, context, bloc, viewModel);
      },
    );
  }

  @override
  void onViewModelUpdate(
    BuildContext context,
    AddPartnersBloc bloc,
    AddPartnersViewModel viewModel,
  ) {
    _handleServiceStatus(context, viewModel);
  }

  @override
  Widget buildLoadingScreen(BuildContext context) {
    return GenericProgressbar();
  }

  // date validation

  void _onUpdateSelectedDate(
    Map date,
    BuildContext context,
    AddPartnersBloc bloc,
    AddPartnersViewModel viewModel,
  ) {
    DateTime selectedDate = date['fromDate'];

    bool isValid = isFeatureEnable(
      selectedDate.toString(),
      viewModel.editBillDateSetting.getBillDateDifference(),
    );

    if (isValid) {
      bloc.onUpdateSelectedDatePipe.send(selectedDate);
    } else {
      ToastMessage.showToastMessage(
        context: context,
        message:
            "Select date from past ${viewModel.editBillDateSetting.getBillDateDifference()} days only",
      );
    }
  }

  // service status handling
  void _handleServiceStatus(
    BuildContext context,
    AddPartnersViewModel viewModel,
  ) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      // Hide Loader
      OnoLoader.hide(context);

      // Validation Message
      showAddPartnerValidation(context, viewModel.addPartnerValidation);

      // Success
      if (viewModel.serviceStatus == ServiceStatus.successful) {
        Navigator.pop(context, true);
      }
      // Failed
      else if (viewModel.serviceStatus == ServiceStatus.failed) {
        ToastMessage.showFailureToastMessage(context: context);
      }
      // No Internet
      else if (viewModel.serviceStatus == ServiceStatus.noConnectivity) {
        ToastMessage.showToastMessage(
          context: context,
          message: "No internet connection",
        );
      }
    });
  }
}
