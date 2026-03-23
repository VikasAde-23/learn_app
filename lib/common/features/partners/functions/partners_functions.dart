import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/features/firebase/partners_loader.dart';
import 'package:learn_app/common/features/partners/model/partners_entity.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';

RepositoryScope getPartnersScope() {
  RepositoryScope? scope = repository().containsScope<PartnersEntity>();

  if (scope != null) {
    return scope;
  }

  return repository().create<PartnersEntity>(
    PartnersEntity(),
    _notifySubscribers,
  );
}

Future<void> reloadPartners() async {
  final partners = await loadPartners();

  updatePartnersEntity(getPartnersEntity().merge(allPartners: partners));
}

void _notifySubscribers(e) {}

PartnersEntity getPartnersEntity() {
  return repository().get(getPartnersScope());
}

void updatePartnersEntity(PartnersEntity updatedEntity) {
  repository().update(getPartnersScope(), updatedEntity);
}
