import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_entity.dart';

class PartnersEntity extends Entity {
  final int selectedTab;
  final List<AddPartnersItemEntity> allPartners;
  PartnersEntity({
    List<EntityFailure> errors = const [],
    this.selectedTab = 0,
    this.allPartners = const [],
  }) : super(errors: errors);

  @override
  List<Object> get props => [errors];

  @override
  PartnersEntity merge({
    List<EntityFailure>? errors,
    int? selectedTab,
    List<AddPartnersItemEntity>? allPartners,
  }) {
    return PartnersEntity(
      errors: errors ?? this.errors,
      selectedTab: selectedTab ?? this.selectedTab,
      allPartners: allPartners ?? this.allPartners,
    );
  }
}
