import 'package:clean_framework/clean_framework.dart';

class ServiceErrorsEntity extends Entity {
  final String code;
  final String type;
  final String message;
  final String description;

  ServiceErrorsEntity({
    List<EntityFailure> errors = const [],
    this.type = '',
    this.code = '',
    this.message = '',
    this.description = '',
  }) : super(errors: errors);
  @override
  List<Object> get props => [errors];
  @override
  ServiceErrorsEntity merge({
    List<EntityFailure>? errors,
    String? code,
    String? type,
    String? message,
    String? description,
  }) {
    return ServiceErrorsEntity(
      errors: errors ?? this.errors,
      code: code ?? this.code,
      type: type ?? this.type,
      message: message ?? this.message,
      description: description ?? this.description,
    );
  }
}
