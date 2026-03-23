import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/add_partners/sellers%20/bloc/sellers_use_case.dart';
import 'package:learn_app/common/features/partners/add_partners/sellers%20/model/sellers_view_model.dart';

class SellersBloc extends Bloc with ViewModelBlocMixin<SellersViewModel> {
  late SellersUseCase _useCase;
  late final Pipe<String> searchTextPipe;
  late final EventPipe refreshEvent;
  late final EventPipe updatePartnerEditStatusEvent;
  late final Pipe<String> deletePartnerPipe;
  late final Pipe<String> editPartnerPipe;
  SellersBloc() {
    _useCase = SellersUseCase(viewModelPipe.send);
    searchTextPipe = Pipe.bloc(this)
      ..receive.listen(_useCase.onUpdateSearchText);

    deletePartnerPipe = Pipe.bloc(this, canSendDuplicateData: true)
      ..receive.listen(_useCase.deletePartner);

    refreshEvent = EventPipe.bloc(this)..listen(_useCase.refreshFromOperations);

    updatePartnerEditStatusEvent = EventPipe.bloc(this)
      ..listen(_useCase.updatePartnerEditStatusEvent);

    editPartnerPipe = Pipe.bloc(this, canSendDuplicateData: true)
      ..receive.listen(_useCase.editPartner);
  }
  @override
  void onViewAttached() {
    _useCase.create();
  }
}
