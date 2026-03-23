import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/features/partners/add_partners/coolies/model/coolies_entity.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';

RepositoryScope getCooliesScope() {
  RepositoryScope? scope = repository().containsScope<CooliesEntity>();

  if (scope != null) {
    return scope;
  }

  return repository().create<CooliesEntity>(
    CooliesEntity(),
    _notifySubscribers,
  );
}

void _notifySubscribers(entity) {}

CooliesEntity getCooliesEntity() {
  return repository().get(getCooliesScope());
}

void updateCooliesEntity(CooliesEntity updatedEntity) {
  repository().update(getCooliesScope(), updatedEntity);
}
