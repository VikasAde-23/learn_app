import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_entity.dart';

class BuyersEntity extends Entity {
  final List<AddPartnersItemEntity> buyersList;

  BuyersEntity({
    List<EntityFailure> errors = const [],
    this.buyersList = const [],
  }) : super(errors: errors);

  @override
  List<Object> get props => [errors];

  @override
  BuyersEntity merge({
    List<EntityFailure>? errors,
    List<AddPartnersItemEntity>? buyersList,
  }) {
    return BuyersEntity(
      errors: errors ?? this.errors,
      buyersList: buyersList ?? this.buyersList,
    );
  }
}
