import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/features/result_screen/model/result_screen_entity.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';

RepositoryScope getResultScreenScope() {
  RepositoryScope? scope = repository().containsScope<ResultScreenEntity>();

  if (scope != null) return scope;

  return repository().create<ResultScreenEntity>(
    ResultScreenEntity(),
    _notifySubscribers,
  );
}

void _notifySubscribers(e) {}

ResultScreenEntity getResultScreenEntity() {
  return repository().get(getResultScreenScope());
}

void updatedResultScreenEntity(ResultScreenEntity updatedEntity) {
  repository().update(getResultScreenScope(), updatedEntity);
}
