import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/features/partners/add_partners/bloc/add_partners_use_case.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_view_model.dart';

class AddPartnersBloc extends Bloc
    with ViewModelBlocMixin<AddPartnersViewModel> {
  late AddPartnersUseCase _useCase;
  late final Pipe<Set> onUpdateChangedValuePipe;
  late final Pipe<String> updateProfilePicPipe;
  late final EventPipe onSaveTapEvent;
  late final Pipe<PartnersType> onUpdatePartnerTypePipe;
  late final Pipe<DateTime> onUpdateSelectedDatePipe;
  AddPartnersBloc() {
    _useCase = AddPartnersUseCase(viewModelPipe.send);
    onUpdateChangedValuePipe = Pipe.bloc(this, canSendDuplicateData: true)
      ..receive.listen(_useCase.updateChangedValue);
    onSaveTapEvent = EventPipe.bloc(this)..listen(_useCase.onSaveTap);

    updateProfilePicPipe = Pipe.bloc(this, canSendDuplicateData: true)
      ..receive.listen(_useCase.updateProfilePic);
    onUpdatePartnerTypePipe = Pipe.bloc(this, canSendDuplicateData: true)
      ..receive.listen(_useCase.updatePartnerType);
    onUpdateSelectedDatePipe = Pipe.bloc(this, canSendDuplicateData: true)
      ..receive.listen(_useCase.updateSelectedDate);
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
