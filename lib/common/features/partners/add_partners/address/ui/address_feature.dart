import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/features/partners/add_partners/address/bloc/address_bloc.dart';
import 'package:learn_app/common/features/partners/add_partners/address/ui/address_presenter.dart';

class AddressFeature extends StatelessWidget {
  const AddressFeature({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AddressBloc>(
      child: const AddressPresenter(),
      create: (_) => AddressBloc(),
    );
  }
}
