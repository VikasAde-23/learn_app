import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/features/partners/add_partners/transporters/model/transporters_entity.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';

RepositoryScope getTransportersScope() {
  RepositoryScope? scope = repository().containsScope<TransportersEntity>();

  if (scope != null) {
    return scope;
  }

  return repository().create<TransportersEntity>(
    TransportersEntity(),
    _notifySubscribers,
  );
}

void _notifySubscribers(entity) {}

TransportersEntity getTransportersEntity() {
  return repository().get(getTransportersScope());
}

void updateTransportersEntity(TransportersEntity updatedEntity) {
  repository().update(getTransportersScope(), updatedEntity);
}
