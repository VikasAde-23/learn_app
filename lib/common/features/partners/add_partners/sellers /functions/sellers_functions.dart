import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/features/partners/add_partners/sellers%20/model/sellers_entity.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';

RepositoryScope getSellersScope() {
  RepositoryScope? scope = repository().containsScope<SellersEntity>();

  if (scope != null) {
    return scope;
  }

  return repository().create<SellersEntity>(
    SellersEntity(),
    _notifySubscribers,
  );
}

void _notifySubscribers(entity) {}

SellersEntity getSellersEntity() {
  return repository().get(getSellersScope());
}

void updateSellersEntity(SellersEntity updatedEntity) {
  repository().update(getSellersScope(), updatedEntity);
}
