import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/registration_form/bloc/registration_form_use_case.dart';
import 'package:learn_app/common/features/registration_form/model/registration_form_view_model.dart';

class RegistrationFormBloc extends Bloc
    with ViewModelBlocMixin<RegistrationFormViewModel> {
  late RegistrationFormUseCase _useCase;
  late final Pipe<String> updateEmailPipe;
  late final Pipe<String> updatePasswordPipe;
  late final EventPipe submitEvent;

  RegistrationFormBloc() {
    _useCase = RegistrationFormUseCase(viewModelPipe.send);

    updateEmailPipe = Pipe.bloc(this, canSendDuplicateData: true)
      ..receive.listen(_useCase.updateEmail);

    updatePasswordPipe = Pipe.bloc(this, canSendDuplicateData: true)
      ..receive.listen(_useCase.updatePassword);

    submitEvent = EventPipe.bloc(this)..listen(_useCase.onSubmit);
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
