import 'package:clean_framework/clean_framework.dart';
import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:http/src/response.dart';

class ResponseHandlerBloc extends Bloc implements ClickServiceResponseHandler {
  @override
  void onInvalidRequest() {}

  @override
  void onInvalidSession() {}

  @override
  void onServerError() {}

  @override
  void onUnexpectedContent(Exception exception) {}

  @override
  void onResponseError(var response) {}

  @override
  onSuccessResponse(Response response) {}

  @override
  void onGateWayTimeOut() {}

  @override
  void onServiceUnavailable() {}

  @override
  void onNoInterNetConnection() {
  }
}
