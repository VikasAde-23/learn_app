import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/features/partners/add_partners/bloc/add_partners_bloc.dart';
import 'package:learn_app/common/features/partners/add_partners/ui/add_partners_presenter.dart';

class AddPartnersFeature extends StatelessWidget {
  const AddPartnersFeature({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocProvider<AddPartnersBloc>(
      child: AddPartnersPresenter(),
      create: (_) => AddPartnersBloc(),
    );
  }
}
