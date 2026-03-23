import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/enums.dart';
import 'dart:io';

class AddPartnersEntity extends Entity {
  final String partyType;
  final PartnersType partnersType;
  final String mobileNumber;
  final String initialName;
  final String fullName;
  final String aadharNumber;
  final String bankAccountNumber;
  final String ifscCode;
  final String vehicleNumber;
  final String vehicleType;
  final File profilePic;
  final String profilePicUrl;
  final int pinCode;
  final String state;
  final String district;
  final String addressLine1;
  final PartnerValidations partnerValidations;
  final int partnerId;
  final bool isEdit;
  final String openingBalance;
  final bool isSelected;
  final bool isTrader;
  final DateTime dateTime;
  final bool isGlobalSearch;
  final ServiceStatus serviceStatus;
  final String id;

  AddPartnersEntity({
    List<EntityFailure> errors = const [],
    this.partnersType = PartnersType.sellers,
    this.id = '',
    this.partyType = '',
    this.mobileNumber = '',
    this.fullName = '',
    this.aadharNumber = '',
    this.bankAccountNumber = '',
    this.ifscCode = '',
    this.initialName = '',
    this.vehicleNumber = '',
    this.vehicleType = '',
    this.profilePicUrl = '',
    this.pinCode = 0,
    this.state = '',
    this.district = '',
    this.addressLine1 = '',
    this.partnerValidations = PartnerValidations.none,
    this.partnerId = 0,
    this.isEdit = false,
    this.openingBalance = '',
    this.isSelected = false,
    this.isTrader = false,
    this.isGlobalSearch = false,
    this.serviceStatus = ServiceStatus.none,
    File? profilePic,
    DateTime? dateTime,
  }) : profilePic = profilePic ?? File(''),
       dateTime = dateTime ?? DateTime.now(),
       super(errors: errors);

  @override
  List<Object> get props => [errors];

  @override
  AddPartnersEntity merge({
    List<EntityFailure>? errors,
    String? id,
    String? partyType,
    PartnersType? partnersType,
    String? mobileNumber,
    String? initialName,
    String? fullName,
    String? aadharNumber,
    String? bankAccountNumber,
    String? ifscCode,
    String? vehicleNumber,
    String? vehicleType,
    File? profilePic,
    String? profilePicUrl,
    int? pinCode,
    String? state,
    String? district,
    String? addressLine1,
    PartnerValidations? partnerValidations,
    int? partnerId,
    bool? isEdit,
    String? openingBalance,
    bool? isSelected,
    bool? isTrader,
    ServiceStatus? serviceStatus,
    bool? isGlobalSearch,
    DateTime? dateTime,
  }) {
    return AddPartnersEntity(
      errors: errors ?? this.errors,
      id: id ?? this.id,
      partyType: partyType ?? this.partyType,
      partnersType: partnersType ?? this.partnersType,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      initialName: initialName ?? this.initialName,
      fullName: fullName ?? this.fullName,
      aadharNumber: aadharNumber ?? this.aadharNumber,
      bankAccountNumber: bankAccountNumber ?? this.bankAccountNumber,
      ifscCode: ifscCode ?? this.ifscCode,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      vehicleType: vehicleType ?? this.vehicleType,
      profilePic: profilePic ?? this.profilePic,
      profilePicUrl: profilePicUrl ?? this.profilePicUrl,
      pinCode: pinCode ?? this.pinCode,
      state: state ?? this.state,
      district: district ?? this.district,
      addressLine1: addressLine1 ?? this.addressLine1,
      partnerValidations: partnerValidations ?? this.partnerValidations,
      partnerId: partnerId ?? this.partnerId,
      isEdit: isEdit ?? this.isEdit,
      openingBalance: openingBalance ?? this.openingBalance,
      isSelected: isSelected ?? this.isSelected,
      isTrader: isTrader ?? this.isTrader,
      dateTime: dateTime ?? this.dateTime,
      isGlobalSearch: isGlobalSearch ?? this.isGlobalSearch,
      serviceStatus: serviceStatus ?? this.serviceStatus,
    );
  }
}

class AddPartnersItemEntity extends Entity {
  final File profilePic;
  final String fullName;
  final String mobileNumber;
  final String aadharNumber;
  final int pinCode;
  final String state;
  final String district;
  final String addressLine1;
  final PartnersType partnersType;
  final String id;
  final String initialName;
  final String openingBalance;
  final String vehicleNumber;
  final String vehicleType;
  final bool isTrader;
  final String profilePicUrl;
  AddPartnersItemEntity({
    this.partnersType = PartnersType.sellers,
    List<EntityFailure> errors = const [],
    this.fullName = '',
    this.mobileNumber = '',
    this.aadharNumber = '',
    this.pinCode = 0,
    this.state = '',
    this.district = '',
    this.addressLine1 = '',
    this.id = '',
    this.initialName = '',
    this.openingBalance = '',
    this.vehicleNumber = '',
    this.vehicleType = '',
    this.profilePicUrl = '',
    this.isTrader = false,

    File? profilePic,
  }) : profilePic = profilePic ?? File(''),
       super(errors: errors);

  @override
  List<Object> get props => [errors];

  @override
  AddPartnersItemEntity merge({
    List<EntityFailure>? errors,
    PartnersType? partnersType,
    String? fullName,
    String? mobileNumber,
    String? aadharNumber,
    int? pinCode,
    String? state,
    String? district,
    String? addressLine1,
    File? profilePic,
    String? id,
    String? openingBalance,
    String? initialName,
    String? vehicleNumber,
    String? vehicleType,
    bool? isTrader,
    String? profilePicUrl,
  }) {
    return AddPartnersItemEntity(
      errors: errors ?? this.errors,
      fullName: fullName ?? this.fullName,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      aadharNumber: aadharNumber ?? this.aadharNumber,
      pinCode: pinCode ?? this.pinCode,
      state: state ?? this.state,
      district: district ?? this.district,
      addressLine1: addressLine1 ?? this.addressLine1,
      partnersType: partnersType ?? this.partnersType,
      profilePic: profilePic ?? this.profilePic,
      id: id ?? this.id,
      initialName: initialName ?? this.initialName,
      openingBalance: openingBalance ?? this.openingBalance,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      vehicleType: vehicleType ?? this.vehicleType,
      isTrader: isTrader ?? this.isTrader,
      profilePicUrl: profilePicUrl ?? this.profilePicUrl,
    );
  }
}
