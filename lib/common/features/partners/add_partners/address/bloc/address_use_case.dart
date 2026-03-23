import 'package:clean_framework/clean_framework.dart';
import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/features/partners/add_partners/address/model/address_entity.dart';
import 'package:learn_app/common/features/partners/add_partners/address/model/address_view_model.dart';
import 'package:learn_app/common/features/partners/add_partners/functions/add_partners_functions.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';
import 'package:learn_app/utils/learn_app_text_field.dart';
import 'package:location/location.dart' as loc;
import 'package:geocoding/geocoding.dart';

class AddressUseCase extends UseCase {
  late final ViewModelCallback<AddressViewModel> _viewModelCallback;
  late RepositoryScope _scope;

  late LocationStatus _locationStatus;

  AddressUseCase(ViewModelCallback<AddressViewModel>? viewModelCallback)
    : _viewModelCallback = viewModelCallback!;

  // create
  void create() {
    _scope = repository().create<AddressEntity>(
      AddressEntity(),
      _notifySubscribers,
    );

    _locationStatus = LocationStatus.none;

    // Load existing address from AddPartnersEntity
    final partner = getAddPartnersEntity();

    AddressEntity entity = AddressEntity(
      addressLine1: partner.addressLine1,
      state: partner.state,
      district: partner.district,
      pinCode: partner.pinCode == 0 ? '' : partner.pinCode.toString(),
    );

    repository().update(_scope, entity);

    _buildViewModel();
  }

  void _notifySubscribers(entity) {
    _buildViewModel();
  }

  // get entity
  AddressEntity _getAddressEntity() {
    return repository().get(_scope) as AddressEntity;
  }

  // update entity
  void _updateAddressEntity(AddressEntity entity) {
    repository().update(_scope, entity);
  }

  // update text field values
  void updateValue(Set data) {
    TextFieldType type = data.first;
    String value = data.last;

    AddressEntity entity = _getAddressEntity();
    AddressEntity updatedEntity = entity;

    if (type == TextFieldType.pincode) {
      updatedEntity = entity.merge(pinCode: value);
    } else if (type == TextFieldType.state) {
      updatedEntity = entity.merge(state: value);
    } else if (type == TextFieldType.district) {
      updatedEntity = entity.merge(district: value);
    } else if (type == TextFieldType.address) {
      updatedEntity = entity.merge(addressLine1: value);
    } else if (type == TextFieldType.landmark) {
      updatedEntity = entity.merge(landmark: value);
    }

    // Update AddressEntity
    _updateAddressEntity(updatedEntity);

    //  important — sync with addpartnersentity
    final partner = getAddPartnersEntity();

    updateAddPartnersEntity(
      partner.merge(
        addressLine1: updatedEntity.addressLine1,
        state: updatedEntity.state,
        district: updatedEntity.district,
        pinCode: int.tryParse(updatedEntity.pinCode) ?? 0,
      ),
    );
  }

  // location permission
  Future<void> requestPermissions() async {
    loc.Location location = loc.Location();

    bool serviceEnabled = await location.serviceEnabled();

    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) return;
    }

    loc.PermissionStatus permissionGranted = await location.hasPermission();

    if (permissionGranted == loc.PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
    }

    if (permissionGranted == loc.PermissionStatus.granted) {
      loc.LocationData locationData = await location.getLocation();

      List<Placemark> placemarks = await placemarkFromCoordinates(
        locationData.latitude!,
        locationData.longitude!,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;

        AddressEntity entity = _getAddressEntity();

        AddressEntity updatedEntity = entity.merge(
          pinCode: place.postalCode ?? '',
          state: place.administrativeArea ?? '',
          district: place.subAdministrativeArea ?? '',
          addressLine1: "${place.subLocality ?? ''}, ${place.locality ?? ''}",
        );

        _updateAddressEntity(updatedEntity);

        // Sync with AddPartnersEntity
        final partner = getAddPartnersEntity();

        updateAddPartnersEntity(
          partner.merge(
            addressLine1: updatedEntity.addressLine1,
            state: updatedEntity.state,
            district: updatedEntity.district,
            pinCode: int.tryParse(updatedEntity.pinCode) ?? 0,
          ),
        );

        _locationStatus = LocationStatus.allowed;

        _buildViewModel();
      }
    } else {
      _locationStatus = LocationStatus.denied;
      _buildViewModel();
    }
  }

  // remove scope
  void removeScope() {
    repository().delete(_scope);
  }

  // build view model
  void _buildViewModel({ServiceStatus serviceStatus = ServiceStatus.none}) {
    AddressEntity entity = _getAddressEntity();

    _viewModelCallback(
      AddressViewModel(
        pinCode: entity.pinCode,
        district: entity.district,
        state: entity.state,
        addressLine1: entity.addressLine1,
        landmark: entity.landmark,
        locationStatus: _locationStatus,
        serviceStatus: serviceStatus,
        isMandate: entity.isMandate,
        isUserProfile: entity.isUserProfile,
        isAddressLineRequired: entity.isAddressLineRequired,
      ),
    );
  }
}
