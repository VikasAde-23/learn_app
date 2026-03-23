import 'package:clean_framework/clean_framework.dart';
import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:learn_app/common/features/firebase/partners_loader.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_entity.dart';
import 'package:learn_app/common/features/partners/functions/partners_functions.dart';
import 'package:learn_app/common/features/partners/model/partners_entity.dart';
import 'package:learn_app/common/features/partners/model/partners_view_model.dart';

class PartnersUseCase extends UseCase {
  late final ViewModelCallback<PartnersViewModel> _viewModelCallBack;
  late RepositoryScope _scope;

  PartnersUseCase(ViewModelCallback<PartnersViewModel>? viewModelCallBack)
    : _viewModelCallBack = viewModelCallBack!;

  void create() {
    loadAllPartners();
  }

  void updateSelectedTabValue(int index) {
    PartnersEntity entity = getPartnersEntity();
    PartnersEntity updatedEntity = entity.merge(selectedTab: index);
    updatePartnersEntity(updatedEntity);
    _buildViewModelCallBack();
  }

  Future<void> loadAllPartners() async {
    List<AddPartnersItemEntity> partners = await loadPartners();

    PartnersEntity entity = getPartnersEntity();

    updatePartnersEntity(entity.merge(allPartners: partners));

    _buildViewModelCallBack();
  }

  void _buildViewModelCallBack() {
    _viewModelCallBack(_partnersViewModel());
  }

  PartnersViewModel _partnersViewModel() {
    PartnersEntity entity = getPartnersEntity();

    return PartnersViewModel(selectedTab: entity.selectedTab);
  }
}
