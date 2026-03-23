import 'package:clean_framework/clean_framework.dart';
import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/features/firebase/firestore_helper.dart';
import 'package:learn_app/common/features/partners/functions/partners_functions.dart';
import 'package:learn_app/common/features/partners/add_partners/functions/add_partners_functions.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_entity.dart';
import 'package:learn_app/common/features/partners/model/partners_entity.dart';
import '../../model/add_partners_view_model.dart';
import '../functions/buyers_functions.dart';
import '../model/buyers_view_model.dart';

class BuyersUseCase extends UseCase {
  late final ViewModelCallback<BuyersViewModel> _viewModelCallBack;
  late RepositoryScope _scope;

  String _searchText = '';

  BuyersUseCase(ViewModelCallback<BuyersViewModel> viewModelCallBack)
    : _viewModelCallBack = viewModelCallBack;

  void create() {
    _scope = getBuyersScope();

    _buildViewModel();
  }

  //   search
  void onUpdateSearchText(String text) {
    _searchText = text;
    _buildViewModel();
  }

  //  reset form
  void updatePartnerEditStatusEvent() {
    resetAddPartnersEntity(partnersType: PartnersType.buyers);
  }

  //  refresh after add / edit
  Future<void> refreshFromOperations() async {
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

  //  edit partner
  Future<void> editPartner(String id) async {
    final allPartners = getPartnersEntity().allPartners;

    // find selected partner
    AddPartnersItemEntity partner = allPartners.firstWhere((p) => p.id == id);

    // fill addpartnersentity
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
      partnersType: partner.partnersType,
      profilePic: partner.profilePic,
      profilePicUrl: partner.profilePicUrl,
      isTrader: partner.isTrader,
      isEdit: true,
    );

    updateAddPartnersEntity(updatedEntity);
  }

  void _buildViewModel() {
    List<AddPartnersItemEntity> allPartners = getPartnersEntity().allPartners;

    // Filter only buyers
    List<AddPartnersItemEntity> list = allPartners
        .where((p) => p.partnersType == PartnersType.buyers)
        .toList();

    // Search filter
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
      BuyersViewModel(
        buyers: list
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
