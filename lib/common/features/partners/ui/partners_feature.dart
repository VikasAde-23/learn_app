import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/features/partners/bloc/partners_bloc.dart';
import 'package:learn_app/common/features/partners/ui/partners_presenter.dart';

class PartnersFeature extends StatelessWidget {
  const PartnersFeature({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocProvider<PartnersBloc>(
      child: PartnersPresenter(),
      create: (_) => PartnersBloc(),
    );
  }
}
