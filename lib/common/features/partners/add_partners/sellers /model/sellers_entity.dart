import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_entity.dart';

class SellersEntity extends Entity {
  final List<AddPartnersItemEntity> sellersList;
  SellersEntity({
    List<EntityFailure> errors = const [],
    this.sellersList = const [],
  }) : super(errors: errors);

  @override
  List<Object> get props => [errors];

  @override
  SellersEntity merge({
    List<EntityFailure>? errors,
    List<AddPartnersItemEntity>? sellersList,
  }) {
    return SellersEntity(
      errors: errors ?? this.errors,
      sellersList: sellersList ?? this.sellersList,
    );
  }
}
