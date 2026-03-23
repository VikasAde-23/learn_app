import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/enums.dart';
import 'dart:io';

class AddPartnersViewModel extends ViewModel {
  final String userType;
  final PartnersType partnersType;
  final String mobileNumber;
  final String initialName;
  final String fullName;
  final String aadharNumber;
  final String bankAccountNumber;
  final String ifscCode;
  final String vehicleNumber;
  final String vehicleType;
  final ServiceStatus serviceStatus;
  final File? profilePic;
  final String profilePicUrl;
  final int pinCode;
  final String state;
  final String district;
  final String addressLine1;
  final PartnerValidations partnerValidations;
  final bool isEdit;
  final String openingBalance;
  final bool isTrader;
  final DateTime dateTime;
  final EditBillDateSetting editBillDateSetting;
  final AddPartnerValidation addPartnerValidation;

  AddPartnersViewModel({
    required this.userType,
    required this.partnersType,
    required this.mobileNumber,
    required this.initialName,
    required this.fullName,
    required this.aadharNumber,
    required this.bankAccountNumber,
    required this.ifscCode,
    required this.vehicleNumber,
    required this.vehicleType,
    required this.serviceStatus,
    required this.profilePic,
    required this.profilePicUrl,
    required this.addressLine1,
    required this.district,
    required this.state,
    required this.pinCode,
    required this.partnerValidations,
    required this.isEdit,
    required this.openingBalance,
    required this.isTrader,
    required this.dateTime,
    required this.editBillDateSetting,
    required this.addPartnerValidation,
  });
  @override
  List<Object?> get props => [];
}

class AddPartnersItemViewModel extends ViewModel {
  final File profilePic;
  final String fullName;
  final PartnersType partnersType;
  final String mobileNumber;
  final String aadharNumber;
  final int pinCode;
  final String state;
  final String district;
  final String addressLine1;
  final String id;
  final String initialName;
  final String profilePicUrl;

  AddPartnersItemViewModel({
    required this.profilePic,
    required this.fullName,
    required this.partnersType,
    required this.mobileNumber,
    required this.aadharNumber,
    required this.pinCode,
    required this.state,
    required this.district,
    required this.addressLine1,
    required this.id,
    required this.initialName,
    required this.profilePicUrl,
  });
  @override
  List<Object?> get props => [];
}
