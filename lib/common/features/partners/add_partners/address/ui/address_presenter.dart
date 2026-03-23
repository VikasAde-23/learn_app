import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/features/partners/add_partners/address/bloc/address_bloc.dart';
import 'package:learn_app/common/features/partners/add_partners/address/model/address_view_model.dart';
import 'package:learn_app/common/features/partners/add_partners/address/ui/address_screen.dart';
import 'package:learn_app/utils/learn_app_text_field.dart';
import 'package:learn_app/utils/ono_loader.dart';
import 'package:learn_app/utils/toast_message.dart';

class AddressPresenter
    extends Presenter<AddressBloc, AddressViewModel, AddressScreen> {
  const AddressPresenter({Key? key}) : super(key: key);

  @override
  AddressScreen buildScreen(
    BuildContext context,
    AddressBloc bloc,
    AddressViewModel viewModel,
  ) {
    return AddressScreen(
      onTextChangedValue: (TextFieldType textFieldType, String value) {
        if (textFieldType == TextFieldType.pincode) {
          if (value.length == 6) {
            OnoLoader.show(context);
          }
        }

        bloc.onValueChangedUpdatePipe.send({textFieldType, value});
      },

      onRequestLocationCallBack: () {
        OnoLoader.show(context);
        bloc.onGetLocationEvent.launch();
      },

      viewModel: viewModel,
    );
  }

  @override
  void onViewModelUpdate(
    BuildContext context,
    AddressBloc bloc,
    AddressViewModel viewModel,
  ) {
    _showErrorMessages(context, viewModel);
  }

  void _showErrorMessages(BuildContext context, AddressViewModel viewModel) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      OnoLoader.hide(context);

      if (viewModel.serviceStatus == ServiceStatus.noConnectivity) {
        ToastMessage.showToastMessage(
          context: context,
          message: "No Internet Connection",
        );
      } else if (viewModel.serviceStatus == ServiceStatus.failed) {
        ToastMessage.showToastMessage(
          context: context,
          message: "Enter a valid pincode",
        );
      }
    });
  }
}
