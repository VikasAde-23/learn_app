import 'package:clean_framework/clean_framework.dart';

class AddressEntity extends Entity {
  final String pinCode;
  final String district;
  final String state;
  final String landmark;
  final String addressLine1;
  final bool isMandate;
  final bool isUserProfile;
  final bool isAddressLineRequired;

  AddressEntity({
    List<EntityFailure> errors = const [],
    this.addressLine1 = '',
    this.district = '',
    this.state = '',
    this.pinCode = '',
    this.isMandate = false,
    this.isUserProfile = false,
    this.landmark = '',
    this.isAddressLineRequired = false,
  });

  @override
  List<Object> get props => [pinCode, district, state, addressLine1];

  @override
  AddressEntity merge({
    List<EntityFailure>? errors,
    String? pinCode,
    String? district,
    String? state,
    String? addressLine1,
    bool? isMandate,
    bool? isUserProfile,
    String? landmark,
    bool? isAddressLineRequired,
  }) {
    return AddressEntity(
      errors: errors ?? this.errors,
      pinCode: pinCode ?? this.pinCode,
      district: district ?? this.district,
      state: state ?? this.state,
      addressLine1: addressLine1 ?? this.addressLine1,
      isMandate: isMandate ?? this.isMandate,
      isUserProfile: isUserProfile ?? this.isUserProfile,
      landmark: landmark ?? this.landmark,
      isAddressLineRequired:
          isAddressLineRequired ?? this.isAddressLineRequired,
    );
  }
}
