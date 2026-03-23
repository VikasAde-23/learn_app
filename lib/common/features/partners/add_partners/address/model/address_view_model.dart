import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/enums.dart';

class AddressViewModel extends ViewModel {
  final String pinCode;
  final String district;
  final String state;
  final String addressLine1;
  final LocationStatus? locationStatus;
  final String? mobileNumber;
  final ServiceStatus? serviceStatus;
  final bool? isMandate;
  final bool isUserProfile;
  final String? landmark;
  final bool isAddressLineRequired;

  AddressViewModel({
    required this.pinCode,
    required this.district,
    required this.state,
    required this.addressLine1,
    this.locationStatus,
    this.mobileNumber,
    this.serviceStatus,
    this.isMandate,
    required this.isUserProfile,
    this.landmark,
    this.isAddressLineRequired = false,
  });

  @override
  List<Object?> get props => [];
}
