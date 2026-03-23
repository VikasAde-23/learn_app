import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/features/partners/add_partners/buyers/model/buyers_entity.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';

RepositoryScope getBuyersScope() {
  RepositoryScope? scope = repository().containsScope<BuyersEntity>();

  if (scope != null) {
    return scope;
  }

  return repository().create<BuyersEntity>(BuyersEntity(), _notifySubscribers);
}

void _notifySubscribers(entity) {}

BuyersEntity getBuyersEntity() {
  return repository().get(getBuyersScope());
}

void updateBuyersEntity(BuyersEntity updatedEntity) {
  repository().update(getBuyersScope(), updatedEntity);
}
