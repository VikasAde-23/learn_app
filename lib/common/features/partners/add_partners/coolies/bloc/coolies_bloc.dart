import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/add_partners/coolies/bloc/coolies_use_case.dart';
import 'package:learn_app/common/features/partners/add_partners/coolies/model/coolies_view_model.dart';

class CooliesBloc extends Bloc with ViewModelBlocMixin<CooliesViewModel> {
  late CooliesUseCase _useCase;
  late final Pipe<String> searchTextPipe;
  late final EventPipe updatePartnerEditStatusEvent;
  late final EventPipe refreshEvent;
  late final Pipe<String> deletePartnerPipe;
  late final Pipe<String> editPartnerPipe;

  CooliesBloc() {
    _useCase = CooliesUseCase(viewModelPipe.send);
    searchTextPipe = Pipe.bloc(this)
      ..receive.listen(_useCase.onUpdateSearchText);
    updatePartnerEditStatusEvent = EventPipe.bloc(this)
      ..listen(_useCase.updatePartnerEditStatusEvent);
    refreshEvent = EventPipe.bloc(this)..listen(_useCase.refreshFromOperations);

    deletePartnerPipe = Pipe.bloc(this, canSendDuplicateData: true)
      ..receive.listen(_useCase.deletePartner);

    editPartnerPipe = Pipe.bloc(this, canSendDuplicateData: true)
      ..receive.listen(_useCase.editPartner);
  }
  @override
  void onViewAttached() {
    _useCase.create();
  }
}
