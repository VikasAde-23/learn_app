import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/add_partners/address/model/address_view_model.dart';
import 'address_use_case.dart';

class AddressBloc extends Bloc with ViewModelBlocMixin<AddressViewModel> {
  late AddressUseCase _useCase;
  late Pipe<Set> onValueChangedUpdatePipe;
  late EventPipe onGetLocationEvent;

  AddressBloc() {
    _useCase = AddressUseCase(viewModelPipe.send);
    onValueChangedUpdatePipe = Pipe.bloc(this)
      ..receive.listen(_useCase.updateValue);
    onGetLocationEvent = EventPipe.bloc(this)
      ..listen(_useCase.requestPermissions);
  }

  @override
  void onViewAttached() {
    _useCase.create();
  }
}
