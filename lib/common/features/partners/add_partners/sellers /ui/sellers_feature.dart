import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/features/partners/add_partners/sellers%20/bloc/sellers_bloc.dart';
import 'package:learn_app/common/features/partners/add_partners/sellers%20/ui/sellers_presenter.dart';

class SellersFeature extends StatelessWidget {
  const SellersFeature({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocProvider<SellersBloc>(
      child: SellersPresenter(),
      create: (_) => SellersBloc(),
    );
  }
}
