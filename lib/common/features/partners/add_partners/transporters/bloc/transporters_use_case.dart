import 'package:clean_framework/clean_framework.dart';
import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/features/firebase/firestore_helper.dart';
import 'package:learn_app/common/features/partners/functions/partners_functions.dart';
import 'package:learn_app/common/features/partners/add_partners/functions/add_partners_functions.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_entity.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_view_model.dart';
import 'package:learn_app/common/features/partners/add_partners/transporters/functions/transporters_functions.dart';
import 'package:learn_app/common/features/partners/add_partners/transporters/model/transporters_view_model.dart';
import 'package:learn_app/common/features/partners/model/partners_entity.dart';

class TransportersUseCase extends UseCase {
  late final ViewModelCallback<TransportersViewModel> _viewModelCallBack;
  late RepositoryScope _scope;

  String _searchText = '';

  TransportersUseCase(
    ViewModelCallback<TransportersViewModel>? viewModelCallBack,
  ) : _viewModelCallBack = viewModelCallBack!;

  void create() {
    _scope = getTransportersScope();

    _buildViewModel();
  }

  //  search
  void onUpdateSearchText(String text) {
    _searchText = text;
    _buildViewModel();
  }

  //  reset form
  void updatePartnerEditStatusEvent() {
    resetAddPartnersEntity(partnersType: PartnersType.transporters);
  }

  //  refresh
  void refreshFromOperations() async {
    await reloadPartners();
    _buildViewModel();
  }

  Future<void> deletePartner(String id) async {
    await FirestoreHelper.partners.doc(id).delete();

    PartnersEntity entity = getPartnersEntity();

    List<AddPartnersItemEntity> updatedList = entity.allPartners
        .where((partner) => partner.id != id)
        .toList();

    updatePartnersEntity(entity.merge(allPartners: updatedList));

    _buildViewModel();
  }

  //   edit
  Future<void> editPartner(String id) async {
    final allPartners = getPartnersEntity().allPartners;

    AddPartnersItemEntity partner = allPartners.firstWhere((p) => p.id == id);

    AddPartnersEntity updatedEntity = AddPartnersEntity(
      id: partner.id,
      initialName: partner.initialName,
      fullName: partner.fullName,
      mobileNumber: partner.mobileNumber,
      aadharNumber: partner.aadharNumber,
      openingBalance: partner.openingBalance,
      pinCode: partner.pinCode,
      state: partner.state,
      district: partner.district,
      addressLine1: partner.addressLine1,
      vehicleNumber: partner.vehicleNumber,
      vehicleType: partner.vehicleType,
      partnersType: partner.partnersType,
      profilePic: partner.profilePic,
      isEdit: true,
    );

    updateAddPartnersEntity(updatedEntity);
  }

  void _buildViewModel() {
    List<AddPartnersItemEntity> allPartners = getPartnersEntity().allPartners;

    List<AddPartnersItemEntity> list = allPartners
        .where((p) => p.partnersType == PartnersType.transporters)
        .toList();

    if (_searchText.isNotEmpty) {
      list = list
          .where(
            (e) =>
                e.fullName.toLowerCase().contains(_searchText.toLowerCase()) ||
                e.mobileNumber.contains(_searchText),
          )
          .toList();
    }

    _viewModelCallBack(
      TransportersViewModel(
        transporter: list
            .map(
              (e) => AddPartnersItemViewModel(
                fullName: e.fullName,
                mobileNumber: e.mobileNumber,
                partnersType: e.partnersType,
                profilePic: e.profilePic,
                addressLine1: e.addressLine1,
                aadharNumber: e.aadharNumber,
                pinCode: e.pinCode,
                state: e.state,
                district: e.district,
                id: e.id,
                initialName: e.initialName,
                profilePicUrl: e.profilePicUrl,
              ),
            )
            .toList(),
      ),
    );
  }
}
