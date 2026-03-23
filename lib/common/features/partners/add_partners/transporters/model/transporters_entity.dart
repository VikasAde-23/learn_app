import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_entity.dart';

class TransportersEntity extends Entity {
  final List<AddPartnersItemEntity> transportersList;

  TransportersEntity({
    List<EntityFailure> errors = const [],
    this.transportersList = const [],
  }) : super(errors: errors);

  @override
  List<Object> get props => [errors];

  @override
  TransportersEntity merge({
    List<EntityFailure>? errors,
    List<AddPartnersItemEntity>? transportersList,
  }) {
    return TransportersEntity(
      errors: errors ?? this.errors,
      transportersList: transportersList ?? this.transportersList,
    );
  }
}
