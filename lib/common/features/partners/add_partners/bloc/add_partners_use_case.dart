import 'dart:io';
import 'package:clean_framework/clean_framework.dart';
import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/extensions/partner_extensions.dart';
import 'package:learn_app/common/features/firebase/firestore_helper.dart';
import 'package:learn_app/common/features/firebase/image_helper.dart';
import 'package:learn_app/common/features/partners/add_partners/functions/add_partners_functions.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_entity.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_view_model.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';
import 'package:learn_app/utils/learn_app_text_field.dart';

class AddPartnersUseCase extends UseCase {
  late final ViewModelCallback<AddPartnersViewModel> _viewModelCallback;
  late RepositoryScope _scope;

  AddPartnersUseCase(ViewModelCallback<AddPartnersViewModel> viewModelCallback)
    : _viewModelCallback = viewModelCallback;

  void create() {
    _scope = getAddPartnersScope();

    AddPartnersEntity entity = getAddPartnersEntity();
    _buildViewModelCallback();
  }

  // update text fields
  void updateChangedValue(Set set) {
    AddPartnersEntity entity = getAddPartnersEntity();

    TextFieldType type = set.first;
    String value = set.last;

    AddPartnersEntity updatedEntity = entity;

    if (type == TextFieldType.phoneNumber) {
      updatedEntity = entity.merge(mobileNumber: value);
    } else if (type == TextFieldType.initialName) {
      updatedEntity = entity.merge(initialName: value);
    } else if (type == TextFieldType.name) {
      updatedEntity = entity.merge(fullName: value);
    } else if (type == TextFieldType.aadhar) {
      updatedEntity = entity.merge(aadharNumber: value);
    } else if (type == TextFieldType.bankAccountNumber) {
      updatedEntity = entity.merge(bankAccountNumber: value);
    } else if (type == TextFieldType.ifscCode) {
      updatedEntity = entity.merge(ifscCode: value);
    } else if (type == TextFieldType.vehicleNumber) {
      updatedEntity = entity.merge(vehicleNumber: value);
    } else if (type == TextFieldType.vehicleType) {
      updatedEntity = entity.merge(vehicleType: value);
    } else if (type == TextFieldType.openingBalance) {
      updatedEntity = entity.merge(openingBalance: value);
    }

    updateAddPartnersEntity(updatedEntity);
  }

  // update profile image
  void updateProfilePic(String fileName) {
    AddPartnersEntity entity = getAddPartnersEntity();

    AddPartnersEntity updatedEntity = entity.merge(profilePic: File(fileName));

    updateAddPartnersEntity(updatedEntity);
  }

  // update partner type
  void updatePartnerType(PartnersType partnerType) {
    AddPartnersEntity entity = getAddPartnersEntity();

    AddPartnersEntity updatedEntity = entity.merge(
      isTrader: partnerType == PartnersType.traders,
    );

    updateAddPartnersEntity(updatedEntity);

    _buildViewModelCallback();
  }

  // update date
  void updateSelectedDate(DateTime dateTime) {
    AddPartnersEntity entity = getAddPartnersEntity();

    AddPartnersEntity updatedEntity = entity.merge(dateTime: dateTime);

    updateAddPartnersEntity(updatedEntity);

    _buildViewModelCallback();
  }

  // save  method
  Future<void> onSaveTap() async {
    AddPartnersEntity entity = getAddPartnersEntity();

    if (entity.isEdit) {
      await updatePartner();
    } else {
      await createPartner();
    }
  }

  // create partner
  Future<void> createPartner() async {
    AddPartnersEntity entity = getAddPartnersEntity();

    bool isValid = true;

    if (entity.addressLine1.trim().isEmpty) {
      isValid = false;

      _buildViewModelCallback(
        addPartnerValidation: AddPartnerValidation.addressLine,
      );
    }

    if (isValid) {
      String base64Image = entity.profilePicUrl;

      if (entity.profilePic.path.isNotEmpty) {
        base64Image = await ImageHelper.fileToBase64(entity.profilePic);
      }

      await FirestoreHelper.partners.add({
        "partnerType": entity.partnersType.name,
        "mobileNumber": entity.mobileNumber,
        "initialName": entity.initialName,
        "fullName": entity.fullName,
        "aadharNumber": entity.aadharNumber,
        "vehicleNumber": entity.vehicleNumber,
        "vehicleType": entity.vehicleType,
        "openingBalance": int.tryParse(entity.openingBalance) ?? 0,
        "pinCode": entity.pinCode,
        "state": entity.state,
        "district": entity.district,
        "addressLine1": entity.addressLine1,
        "profilePicUrl": base64Image,
        "asOnDate": entity.dateTime,
        "isTrader": entity.isTrader,
        "createdAt": Timestamp.now(),
      });

      _buildViewModelCallback(serviceStatus: ServiceStatus.successful);
    }
  }

  // update partner

  Future<void> updatePartner() async {
    AddPartnersEntity entity = getAddPartnersEntity();

    bool isValid = true;

    if (entity.addressLine1.trim().isEmpty) {
      isValid = false;

      _buildViewModelCallback(
        addPartnerValidation: AddPartnerValidation.addressLine,
      );
    }

    if (isValid) {
      String base64Image = entity.profilePicUrl;
      if (entity.profilePic.path.isNotEmpty) {
        base64Image = await ImageHelper.fileToBase64(entity.profilePic);
      }
      await FirestoreHelper.partners.doc(entity.id).update({
        "partnerType": entity.partnersType.name,
        "mobileNumber": entity.mobileNumber,
        "initialName": entity.initialName,
        "fullName": entity.fullName,
        "aadharNumber": entity.aadharNumber,
        "vehicleNumber": entity.vehicleNumber,
        "vehicleType": entity.vehicleType,
        "openingBalance": int.tryParse(entity.openingBalance) ?? 0,
        "pinCode": entity.pinCode,
        "state": entity.state,
        "district": entity.district,
        "addressLine1": entity.addressLine1,
        "profilePicUrl": base64Image,
        "asOnDate": entity.dateTime,
        "isTrader": entity.isTrader,
      });

      _buildViewModelCallback(serviceStatus: ServiceStatus.successful);
    }
  }

  void removeScope() {
    repository().delete(_scope);
  }

  void _buildViewModelCallback({
    ServiceStatus serviceStatus = ServiceStatus.none,
    AddPartnerValidation addPartnerValidation = AddPartnerValidation.none,
  }) {
    AddPartnersEntity entity = getAddPartnersEntity();

    _viewModelCallback(
      AddPartnersViewModel(
        userType: entity.partyType,
        dateTime: entity.dateTime,
        partnersType: entity.partnersType,
        mobileNumber: entity.mobileNumber,
        initialName: entity.initialName,
        fullName: entity.fullName,
        aadharNumber: entity.aadharNumber,
        bankAccountNumber: entity.bankAccountNumber,
        ifscCode: entity.ifscCode,
        vehicleNumber: entity.vehicleNumber,
        vehicleType: entity.vehicleType,
        serviceStatus: serviceStatus,
        profilePic: entity.profilePic,
        profilePicUrl: entity.profilePicUrl,
        partnerValidations: entity.partnerValidations,
        pinCode: entity.pinCode,
        state: entity.state,
        district: entity.district,
        addressLine1: entity.addressLine1,
        isEdit: entity.isEdit,
        openingBalance: entity.openingBalance,
        isTrader: entity.isTrader,
        editBillDateSetting: entity.partnersType.getEditBillDateSetting(),
        addPartnerValidation: addPartnerValidation,
      ),
    );
  }
}
