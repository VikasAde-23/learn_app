import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/result_screen/bloc/result_screen_use_case.dart';
import 'package:learn_app/common/features/result_screen/model/result_screen_viewmodel.dart';

class ResultScreenBloc extends Bloc  with ViewModelBlocMixin<ResultScreenViewModel> {
  late ResultScreenUseCase _useCase;
  late final EventPipe logoutEvent;

  ResultScreenBloc() {
    _useCase = ResultScreenUseCase(viewModelPipe.send);

    logoutEvent = EventPipe.bloc(this)..listen(_useCase.logout);
  }

  @override
  void onViewAttached() {
    _useCase.create();
  }

  @override
  void dispose() {
    _useCase.removeScope();
    super.dispose();
  }
}
