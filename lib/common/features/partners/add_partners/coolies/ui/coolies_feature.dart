import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/features/partners/add_partners/coolies/bloc/coolies_bloc.dart';
import 'package:learn_app/common/features/partners/add_partners/coolies/ui/coolies_presenter.dart';

class CooliesFeature extends StatelessWidget {
  const CooliesFeature({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocProvider<CooliesBloc>(
      child: CooliesPresenter(),
      create: (_) => CooliesBloc(),
    );
  }
}
