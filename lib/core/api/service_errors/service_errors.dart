import 'package:clean_framework/clean_framework.dart';
import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/core/api/service_errors/model/service_error_entity.dart';
import 'package:learn_app/core/api/service_errors/model/service_error_response.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';

class ServiceErrors {
  static ServiceStatus getServiceErrorType(var entity) {
    if (entity.hasErrors()) {
      if (entity.errors.last is NoConnectivityEntityFailure) {
        return ServiceStatus.noConnectivity;
      } else {
        return ServiceStatus.failed;
      }
    } else {
      return ServiceStatus.successful;
    }
  }
}

void createServiceErrorsEntity() {
  _getScope();
}

void updateServiceError(ServiceErrorsResponse response) {
  if (response.responseModel != null) {
    _updateEntity(ServiceErrorsEntity(
        code: int.tryParse(response.responseModel!.code).toString(),
        description: response.responseModel!.description,
        type: response.responseModel!.type,
        message: response.responseModel!.message));
  }
}

void updateSeverError() {
  _updateEntity(ServiceErrorsEntity(
      code: '500',
      description: 'SOME THING WENT WRONG',
      type: 'ERROR',
      message: 'SOME THING WENT WRONG'));
}

void updateInvalidRequestError() {
  _updateEntity(ServiceErrorsEntity(
      code: '404',
      description: 'INVALID REQUEST',
      type: 'ERROR',
      message: 'INVALID REQUEST'));
}

void updateGateWayTimeOutError() {
  _updateEntity(ServiceErrorsEntity(
      code: '504',
      description: 'PLEASE CHECK YOUR INTERNET CONNECTION',
      type: 'ERROR',
      message: 'PLEASE CHECK YOUR INTERNET CONNECTION'));
}

void updateServiceUnavailableError() {
  _updateEntity(ServiceErrorsEntity(
      code: '503',
      description: 'SERVICE IS UNAVAILABLE PLEASE TRY AGAIN LATER',
      type: 'ERROR',
      message: 'SERVICE IS UNAVAILABLE PLEASE TRY AGAIN LATER'));
}

void updateNoInternetConnectivityError() {
  _updateEntity(ServiceErrorsEntity(
      description: 'No internet connection', type: 'ERROR', code: 'Error'));
}

void resetServiceError() {
  _updateEntity(ServiceErrorsEntity());
}

ServiceErrorsEntity getServiceError() {
  return _getEntity();
}

RepositoryScope _getScope() {
  var scope = repository().containsScope<ServiceErrorsEntity>();
  scope ??= repository().create<ServiceErrorsEntity>(
      ServiceErrorsEntity(), _notifySubscribers,
      deleteIfExists: true);
  return scope;
}

void _notifySubscribers(entity) {}

ServiceErrorsEntity _getEntity() {
  var scope = _getScope();
  return repository().get<ServiceErrorsEntity>(scope);
}

void _updateEntity(ServiceErrorsEntity entity) {
  var scope = _getScope();
  repository().update<ServiceErrorsEntity>(scope, entity);
}
