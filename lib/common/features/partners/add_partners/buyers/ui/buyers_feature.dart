import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/features/partners/add_partners/buyers/bloc/buyers_bloc.dart';
import 'package:learn_app/common/features/partners/add_partners/buyers/ui/buyers_presenter.dart';

class BuyersFeature extends StatelessWidget {
  const BuyersFeature({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocProvider<BuyersBloc>(
      child: BuyersPresenter(),
      create: (_) => BuyersBloc(),
    );
  }
}
