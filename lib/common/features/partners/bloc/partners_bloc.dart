import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/bloc/partners_use_case.dart';
import 'package:learn_app/common/features/partners/model/partners_view_model.dart';

class PartnersBloc extends Bloc with ViewModelBlocMixin<PartnersViewModel> {
  late PartnersUseCase _useCase;
  late final Pipe<int> updateSelectedTabPipe;
  PartnersBloc() {
    _useCase = PartnersUseCase(viewModelPipe.send);
    updateSelectedTabPipe = Pipe.bloc(this, canSendDuplicateData: true)
      ..receive.listen(_useCase.updateSelectedTabValue);
  }
  @override
  void onViewAttached() {
    _useCase.create();
  }
}
