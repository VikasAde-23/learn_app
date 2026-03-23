import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/features/partners/add_partners/transporters/bloc/transporters_bloc.dart';
import 'package:learn_app/common/features/partners/add_partners/transporters/ui/transporters_presenter.dart';

class TransportersFeature extends StatelessWidget {
  const TransportersFeature({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocProvider<TransportersBloc>(
      child: TransportersPresenter(),
      create: (_) => TransportersBloc(),
    );
  }
}
