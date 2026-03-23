import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_entity.dart';

class CooliesEntity extends Entity {
  final List<AddPartnersItemEntity> cooliesList;

  CooliesEntity({
    List<EntityFailure> errors = const [],
    this.cooliesList = const [],
  }) : super(errors: errors);

  @override
  List<Object> get props => [errors];

  @override
  CooliesEntity merge({
    List<EntityFailure>? errors,
    List<AddPartnersItemEntity>? cooliesList,
  }) {
    return CooliesEntity(
      errors: errors ?? this.errors,
      cooliesList: cooliesList ?? this.cooliesList,
    );
  }
}
