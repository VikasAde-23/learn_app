import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/features/result_screen/bloc/result_screen_bloc.dart';
import 'package:learn_app/common/features/result_screen/ui/result_screen_presenter.dart';

class ResultScreenFeature extends StatelessWidget {
  const ResultScreenFeature({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocProvider<ResultScreenBloc>(
      child: ResultScreenPresenter(),
      create: (_) => ResultScreenBloc(),
    );
  }
} 