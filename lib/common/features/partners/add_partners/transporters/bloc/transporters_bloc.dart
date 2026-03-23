import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/add_partners/transporters/bloc/transporters_use_case.dart';
import 'package:learn_app/common/features/partners/add_partners/transporters/model/transporters_view_model.dart';

class TransportersBloc extends Bloc
    with ViewModelBlocMixin<TransportersViewModel> {
  late TransportersUseCase _useCase;
  late final Pipe<String> searchTextPipe;
  late final EventPipe updatePartnerEditStatusEvent;
  late final EventPipe refreshEvent;
  late final Pipe<String> deletePartnerPipe;
  late final Pipe<String> editPartnerPipe;

  TransportersBloc() {
    _useCase = TransportersUseCase(viewModelPipe.send);
    searchTextPipe = Pipe.bloc(this, canSendDuplicateData: true)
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
