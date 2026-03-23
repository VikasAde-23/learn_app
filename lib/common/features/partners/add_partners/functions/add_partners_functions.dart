import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_entity.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';
import 'package:learn_app/utils/toast_message.dart';

RepositoryScope getAddPartnersScope() {
  RepositoryScope? scope = repository().containsScope<AddPartnersEntity>();

  if (scope != null) {
    return scope;
  }

  return repository().create<AddPartnersEntity>(
    AddPartnersEntity(),
    _notifySubscribers,
  );
}

void _notifySubscribers(AddPartnersEntity entity) {}

AddPartnersEntity getAddPartnersEntity() {
  return repository().get(getAddPartnersScope());
}

void updateAddPartnersEntity(AddPartnersEntity updatedEntity) {
  repository().update(getAddPartnersScope(), updatedEntity);
}

void resetAddPartnersEntity({
  required PartnersType partnersType,
}) {
  RepositoryScope scope = getAddPartnersScope();

  AddPartnersEntity entity = AddPartnersEntity(
    partnersType: partnersType,
    serviceStatus: ServiceStatus.none,
    fullName: '',
    mobileNumber: '',
    addressLine1: '',
  );

  repository().update(scope, entity);
}

void showAddPartnerValidation(
  BuildContext context,
  AddPartnerValidation addPartnerValidations,
) {
  String text = '';

  switch (addPartnerValidations) {
    case AddPartnerValidation.addressLine:
      text = 'Please enter street & village';
      break;

    case AddPartnerValidation.none:
      break;
  }

  if (text.isNotEmpty) {
    ToastMessage.showToastMessage(context: context, message: text);
  }
}