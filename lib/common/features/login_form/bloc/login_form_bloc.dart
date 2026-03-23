import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/login_form/bloc/login_form_use_case.dart';
import 'package:learn_app/common/features/login_form/model/login_form_view_model.dart';

class LoginFormBloc extends Bloc with ViewModelBlocMixin<LoginFormViewModel> {
  late LoginFormUseCase _useCase;

  late final Pipe<String> updateEmailPipe;
  late final Pipe<String> updatePasswordPipe;
  late final EventPipe submitEvent;
  late final EventPipe resetDataEvent;

  LoginFormBloc() {
    _useCase = LoginFormUseCase(viewModelPipe.send);

    updateEmailPipe = Pipe.bloc(this, canSendDuplicateData: true)
      ..receive.listen(_useCase.updateEmail);

    updatePasswordPipe = Pipe.bloc(this, canSendDuplicateData: true)
      ..receive.listen(_useCase.updatePassword);

    submitEvent = EventPipe.bloc(this)..listen(_useCase.onSubmit);

    resetDataEvent = EventPipe.bloc(this)..listen(_useCase.resetData);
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
